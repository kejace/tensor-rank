module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized108 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176431949242567404940005054 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_108 (col : Nat) : specialized108 col = jrNat 108 col := by
  rfl

def alphaSpecial108 (b : Nat) : Nat :=
  sumNat (fun j => (specialized108 (20*b+j) - if 108 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_108 (b : Nat) : alphaPart 108 b = alphaSpecial108 b := by
  unfold alphaPart alphaSpecial108
  simp only [specialized_correct_108]

theorem alpha_part_108_0 : alphaPart 108 0 = 4919510429324587916240960 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_1 : alphaPart 108 1 = 5536914452819925115204630 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_2 : alphaPart 108 2 = 5278698339373110509836870 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_3 : alphaPart 108 3 = 4559825955505893881287882 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_4 : alphaPart 108 4 = 4666718754539942499953853 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_5 : alphaPart 108 5 = 4311648420392648222330697 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_6 : alphaPart 108 6 = 6295067336942683674264313 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_7 : alphaPart 108 7 = 4970392244783081216484766 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_8 : alphaPart 108 8 = 6415846379187517042110765 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_9 : alphaPart 108 9 = 4203206741241498841648138 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_10 : alphaPart 108 10 = 6559675602232743750113424 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_11 : alphaPart 108 11 = 6046248654240467458819383 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_12 : alphaPart 108 12 = 5754430125676687665145744 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_13 : alphaPart 108 13 = 5586090836450013182009799 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_14 : alphaPart 108 14 = 6121046838574107734860895 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_15 : alphaPart 108 15 = 5812964167770935030745566 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_16 : alphaPart 108 16 = 4977805830681711292820653 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_17 : alphaPart 108 17 = 5279570768900803693882211 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_18 : alphaPart 108 18 = 5481784819810238748004332 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_19 : alphaPart 108 19 = 5126853200461155565273524 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_20 : alphaPart 108 20 = 5117052700428523022992894 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_21 : alphaPart 108 21 = 5398526900866589912038765 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_22 : alphaPart 108 22 = 6124123347781995868556349 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_23 : alphaPart 108 23 = 5334271717506038427670664 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_24 : alphaPart 108 24 = 5931476036657468607297768 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_25 : alphaPart 108 25 = 6126716714494575245001696 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_26 : alphaPart 108 26 = 4464152330318792398944044 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_27 : alphaPart 108 27 = 5740975841288633951652396 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_28 : alphaPart 108 28 = 5980524320837387750439323 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_29 : alphaPart 108 29 = 6117060414367762298792788 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_30 : alphaPart 108 30 = 4881989906674452945125623 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_31 : alphaPart 108 31 = 4290334407336752688822990 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_32 : alphaPart 108 32 = 4302019705144519309934460 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_33 : alphaPart 108 33 = 3446814845197465112727377 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_34 : alphaPart 108 34 = 4834786154156279185250114 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_35 : alphaPart 108 35 = 6757562248863641047999442 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_36 : alphaPart 108 36 = 4011172849402365555594962 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_37 : alphaPart 108 37 = 4148284661380896820217191 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_38 : alphaPart 108 38 = 4352109701763957190591457 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_39 : alphaPart 108 39 = 5091666713517244899863917 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_40 : alphaPart 108 40 = 6872459740480735705281881 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_41 : alphaPart 108 41 = 7417818049430704119753397 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_42 : alphaPart 108 42 = 4734554955653145342956116 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_43 : alphaPart 108 43 = 4848438932023655972148670 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_44 : alphaPart 108 44 = 4848841404926873409180312 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_45 : alphaPart 108 45 = 7374273059051991390530593 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_46 : alphaPart 108 46 = 5510197324104965578475650 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_47 : alphaPart 108 47 = 5950559031108508873792053 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_48 : alphaPart 108 48 = 4343604421403665031827709 := by
  rw [alpha_special_eq_108]
  decide +kernel
theorem alpha_part_108_49 : alphaPart 108 49 = 5472666794708462255406701 := by
  rw [alpha_special_eq_108]
  decide +kernel

def alphaValues108 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4919510429324587916240960 else (if b < 2 then 5536914452819925115204630 else 5278698339373110509836870)) else (if b < 4 then 4559825955505893881287882 else (if b < 5 then 4666718754539942499953853 else 4311648420392648222330697))) else (if b < 9 then (if b < 7 then 6295067336942683674264313 else (if b < 8 then 4970392244783081216484766 else 6415846379187517042110765)) else (if b < 10 then 4203206741241498841648138 else (if b < 11 then 6559675602232743750113424 else 6046248654240467458819383)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5754430125676687665145744 else (if b < 14 then 5586090836450013182009799 else 6121046838574107734860895)) else (if b < 16 then 5812964167770935030745566 else (if b < 17 then 4977805830681711292820653 else 5279570768900803693882211))) else (if b < 21 then (if b < 19 then 5481784819810238748004332 else (if b < 20 then 5126853200461155565273524 else 5117052700428523022992894)) else (if b < 23 then (if b < 22 then 5398526900866589912038765 else 6124123347781995868556349) else (if b < 24 then 5334271717506038427670664 else 5931476036657468607297768))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6126716714494575245001696 else (if b < 27 then 4464152330318792398944044 else 5740975841288633951652396)) else (if b < 29 then 5980524320837387750439323 else (if b < 30 then 6117060414367762298792788 else 4881989906674452945125623))) else (if b < 34 then (if b < 32 then 4290334407336752688822990 else (if b < 33 then 4302019705144519309934460 else 3446814845197465112727377)) else (if b < 35 then 4834786154156279185250114 else (if b < 36 then 6757562248863641047999442 else 4011172849402365555594962)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4148284661380896820217191 else (if b < 39 then 4352109701763957190591457 else 5091666713517244899863917)) else (if b < 41 then 6872459740480735705281881 else (if b < 42 then 7417818049430704119753397 else 4734554955653145342956116))) else (if b < 46 then (if b < 44 then 4848438932023655972148670 else (if b < 45 then 4848841404926873409180312 else 7374273059051991390530593)) else (if b < 48 then (if b < 47 then 5510197324104965578475650 else 5950559031108508873792053) else (if b < 49 then 4343604421403665031827709 else 5472666794708462255406701))))))

