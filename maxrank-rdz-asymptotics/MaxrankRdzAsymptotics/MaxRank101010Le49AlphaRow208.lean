module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized208 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176784798975305946279444477 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_208 (col : Nat) : specialized208 col = jrNat 208 col := by
  rfl

def alphaSpecial208 (b : Nat) : Nat :=
  sumNat (fun j => (specialized208 (20*b+j) - if 208 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_208 (b : Nat) : alphaPart 208 b = alphaSpecial208 b := by
  unfold alphaPart alphaSpecial208
  simp only [specialized_correct_208]

theorem alpha_part_208_0 : alphaPart 208 0 = 4176099682140927276519301 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_1 : alphaPart 208 1 = 5575836919116928292477865 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_2 : alphaPart 208 2 = 4407615356470956120098082 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_3 : alphaPart 208 3 = 5872296830700831025552362 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_4 : alphaPart 208 4 = 4900210425084776072170428 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_5 : alphaPart 208 5 = 5409675431641008785316756 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_6 : alphaPart 208 6 = 6152677534862547360354461 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_7 : alphaPart 208 7 = 5357650626159072079499848 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_8 : alphaPart 208 8 = 5483494719641261127480670 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_9 : alphaPart 208 9 = 5144533159372007347981488 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_10 : alphaPart 208 10 = 4757599600655120512919737 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_11 : alphaPart 208 11 = 4677563332762720066919973 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_12 : alphaPart 208 12 = 4193175266836674163624385 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_13 : alphaPart 208 13 = 4805665869685434450120392 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_14 : alphaPart 208 14 = 3381023766254616620670980 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_15 : alphaPart 208 15 = 5042907826641424536703165 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_16 : alphaPart 208 16 = 4264713852899080077753700 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_17 : alphaPart 208 17 = 4256912544948946660526678 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_18 : alphaPart 208 18 = 4232793484425929872488873 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_19 : alphaPart 208 19 = 5860073069139275039286888 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_20 : alphaPart 208 20 = 6039890238748850137355059 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_21 : alphaPart 208 21 = 5301901427866758644267523 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_22 : alphaPart 208 22 = 4978618650675734835813273 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_23 : alphaPart 208 23 = 6595357059264481606349367 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_24 : alphaPart 208 24 = 4720590005724350735074459 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_25 : alphaPart 208 25 = 4288232222365764120176850 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_26 : alphaPart 208 26 = 6250966187034573652994428 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_27 : alphaPart 208 27 = 5887533769036992773840328 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_28 : alphaPart 208 28 = 7959920270786013303962351 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_29 : alphaPart 208 29 = 5685926657904323180253083 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_30 : alphaPart 208 30 = 4365019354636110445836564 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_31 : alphaPart 208 31 = 4641907123842228109440095 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_32 : alphaPart 208 32 = 8144877652088743401440853 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_33 : alphaPart 208 33 = 5906669365213487307518467 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_34 : alphaPart 208 34 = 5369532483881065058028905 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_35 : alphaPart 208 35 = 5596897648503920240712102 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_36 : alphaPart 208 36 = 4251191129936330470592220 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_37 : alphaPart 208 37 = 6086309077504243912424308 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_38 : alphaPart 208 38 = 4877849648915188493767235 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_39 : alphaPart 208 39 = 6575588503114117711303097 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_40 : alphaPart 208 40 = 5005133805437769485043381 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_41 : alphaPart 208 41 = 6380395110988960276470776 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_42 : alphaPart 208 42 = 4575586270277179382362947 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_43 : alphaPart 208 43 = 4966645869117723477011445 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_44 : alphaPart 208 44 = 4575004020790276227058004 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_45 : alphaPart 208 45 = 4518170099109101017795371 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_46 : alphaPart 208 46 = 5321620837442605032762391 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_47 : alphaPart 208 47 = 5346381407251880522489121 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_48 : alphaPart 208 48 = 3584407989502679906884898 := by
  rw [alpha_special_eq_208]
  decide +kernel
theorem alpha_part_208_49 : alphaPart 208 49 = 4742084500498978547486566 := by
  rw [alpha_special_eq_208]
  decide +kernel

def alphaValues208 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4176099682140927276519301 else (if b < 2 then 5575836919116928292477865 else 4407615356470956120098082)) else (if b < 4 then 5872296830700831025552362 else (if b < 5 then 4900210425084776072170428 else 5409675431641008785316756))) else (if b < 9 then (if b < 7 then 6152677534862547360354461 else (if b < 8 then 5357650626159072079499848 else 5483494719641261127480670)) else (if b < 10 then 5144533159372007347981488 else (if b < 11 then 4757599600655120512919737 else 4677563332762720066919973)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4193175266836674163624385 else (if b < 14 then 4805665869685434450120392 else 3381023766254616620670980)) else (if b < 16 then 5042907826641424536703165 else (if b < 17 then 4264713852899080077753700 else 4256912544948946660526678))) else (if b < 21 then (if b < 19 then 4232793484425929872488873 else (if b < 20 then 5860073069139275039286888 else 6039890238748850137355059)) else (if b < 23 then (if b < 22 then 5301901427866758644267523 else 4978618650675734835813273) else (if b < 24 then 6595357059264481606349367 else 4720590005724350735074459))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4288232222365764120176850 else (if b < 27 then 6250966187034573652994428 else 5887533769036992773840328)) else (if b < 29 then 7959920270786013303962351 else (if b < 30 then 5685926657904323180253083 else 4365019354636110445836564))) else (if b < 34 then (if b < 32 then 4641907123842228109440095 else (if b < 33 then 8144877652088743401440853 else 5906669365213487307518467)) else (if b < 35 then 5369532483881065058028905 else (if b < 36 then 5596897648503920240712102 else 4251191129936330470592220)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6086309077504243912424308 else (if b < 39 then 4877849648915188493767235 else 6575588503114117711303097)) else (if b < 41 then 5005133805437769485043381 else (if b < 42 then 6380395110988960276470776 else 4575586270277179382362947))) else (if b < 46 then (if b < 44 then 4966645869117723477011445 else (if b < 45 then 4575004020790276227058004 else 4518170099109101017795371)) else (if b < 48 then (if b < 47 then 5321620837442605032762391 else 5346381407251880522489121) else (if b < 49 then 3584407989502679906884898 else 4742084500498978547486566))))))

