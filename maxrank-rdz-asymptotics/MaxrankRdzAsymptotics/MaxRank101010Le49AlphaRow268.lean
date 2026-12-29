module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized268 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178025325539688957807986163 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_268 (col : Nat) : specialized268 col = jrNat 268 col := by
  rfl

def alphaSpecial268 (b : Nat) : Nat :=
  sumNat (fun j => (specialized268 (20*b+j) - if 268 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_268 (b : Nat) : alphaPart 268 b = alphaSpecial268 b := by
  unfold alphaPart alphaSpecial268
  simp only [specialized_correct_268]

theorem alpha_part_268_0 : alphaPart 268 0 = 3631697490261959754056198 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_1 : alphaPart 268 1 = 4914873853578428373270082 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_2 : alphaPart 268 2 = 5107275329088148485043531 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_3 : alphaPart 268 3 = 4055657584316375595415196 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_4 : alphaPart 268 4 = 4521327568054262952415993 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_5 : alphaPart 268 5 = 5270672289981312972942566 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_6 : alphaPart 268 6 = 5362720175579717754737283 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_7 : alphaPart 268 7 = 5345478486046759794476498 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_8 : alphaPart 268 8 = 5062811718563256672480003 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_9 : alphaPart 268 9 = 4155785487931102124622135 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_10 : alphaPart 268 10 = 5638840127253749278613944 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_11 : alphaPart 268 11 = 4078636927163795866141288 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_12 : alphaPart 268 12 = 4330140329297168855267200 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_13 : alphaPart 268 13 = 5977256342511327488481361 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_14 : alphaPart 268 14 = 2702666982140133002067583 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_15 : alphaPart 268 15 = 5480582782863831682365922 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_16 : alphaPart 268 16 = 5517994101761745391770326 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_17 : alphaPart 268 17 = 4925000252426011129707369 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_18 : alphaPart 268 18 = 5510890206765382112961199 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_19 : alphaPart 268 19 = 5827044097037604212520140 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_20 : alphaPart 268 20 = 4161822400803505413181599 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_21 : alphaPart 268 21 = 5803395230975330007793958 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_22 : alphaPart 268 22 = 5110349602246043939692140 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_23 : alphaPart 268 23 = 4972823472735051640916616 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_24 : alphaPart 268 24 = 5488819199597867699587115 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_25 : alphaPart 268 25 = 5062025187701507201209928 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_26 : alphaPart 268 26 = 4155445316592458089556933 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_27 : alphaPart 268 27 = 3280326380695821438206465 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_28 : alphaPart 268 28 = 4245301296422580657059969 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_29 : alphaPart 268 29 = 5362056282275097818507045 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_30 : alphaPart 268 30 = 5728134665530034556546396 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_31 : alphaPart 268 31 = 5197031846807934568086443 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_32 : alphaPart 268 32 = 5338369691679088886216934 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_33 : alphaPart 268 33 = 4555476049656127351938988 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_34 : alphaPart 268 34 = 4866355331027978626818232 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_35 : alphaPart 268 35 = 5739231279581544302176871 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_36 : alphaPart 268 36 = 4728700580783559079429775 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_37 : alphaPart 268 37 = 5516920835279465044447036 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_38 : alphaPart 268 38 = 4455094931201388054443963 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_39 : alphaPart 268 39 = 5759837068782798268589326 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_40 : alphaPart 268 40 = 4375227347673014076863545 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_41 : alphaPart 268 41 = 6465078060472930482586042 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_42 : alphaPart 268 42 = 5398776822180118842318543 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_43 : alphaPart 268 43 = 5305923065103114947079132 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_44 : alphaPart 268 44 = 3692923125233763663569300 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_45 : alphaPart 268 45 = 5219695221468444176868095 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_46 : alphaPart 268 46 = 5097477539400450603906902 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_47 : alphaPart 268 47 = 4403306300914171249592793 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_48 : alphaPart 268 48 = 5793287617482203427383086 := by
  rw [alpha_special_eq_268]
  decide +kernel
theorem alpha_part_268_49 : alphaPart 268 49 = 6349627212509617445281376 := by
  rw [alpha_special_eq_268]
  decide +kernel

def alphaValues268 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3631697490261959754056198 else (if b < 2 then 4914873853578428373270082 else 5107275329088148485043531)) else (if b < 4 then 4055657584316375595415196 else (if b < 5 then 4521327568054262952415993 else 5270672289981312972942566))) else (if b < 9 then (if b < 7 then 5362720175579717754737283 else (if b < 8 then 5345478486046759794476498 else 5062811718563256672480003)) else (if b < 10 then 4155785487931102124622135 else (if b < 11 then 5638840127253749278613944 else 4078636927163795866141288)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4330140329297168855267200 else (if b < 14 then 5977256342511327488481361 else 2702666982140133002067583)) else (if b < 16 then 5480582782863831682365922 else (if b < 17 then 5517994101761745391770326 else 4925000252426011129707369))) else (if b < 21 then (if b < 19 then 5510890206765382112961199 else (if b < 20 then 5827044097037604212520140 else 4161822400803505413181599)) else (if b < 23 then (if b < 22 then 5803395230975330007793958 else 5110349602246043939692140) else (if b < 24 then 4972823472735051640916616 else 5488819199597867699587115))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5062025187701507201209928 else (if b < 27 then 4155445316592458089556933 else 3280326380695821438206465)) else (if b < 29 then 4245301296422580657059969 else (if b < 30 then 5362056282275097818507045 else 5728134665530034556546396))) else (if b < 34 then (if b < 32 then 5197031846807934568086443 else (if b < 33 then 5338369691679088886216934 else 4555476049656127351938988)) else (if b < 35 then 4866355331027978626818232 else (if b < 36 then 5739231279581544302176871 else 4728700580783559079429775)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5516920835279465044447036 else (if b < 39 then 4455094931201388054443963 else 5759837068782798268589326)) else (if b < 41 then 4375227347673014076863545 else (if b < 42 then 6465078060472930482586042 else 5398776822180118842318543))) else (if b < 46 then (if b < 44 then 5305923065103114947079132 else (if b < 45 then 3692923125233763663569300 else 5219695221468444176868095)) else (if b < 48 then (if b < 47 then 5097477539400450603906902 else 4403306300914171249592793) else (if b < 49 then 5793287617482203427383086 else 6349627212509617445281376))))))