theorem alpha_row_108 : alphaRow 108 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 108 380000000000000000000000000 alphaValues108
  · intro b
    fin_cases b
    · exact alpha_part_108_0
    · exact alpha_part_108_1
    · exact alpha_part_108_2
    · exact alpha_part_108_3
    · exact alpha_part_108_4
    · exact alpha_part_108_5
    · exact alpha_part_108_6
    · exact alpha_part_108_7
    · exact alpha_part_108_8
    · exact alpha_part_108_9
    · exact alpha_part_108_10
    · exact alpha_part_108_11
    · exact alpha_part_108_12
    · exact alpha_part_108_13
    · exact alpha_part_108_14
    · exact alpha_part_108_15
    · exact alpha_part_108_16
    · exact alpha_part_108_17
    · exact alpha_part_108_18
    · exact alpha_part_108_19
    · exact alpha_part_108_20
    · exact alpha_part_108_21
    · exact alpha_part_108_22
    · exact alpha_part_108_23
    · exact alpha_part_108_24
    · exact alpha_part_108_25
    · exact alpha_part_108_26
    · exact alpha_part_108_27
    · exact alpha_part_108_28
    · exact alpha_part_108_29
    · exact alpha_part_108_30
    · exact alpha_part_108_31
    · exact alpha_part_108_32
    · exact alpha_part_108_33
    · exact alpha_part_108_34
    · exact alpha_part_108_35
    · exact alpha_part_108_36
    · exact alpha_part_108_37
    · exact alpha_part_108_38
    · exact alpha_part_108_39
    · exact alpha_part_108_40
    · exact alpha_part_108_41
    · exact alpha_part_108_42
    · exact alpha_part_108_43
    · exact alpha_part_108_44
    · exact alpha_part_108_45
    · exact alpha_part_108_46
    · exact alpha_part_108_47
    · exact alpha_part_108_48
    · exact alpha_part_108_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
