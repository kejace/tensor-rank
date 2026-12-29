module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized248 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178209462017121073955638241 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_248 (col : Nat) : specialized248 col = jrNat 248 col := by
  rfl

def alphaSpecial248 (b : Nat) : Nat :=
  sumNat (fun j => (specialized248 (20*b+j) - if 248 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_248 (b : Nat) : alphaPart 248 b = alphaSpecial248 b := by
  unfold alphaPart alphaSpecial248
  simp only [specialized_correct_248]

theorem alpha_part_248_0 : alphaPart 248 0 = 5970698359208866906291347 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_1 : alphaPart 248 1 = 6132558786063247003223113 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_2 : alphaPart 248 2 = 6535065353052739241747341 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_3 : alphaPart 248 3 = 3577428155667438489915793 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_4 : alphaPart 248 4 = 4428539829333523826433116 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_5 : alphaPart 248 5 = 4438915267836574378801508 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_6 : alphaPart 248 6 = 5127948764148901495655560 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_7 : alphaPart 248 7 = 5254177570860478207790296 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_8 : alphaPart 248 8 = 4250040449768696285168820 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_9 : alphaPart 248 9 = 4549242456007614760063765 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_10 : alphaPart 248 10 = 6294142585969527389754198 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_11 : alphaPart 248 11 = 5827132082165720705084768 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_12 : alphaPart 248 12 = 6328289097479215003972313 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_13 : alphaPart 248 13 = 5902133587877883892737841 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_14 : alphaPart 248 14 = 4376499211831003671494130 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_15 : alphaPart 248 15 = 7117061413091221356167403 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_16 : alphaPart 248 16 = 6757539359030711866699897 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_17 : alphaPart 248 17 = 5372678172892967700798560 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_18 : alphaPart 248 18 = 5085226922992662121970837 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_19 : alphaPart 248 19 = 5653009642405778012854935 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_20 : alphaPart 248 20 = 5686048778002858511816802 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_21 : alphaPart 248 21 = 4989463602381876447124446 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_22 : alphaPart 248 22 = 6007587362034412100125352 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_23 : alphaPart 248 23 = 4225559343214101140619316 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_24 : alphaPart 248 24 = 6434021948461677535226321 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_25 : alphaPart 248 25 = 4358458654110120177678069 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_26 : alphaPart 248 26 = 5099874731676605300697462 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_27 : alphaPart 248 27 = 3870734412342217722423592 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_28 : alphaPart 248 28 = 5722348139558287173907995 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_29 : alphaPart 248 29 = 4745818844818167641970476 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_30 : alphaPart 248 30 = 5159543620413551870708081 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_31 : alphaPart 248 31 = 4706741832049687253664753 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_32 : alphaPart 248 32 = 6288594432404695747388849 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_33 : alphaPart 248 33 = 6309728063561412258868612 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_34 : alphaPart 248 34 = 3899269054749018357688146 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_35 : alphaPart 248 35 = 5970466510723750640554415 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_36 : alphaPart 248 36 = 5403477125220149059425270 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_37 : alphaPart 248 37 = 5236389948402009063507414 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_38 : alphaPart 248 38 = 4763619396016416759705184 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_39 : alphaPart 248 39 = 3600074496098880835145705 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_40 : alphaPart 248 40 = 4929519916800426507410340 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_41 : alphaPart 248 41 = 5060700082209835092875954 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_42 : alphaPart 248 42 = 4997120269993371064805327 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_43 : alphaPart 248 43 = 5020982726239213973397436 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_44 : alphaPart 248 44 = 3588431485823249564398410 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_45 : alphaPart 248 45 = 6700935768099392541139669 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_46 : alphaPart 248 46 = 7242395580411402306337474 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_47 : alphaPart 248 47 = 6046200500785594197707957 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_48 : alphaPart 248 48 = 5315910462171033601497894 := by
  rw [alpha_special_eq_248]
  decide +kernel
theorem alpha_part_248_49 : alphaPart 248 49 = 5452589536491715348443739 := by
  rw [alpha_special_eq_248]
  decide +kernel

def alphaValues248 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5970698359208866906291347 else (if b < 2 then 6132558786063247003223113 else 6535065353052739241747341)) else (if b < 4 then 3577428155667438489915793 else (if b < 5 then 4428539829333523826433116 else 4438915267836574378801508))) else (if b < 9 then (if b < 7 then 5127948764148901495655560 else (if b < 8 then 5254177570860478207790296 else 4250040449768696285168820)) else (if b < 10 then 4549242456007614760063765 else (if b < 11 then 6294142585969527389754198 else 5827132082165720705084768)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6328289097479215003972313 else (if b < 14 then 5902133587877883892737841 else 4376499211831003671494130)) else (if b < 16 then 7117061413091221356167403 else (if b < 17 then 6757539359030711866699897 else 5372678172892967700798560))) else (if b < 21 then (if b < 19 then 5085226922992662121970837 else (if b < 20 then 5653009642405778012854935 else 5686048778002858511816802)) else (if b < 23 then (if b < 22 then 4989463602381876447124446 else 6007587362034412100125352) else (if b < 24 then 4225559343214101140619316 else 6434021948461677535226321))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4358458654110120177678069 else (if b < 27 then 5099874731676605300697462 else 3870734412342217722423592)) else (if b < 29 then 5722348139558287173907995 else (if b < 30 then 4745818844818167641970476 else 5159543620413551870708081))) else (if b < 34 then (if b < 32 then 4706741832049687253664753 else (if b < 33 then 6288594432404695747388849 else 6309728063561412258868612)) else (if b < 35 then 3899269054749018357688146 else (if b < 36 then 5970466510723750640554415 else 5403477125220149059425270)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5236389948402009063507414 else (if b < 39 then 4763619396016416759705184 else 3600074496098880835145705)) else (if b < 41 then 4929519916800426507410340 else (if b < 42 then 5060700082209835092875954 else 4997120269993371064805327))) else (if b < 46 then (if b < 44 then 5020982726239213973397436 else (if b < 45 then 3588431485823249564398410 else 6700935768099392541139669)) else (if b < 48 then (if b < 47 then 7242395580411402306337474 else 6046200500785594197707957) else (if b < 49 then 5315910462171033601497894 else 5452589536491715348443739))))))