theorem alpha_row_268 : alphaRow 268 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 268 380000000000000000000000000 alphaValues268
  · intro b
    fin_cases b
    · exact alpha_part_268_0
    · exact alpha_part_268_1
    · exact alpha_part_268_2
    · exact alpha_part_268_3
    · exact alpha_part_268_4
    · exact alpha_part_268_5
    · exact alpha_part_268_6
    · exact alpha_part_268_7
    · exact alpha_part_268_8
    · exact alpha_part_268_9
    · exact alpha_part_268_10
    · exact alpha_part_268_11
    · exact alpha_part_268_12
    · exact alpha_part_268_13
    · exact alpha_part_268_14
    · exact alpha_part_268_15
    · exact alpha_part_268_16
    · exact alpha_part_268_17
    · exact alpha_part_268_18
    · exact alpha_part_268_19
    · exact alpha_part_268_20
    · exact alpha_part_268_21
    · exact alpha_part_268_22
    · exact alpha_part_268_23
    · exact alpha_part_268_24
    · exact alpha_part_268_25
    · exact alpha_part_268_26
    · exact alpha_part_268_27
    · exact alpha_part_268_28
    · exact alpha_part_268_29
    · exact alpha_part_268_30
    · exact alpha_part_268_31
    · exact alpha_part_268_32
    · exact alpha_part_268_33
    · exact alpha_part_268_34
    · exact alpha_part_268_35
    · exact alpha_part_268_36
    · exact alpha_part_268_37
    · exact alpha_part_268_38
    · exact alpha_part_268_39
    · exact alpha_part_268_40
    · exact alpha_part_268_41
    · exact alpha_part_268_42
    · exact alpha_part_268_43
    · exact alpha_part_268_44
    · exact alpha_part_268_45
    · exact alpha_part_268_46
    · exact alpha_part_268_47
    · exact alpha_part_268_48
    · exact alpha_part_268_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
