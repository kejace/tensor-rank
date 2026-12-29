module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized278 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1249778793912223143334936 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r988 col / rDen col % 65536))) + (1121998012060392856583142 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r998 col / rDen col % 65536))) + (1389424065518828744803960 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1008 col / rDen col % 65536))) + (1135981583195881607326742 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1018 col / rDen col % 65536))) + (1084458769535216135664740 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1028 col / rDen col % 65536))) + (1302807656568844481919732 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1038 col / rDen col % 65536))) + (1217927789288317852128482 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1048 col / rDen col % 65536))) + (1198627904729098671871072 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1058 col / rDen col % 65536))) + (1163066654600946596946694 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1068 col / rDen col % 65536))) + (1074636236410441354757994 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1078 col / rDen col % 65536))) + (1174865518307792238476826 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1088 col / rDen col % 65536))) + (1170771113935482213880176 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1098 col / rDen col % 65536))) + (1059774753602403946480935 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1108 col / rDen col % 65536))) + (1250787036615736380225926 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1118 col / rDen col % 65536))) + (1193520008833674548493627 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1128 col / rDen col % 65536))) + (1025246442189301986074716 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1138 col / rDen col % 65536))) + (1038029697104657776876459 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1148 col / rDen col % 65536))) + (1163250371510800444117948 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1158 col / rDen col % 65536))) + (1188758598385429170813747 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1168 col / rDen col % 65536))) + (1192837862701122054910564 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1178 col / rDen col % 65536))) + (1101380486142021123496825 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1188 col / rDen col % 65536))) + (1209328436237140021999267 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1198 col / rDen col % 65536))) + (1166832260781919743302278 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1208 col / rDen col % 65536))) + (1213298254968079326913441 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1218 col / rDen col % 65536))) + (985858152038636566140553 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1228 col / rDen col % 65536))) + (1213094059289132847106864 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1238 col / rDen col % 65536))) + (1254943912371650315650039 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1248 col / rDen col % 65536))) + (1292366771130988160865492 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1258 col / rDen col % 65536))) + (1184904869225401828649245 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1268 col / rDen col % 65536))) + (1359616203272808814562953 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1278 col / rDen col % 65536))) + (1182591461137700355918300 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1288 col / rDen col % 65536))) + (1330807751927249529707360 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1298 col / rDen col % 65536))) + (1208470943650572667201203 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1308 col / rDen col % 65536))) + (1030456001758363817595472 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1318 col / rDen col % 65536))) + (1193712649050534825205179 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1328 col / rDen col % 65536))) + (1130547534186611146833264 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1338 col / rDen col % 65536))) + (1161600361589686290572809 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1348 col / rDen col % 65536))) + (1208001068027636267735334 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1358 col / rDen col % 65536))) + (1232261698825376902028266 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1368 col / rDen col % 65536))) + (1194629758211191132871482 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1378 col / rDen col % 65536))) + (1229734855446886472601616 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1388 col / rDen col % 65536))) + (1214847977967937243313332 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1398 col / rDen col % 65536))) + (1202574963608274321317326 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1408 col / rDen col % 65536))) + (951503027003290846322221 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1418 col / rDen col % 65536))) + (1062062599164933625671436 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1428 col / rDen col % 65536))) + (1135319232187188673202743 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1438 col / rDen col % 65536))) + (1119614157119178943317211 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1448 col / rDen col % 65536))) + (1167662232704451724863504 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1458 col / rDen col % 65536))) + (1352912049719616273115134 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177039874542893701129059374 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_278 (col : Nat) : specialized278 col = jrNat 278 col := by
  rfl

def alphaSpecial278 (b : Nat) : Nat :=
  sumNat (fun j => (specialized278 (20*b+j) - if 278 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_278 (b : Nat) : alphaPart 278 b = alphaSpecial278 b := by
  unfold alphaPart alphaSpecial278
  simp only [specialized_correct_278]

theorem alpha_part_278_0 : alphaPart 278 0 = 4683644864048059982965588 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_1 : alphaPart 278 1 = 4793476755631974900497303 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_2 : alphaPart 278 2 = 4732903276688604377618974 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_3 : alphaPart 278 3 = 4968719955846604966793361 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_4 : alphaPart 278 4 = 4613783025798135872286548 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_5 : alphaPart 278 5 = 4023115848344331277537393 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_6 : alphaPart 278 6 = 4097765925922526756587590 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_7 : alphaPart 278 7 = 5820920910961239544927690 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_8 : alphaPart 278 8 = 5285357427208400098518699 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_9 : alphaPart 278 9 = 4317806941406559267080295 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_10 : alphaPart 278 10 = 5206832237992275641007717 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_11 : alphaPart 278 11 = 3820593665128122355980475 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_12 : alphaPart 278 12 = 4276021750558095590653121 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_13 : alphaPart 278 13 = 4547044109117772181683914 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_14 : alphaPart 278 14 = 6678788037671365180912437 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_15 : alphaPart 278 15 = 4489892668011146995060741 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_16 : alphaPart 278 16 = 4167208702851515695471038 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_17 : alphaPart 278 17 = 4773394923761898594251013 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_18 : alphaPart 278 18 = 4346416999904206569886934 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_19 : alphaPart 278 19 = 4604116199009249562922959 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_20 : alphaPart 278 20 = 6243298433862998583999302 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_21 : alphaPart 278 21 = 4896911372877976236385235 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_22 : alphaPart 278 22 = 6120722622170352742021710 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_23 : alphaPart 278 23 = 2905581736866588479144443 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_24 : alphaPart 278 24 = 4753117001505260961922801 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_25 : alphaPart 278 25 = 5263957352434092586327989 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_26 : alphaPart 278 26 = 5920411398672883313172399 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_27 : alphaPart 278 27 = 4567703034791134530423344 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_28 : alphaPart 278 28 = 4448634328344153033544377 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_29 : alphaPart 278 29 = 5303355342469573393506079 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_30 : alphaPart 278 30 = 4646667635406241631282353 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_31 : alphaPart 278 31 = 5492156266989268783818268 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_32 : alphaPart 278 32 = 4913243643383678119928673 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_33 : alphaPart 278 33 = 5993381381849318887401733 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_34 : alphaPart 278 34 = 5117758028070342255423899 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_35 : alphaPart 278 35 = 3926113768834239433978032 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_36 : alphaPart 278 36 = 4769573542223298522390447 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_37 : alphaPart 278 37 = 3445497555521606599862054 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_38 : alphaPart 278 38 = 4290711125323948646433154 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_39 : alphaPart 278 39 = 4356752543417170443114390 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_40 : alphaPart 278 40 = 3951124801735772281003308 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_41 : alphaPart 278 41 = 5571182487681991172570226 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_42 : alphaPart 278 42 = 5249389213142600414924291 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_43 : alphaPart 278 43 = 5161950956168496622398722 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_44 : alphaPart 278 44 = 5241594109758049559236458 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_45 : alphaPart 278 45 = 3620515688927535461967847 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_46 : alphaPart 278 46 = 6052343978604628215313539 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_47 : alphaPart 278 47 = 5559202906385796561503826 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_48 : alphaPart 278 48 = 5242186423219636788396745 := by
  rw [alpha_special_eq_278]
  decide +kernel
theorem alpha_part_278_49 : alphaPart 278 49 = 5472898859087146382694315 := by
  rw [alpha_special_eq_278]
  decide +kernel

def alphaValues278 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4683644864048059982965588 else (if b < 2 then 4793476755631974900497303 else 4732903276688604377618974)) else (if b < 4 then 4968719955846604966793361 else (if b < 5 then 4613783025798135872286548 else 4023115848344331277537393))) else (if b < 9 then (if b < 7 then 4097765925922526756587590 else (if b < 8 then 5820920910961239544927690 else 5285357427208400098518699)) else (if b < 10 then 4317806941406559267080295 else (if b < 11 then 5206832237992275641007717 else 3820593665128122355980475)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4276021750558095590653121 else (if b < 14 then 4547044109117772181683914 else 6678788037671365180912437)) else (if b < 16 then 4489892668011146995060741 else (if b < 17 then 4167208702851515695471038 else 4773394923761898594251013))) else (if b < 21 then (if b < 19 then 4346416999904206569886934 else (if b < 20 then 4604116199009249562922959 else 6243298433862998583999302)) else (if b < 23 then (if b < 22 then 4896911372877976236385235 else 6120722622170352742021710) else (if b < 24 then 2905581736866588479144443 else 4753117001505260961922801))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5263957352434092586327989 else (if b < 27 then 5920411398672883313172399 else 4567703034791134530423344)) else (if b < 29 then 4448634328344153033544377 else (if b < 30 then 5303355342469573393506079 else 4646667635406241631282353))) else (if b < 34 then (if b < 32 then 5492156266989268783818268 else (if b < 33 then 4913243643383678119928673 else 5993381381849318887401733)) else (if b < 35 then 5117758028070342255423899 else (if b < 36 then 3926113768834239433978032 else 4769573542223298522390447)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3445497555521606599862054 else (if b < 39 then 4290711125323948646433154 else 4356752543417170443114390)) else (if b < 41 then 3951124801735772281003308 else (if b < 42 then 5571182487681991172570226 else 5249389213142600414924291))) else (if b < 46 then (if b < 44 then 5161950956168496622398722 else (if b < 45 then 5241594109758049559236458 else 3620515688927535461967847)) else (if b < 48 then (if b < 47 then 6052343978604628215313539 else 5559202906385796561503826) else (if b < 49 then 5242186423219636788396745 else 5472898859087146382694315))))))