theorem alpha_row_248 : alphaRow 248 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 248 380000000000000000000000000 alphaValues248
  · intro b
    fin_cases b
    · exact alpha_part_248_0
    · exact alpha_part_248_1
    · exact alpha_part_248_2
    · exact alpha_part_248_3
    · exact alpha_part_248_4
    · exact alpha_part_248_5
    · exact alpha_part_248_6
    · exact alpha_part_248_7
    · exact alpha_part_248_8
    · exact alpha_part_248_9
    · exact alpha_part_248_10
    · exact alpha_part_248_11
    · exact alpha_part_248_12
    · exact alpha_part_248_13
    · exact alpha_part_248_14
    · exact alpha_part_248_15
    · exact alpha_part_248_16
    · exact alpha_part_248_17
    · exact alpha_part_248_18
    · exact alpha_part_248_19
    · exact alpha_part_248_20
    · exact alpha_part_248_21
    · exact alpha_part_248_22
    · exact alpha_part_248_23
    · exact alpha_part_248_24
    · exact alpha_part_248_25
    · exact alpha_part_248_26
    · exact alpha_part_248_27
    · exact alpha_part_248_28
    · exact alpha_part_248_29
    · exact alpha_part_248_30
    · exact alpha_part_248_31
    · exact alpha_part_248_32
    · exact alpha_part_248_33
    · exact alpha_part_248_34
    · exact alpha_part_248_35
    · exact alpha_part_248_36
    · exact alpha_part_248_37
    · exact alpha_part_248_38
    · exact alpha_part_248_39
    · exact alpha_part_248_40
    · exact alpha_part_248_41
    · exact alpha_part_248_42
    · exact alpha_part_248_43
    · exact alpha_part_248_44
    · exact alpha_part_248_45
    · exact alpha_part_248_46
    · exact alpha_part_248_47
    · exact alpha_part_248_48
    · exact alpha_part_248_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