theorem alpha_row_208 : alphaRow 208 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 208 380000000000000000000000000 alphaValues208
  · intro b
    fin_cases b
    · exact alpha_part_208_0
    · exact alpha_part_208_1
    · exact alpha_part_208_2
    · exact alpha_part_208_3
    · exact alpha_part_208_4
    · exact alpha_part_208_5
    · exact alpha_part_208_6
    · exact alpha_part_208_7
    · exact alpha_part_208_8
    · exact alpha_part_208_9
    · exact alpha_part_208_10
    · exact alpha_part_208_11
    · exact alpha_part_208_12
    · exact alpha_part_208_13
    · exact alpha_part_208_14
    · exact alpha_part_208_15
    · exact alpha_part_208_16
    · exact alpha_part_208_17
    · exact alpha_part_208_18
    · exact alpha_part_208_19
    · exact alpha_part_208_20
    · exact alpha_part_208_21
    · exact alpha_part_208_22
    · exact alpha_part_208_23
    · exact alpha_part_208_24
    · exact alpha_part_208_25
    · exact alpha_part_208_26
    · exact alpha_part_208_27
    · exact alpha_part_208_28
    · exact alpha_part_208_29
    · exact alpha_part_208_30
    · exact alpha_part_208_31
    · exact alpha_part_208_32
    · exact alpha_part_208_33
    · exact alpha_part_208_34
    · exact alpha_part_208_35
    · exact alpha_part_208_36
    · exact alpha_part_208_37
    · exact alpha_part_208_38
    · exact alpha_part_208_39
    · exact alpha_part_208_40
    · exact alpha_part_208_41
    · exact alpha_part_208_42
    · exact alpha_part_208_43
    · exact alpha_part_208_44
    · exact alpha_part_208_45
    · exact alpha_part_208_46
    · exact alpha_part_208_47
    · exact alpha_part_208_48
    · exact alpha_part_208_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