theorem alpha_row_278 : alphaRow 278 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 278 380000000000000000000000000 alphaValues278
  · intro b
    fin_cases b
    · exact alpha_part_278_0
    · exact alpha_part_278_1
    · exact alpha_part_278_2
    · exact alpha_part_278_3
    · exact alpha_part_278_4
    · exact alpha_part_278_5
    · exact alpha_part_278_6
    · exact alpha_part_278_7
    · exact alpha_part_278_8
    · exact alpha_part_278_9
    · exact alpha_part_278_10
    · exact alpha_part_278_11
    · exact alpha_part_278_12
    · exact alpha_part_278_13
    · exact alpha_part_278_14
    · exact alpha_part_278_15
    · exact alpha_part_278_16
    · exact alpha_part_278_17
    · exact alpha_part_278_18
    · exact alpha_part_278_19
    · exact alpha_part_278_20
    · exact alpha_part_278_21
    · exact alpha_part_278_22
    · exact alpha_part_278_23
    · exact alpha_part_278_24
    · exact alpha_part_278_25
    · exact alpha_part_278_26
    · exact alpha_part_278_27
    · exact alpha_part_278_28
    · exact alpha_part_278_29
    · exact alpha_part_278_30
    · exact alpha_part_278_31
    · exact alpha_part_278_32
    · exact alpha_part_278_33
    · exact alpha_part_278_34
    · exact alpha_part_278_35
    · exact alpha_part_278_36
    · exact alpha_part_278_37
    · exact alpha_part_278_38
    · exact alpha_part_278_39
    · exact alpha_part_278_40
    · exact alpha_part_278_41
    · exact alpha_part_278_42
    · exact alpha_part_278_43
    · exact alpha_part_278_44
    · exact alpha_part_278_45
    · exact alpha_part_278_46
    · exact alpha_part_278_47
    · exact alpha_part_278_48
    · exact alpha_part_278_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
