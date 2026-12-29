module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized288 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178845942621386353478516798 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_288 (col : Nat) : specialized288 col = jrNat 288 col := by
  rfl

def alphaSpecial288 (b : Nat) : Nat :=
  sumNat (fun j => (specialized288 (20*b+j) - if 288 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_288 (b : Nat) : alphaPart 288 b = alphaSpecial288 b := by
  unfold alphaPart alphaSpecial288
  simp only [specialized_correct_288]

theorem alpha_part_288_0 : alphaPart 288 0 = 5091783344198448984829350 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_1 : alphaPart 288 1 = 5240457712166778524484654 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_2 : alphaPart 288 2 = 5968252805977217574430557 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_3 : alphaPart 288 3 = 4711921728312453330102643 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_4 : alphaPart 288 4 = 3802833727939352866447691 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_5 : alphaPart 288 5 = 4973141006578820896337656 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_6 : alphaPart 288 6 = 4036085759504089105313763 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_7 : alphaPart 288 7 = 4440191291775954342178243 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_8 : alphaPart 288 8 = 4866477152792272543782765 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_9 : alphaPart 288 9 = 5177445874792612747035719 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_10 : alphaPart 288 10 = 4328651006885156591659120 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_11 : alphaPart 288 11 = 4484736954204077111253512 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_12 : alphaPart 288 12 = 5757751841451985512151671 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_13 : alphaPart 288 13 = 5454241364604096920368085 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_14 : alphaPart 288 14 = 4341966958171083943255928 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_15 : alphaPart 288 15 = 5925457603969619046464170 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_16 : alphaPart 288 16 = 3948125682483958280769791 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_17 : alphaPart 288 17 = 6356943417304039028981367 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_18 : alphaPart 288 18 = 4506505215848286249728832 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_19 : alphaPart 288 19 = 5884530331201367758153332 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_20 : alphaPart 288 20 = 4547295668807155322931550 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_21 : alphaPart 288 21 = 4815266273126099142039656 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_22 : alphaPart 288 22 = 4072032367826650343449680 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_23 : alphaPart 288 23 = 4585369746825091286149576 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_24 : alphaPart 288 24 = 4689620858081456365195378 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_25 : alphaPart 288 25 = 5541015662116623821527691 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_26 : alphaPart 288 26 = 4584218383679544269429690 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_27 : alphaPart 288 27 = 4582919564927128597132329 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_28 : alphaPart 288 28 = 5383869349910495928308439 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_29 : alphaPart 288 29 = 3663703077361434572213851 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_30 : alphaPart 288 30 = 5712343335746839591514683 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_31 : alphaPart 288 31 = 4941394897821741363943183 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_32 : alphaPart 288 32 = 3900090009728043163352742 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_33 : alphaPart 288 33 = 6023867844066466378686534 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_34 : alphaPart 288 34 = 4652004668231706618265371 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_35 : alphaPart 288 35 = 4434598313295169710234603 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_36 : alphaPart 288 36 = 6272909847102271304067504 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_37 : alphaPart 288 37 = 5991194744384581517102814 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_38 : alphaPart 288 38 = 3329518024882861975897412 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_39 : alphaPart 288 39 = 5053190873688910205326529 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_40 : alphaPart 288 40 = 4447101675118777991396701 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_41 : alphaPart 288 41 = 5930188219679534466496776 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_42 : alphaPart 288 42 = 5266264123734223130787594 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_43 : alphaPart 288 43 = 6366462410359645281312500 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_44 : alphaPart 288 44 = 4701438854402528412541592 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_45 : alphaPart 288 45 = 5908259155642761555507171 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_46 : alphaPart 288 46 = 6331149462889194725983952 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_47 : alphaPart 288 47 = 4047874913538297571719128 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_48 : alphaPart 288 48 = 4910114169459968844204082 := by
  rw [alpha_special_eq_288]
  decide +kernel
theorem alpha_part_288_49 : alphaPart 288 49 = 6124489985710531685079406 := by
  rw [alpha_special_eq_288]
  decide +kernel

def alphaValues288 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5091783344198448984829350 else (if b < 2 then 5240457712166778524484654 else 5968252805977217574430557)) else (if b < 4 then 4711921728312453330102643 else (if b < 5 then 3802833727939352866447691 else 4973141006578820896337656))) else (if b < 9 then (if b < 7 then 4036085759504089105313763 else (if b < 8 then 4440191291775954342178243 else 4866477152792272543782765)) else (if b < 10 then 5177445874792612747035719 else (if b < 11 then 4328651006885156591659120 else 4484736954204077111253512)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5757751841451985512151671 else (if b < 14 then 5454241364604096920368085 else 4341966958171083943255928)) else (if b < 16 then 5925457603969619046464170 else (if b < 17 then 3948125682483958280769791 else 6356943417304039028981367))) else (if b < 21 then (if b < 19 then 4506505215848286249728832 else (if b < 20 then 5884530331201367758153332 else 4547295668807155322931550)) else (if b < 23 then (if b < 22 then 4815266273126099142039656 else 4072032367826650343449680) else (if b < 24 then 4585369746825091286149576 else 4689620858081456365195378))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5541015662116623821527691 else (if b < 27 then 4584218383679544269429690 else 4582919564927128597132329)) else (if b < 29 then 5383869349910495928308439 else (if b < 30 then 3663703077361434572213851 else 5712343335746839591514683))) else (if b < 34 then (if b < 32 then 4941394897821741363943183 else (if b < 33 then 3900090009728043163352742 else 6023867844066466378686534)) else (if b < 35 then 4652004668231706618265371 else (if b < 36 then 4434598313295169710234603 else 6272909847102271304067504)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5991194744384581517102814 else (if b < 39 then 3329518024882861975897412 else 5053190873688910205326529)) else (if b < 41 then 4447101675118777991396701 else (if b < 42 then 5930188219679534466496776 else 5266264123734223130787594))) else (if b < 46 then (if b < 44 then 6366462410359645281312500 else (if b < 45 then 4701438854402528412541592 else 5908259155642761555507171)) else (if b < 48 then (if b < 47 then 6331149462889194725983952 else 4047874913538297571719128) else (if b < 49 then 4910114169459968844204082 else 6124489985710531685079406))))))

theorem alpha_row_288 : alphaRow 288 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 288 380000000000000000000000000 alphaValues288
  · intro b
    fin_cases b
    · exact alpha_part_288_0
    · exact alpha_part_288_1
    · exact alpha_part_288_2
    · exact alpha_part_288_3
    · exact alpha_part_288_4
    · exact alpha_part_288_5
    · exact alpha_part_288_6
    · exact alpha_part_288_7
    · exact alpha_part_288_8
    · exact alpha_part_288_9
    · exact alpha_part_288_10
    · exact alpha_part_288_11
    · exact alpha_part_288_12
    · exact alpha_part_288_13
    · exact alpha_part_288_14
    · exact alpha_part_288_15
    · exact alpha_part_288_16
    · exact alpha_part_288_17
    · exact alpha_part_288_18
    · exact alpha_part_288_19
    · exact alpha_part_288_20
    · exact alpha_part_288_21
    · exact alpha_part_288_22
    · exact alpha_part_288_23
    · exact alpha_part_288_24
    · exact alpha_part_288_25
    · exact alpha_part_288_26
    · exact alpha_part_288_27
    · exact alpha_part_288_28
    · exact alpha_part_288_29
    · exact alpha_part_288_30
    · exact alpha_part_288_31
    · exact alpha_part_288_32
    · exact alpha_part_288_33
    · exact alpha_part_288_34
    · exact alpha_part_288_35
    · exact alpha_part_288_36
    · exact alpha_part_288_37
    · exact alpha_part_288_38
    · exact alpha_part_288_39
    · exact alpha_part_288_40
    · exact alpha_part_288_41
    · exact alpha_part_288_42
    · exact alpha_part_288_43
    · exact alpha_part_288_44
    · exact alpha_part_288_45
    · exact alpha_part_288_46
    · exact alpha_part_288_47
    · exact alpha_part_288_48
    · exact alpha_part_288_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
