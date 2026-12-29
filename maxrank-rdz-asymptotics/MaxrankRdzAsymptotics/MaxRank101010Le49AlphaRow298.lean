module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized298 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178054094150525679773599967 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_298 (col : Nat) : specialized298 col = jrNat 298 col := by
  rfl

def alphaSpecial298 (b : Nat) : Nat :=
  sumNat (fun j => (specialized298 (20*b+j) - if 298 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_298 (b : Nat) : alphaPart 298 b = alphaSpecial298 b := by
  unfold alphaPart alphaSpecial298
  simp only [specialized_correct_298]

theorem alpha_part_298_0 : alphaPart 298 0 = 6482371297489652884431505 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_1 : alphaPart 298 1 = 3679615332344666838222867 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_2 : alphaPart 298 2 = 3786543690860138938828349 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_3 : alphaPart 298 3 = 5297542856884679906197302 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_4 : alphaPart 298 4 = 4680553704407159365850197 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_5 : alphaPart 298 5 = 5174515300920508003243471 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_6 : alphaPart 298 6 = 4671261432974579079597098 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_7 : alphaPart 298 7 = 4540960310711012865669729 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_8 : alphaPart 298 8 = 4222874982805402299689145 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_9 : alphaPart 298 9 = 5373723111369095843245146 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_10 : alphaPart 298 10 = 4313841966324122721433302 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_11 : alphaPart 298 11 = 4892208560197169482883660 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_12 : alphaPart 298 12 = 5343719721547370542803477 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_13 : alphaPart 298 13 = 4226715622273694449444987 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_14 : alphaPart 298 14 = 4317352150629155688774042 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_15 : alphaPart 298 15 = 5432258938613445858795954 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_16 : alphaPart 298 16 = 4484719312103313356238571 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_17 : alphaPart 298 17 = 4020766618441124167833955 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_18 : alphaPart 298 18 = 5475284134059689638925385 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_19 : alphaPart 298 19 = 3701975843044482770161937 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_20 : alphaPart 298 20 = 5446261537443744431102460 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_21 : alphaPart 298 21 = 4411603772723964645211786 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_22 : alphaPart 298 22 = 4834298383509365307065823 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_23 : alphaPart 298 23 = 4569695420027825608562995 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_24 : alphaPart 298 24 = 6087438224153640156525061 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_25 : alphaPart 298 25 = 6436668724765582065156196 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_26 : alphaPart 298 26 = 3260554543613346493770209 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_27 : alphaPart 298 27 = 4320713209044621294266250 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_28 : alphaPart 298 28 = 4701776915491766638085418 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_29 : alphaPart 298 29 = 6195747602079405712941033 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_30 : alphaPart 298 30 = 4106229340202426851801086 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_31 : alphaPart 298 31 = 4524609663978765198629271 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_32 : alphaPart 298 32 = 5150237446331983668991225 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_33 : alphaPart 298 33 = 4188841215276518235372217 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_34 : alphaPart 298 34 = 4011802437296383033172201 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_35 : alphaPart 298 35 = 3311190682381890022791309 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_36 : alphaPart 298 36 = 6513534462837893815568142 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_37 : alphaPart 298 37 = 4291871290696829364917935 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_38 : alphaPart 298 38 = 4730304282982190844061899 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_39 : alphaPart 298 39 = 4415437981896732920220595 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_40 : alphaPart 298 40 = 4652831803689672047449850 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_41 : alphaPart 298 41 = 4818683862881261274881001 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_42 : alphaPart 298 42 = 4361554052952685999351812 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_43 : alphaPart 298 43 = 3620240564939306613699489 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_44 : alphaPart 298 44 = 3584565250915378252042241 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_45 : alphaPart 298 45 = 3228565407329440336681861 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_46 : alphaPart 298 46 = 6702932138642559982213091 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_47 : alphaPart 298 47 = 5488066959131496210610479 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_48 : alphaPart 298 48 = 5442851063154731319777571 := by
  rw [alpha_special_eq_298]
  decide +kernel
theorem alpha_part_298_49 : alphaPart 298 49 = 5610174488170734558606918 := by
  rw [alpha_special_eq_298]
  decide +kernel

def alphaValues298 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6482371297489652884431505 else (if b < 2 then 3679615332344666838222867 else 3786543690860138938828349)) else (if b < 4 then 5297542856884679906197302 else (if b < 5 then 4680553704407159365850197 else 5174515300920508003243471))) else (if b < 9 then (if b < 7 then 4671261432974579079597098 else (if b < 8 then 4540960310711012865669729 else 4222874982805402299689145)) else (if b < 10 then 5373723111369095843245146 else (if b < 11 then 4313841966324122721433302 else 4892208560197169482883660)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5343719721547370542803477 else (if b < 14 then 4226715622273694449444987 else 4317352150629155688774042)) else (if b < 16 then 5432258938613445858795954 else (if b < 17 then 4484719312103313356238571 else 4020766618441124167833955))) else (if b < 21 then (if b < 19 then 5475284134059689638925385 else (if b < 20 then 3701975843044482770161937 else 5446261537443744431102460)) else (if b < 23 then (if b < 22 then 4411603772723964645211786 else 4834298383509365307065823) else (if b < 24 then 4569695420027825608562995 else 6087438224153640156525061))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6436668724765582065156196 else (if b < 27 then 3260554543613346493770209 else 4320713209044621294266250)) else (if b < 29 then 4701776915491766638085418 else (if b < 30 then 6195747602079405712941033 else 4106229340202426851801086))) else (if b < 34 then (if b < 32 then 4524609663978765198629271 else (if b < 33 then 5150237446331983668991225 else 4188841215276518235372217)) else (if b < 35 then 4011802437296383033172201 else (if b < 36 then 3311190682381890022791309 else 6513534462837893815568142)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4291871290696829364917935 else (if b < 39 then 4730304282982190844061899 else 4415437981896732920220595)) else (if b < 41 then 4652831803689672047449850 else (if b < 42 then 4818683862881261274881001 else 4361554052952685999351812))) else (if b < 46 then (if b < 44 then 3620240564939306613699489 else (if b < 45 then 3584565250915378252042241 else 3228565407329440336681861)) else (if b < 48 then (if b < 47 then 6702932138642559982213091 else 5488066959131496210610479) else (if b < 49 then 5442851063154731319777571 else 5610174488170734558606918))))))

theorem alpha_row_298 : alphaRow 298 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 298 380000000000000000000000000 alphaValues298
  · intro b
    fin_cases b
    · exact alpha_part_298_0
    · exact alpha_part_298_1
    · exact alpha_part_298_2
    · exact alpha_part_298_3
    · exact alpha_part_298_4
    · exact alpha_part_298_5
    · exact alpha_part_298_6
    · exact alpha_part_298_7
    · exact alpha_part_298_8
    · exact alpha_part_298_9
    · exact alpha_part_298_10
    · exact alpha_part_298_11
    · exact alpha_part_298_12
    · exact alpha_part_298_13
    · exact alpha_part_298_14
    · exact alpha_part_298_15
    · exact alpha_part_298_16
    · exact alpha_part_298_17
    · exact alpha_part_298_18
    · exact alpha_part_298_19
    · exact alpha_part_298_20
    · exact alpha_part_298_21
    · exact alpha_part_298_22
    · exact alpha_part_298_23
    · exact alpha_part_298_24
    · exact alpha_part_298_25
    · exact alpha_part_298_26
    · exact alpha_part_298_27
    · exact alpha_part_298_28
    · exact alpha_part_298_29
    · exact alpha_part_298_30
    · exact alpha_part_298_31
    · exact alpha_part_298_32
    · exact alpha_part_298_33
    · exact alpha_part_298_34
    · exact alpha_part_298_35
    · exact alpha_part_298_36
    · exact alpha_part_298_37
    · exact alpha_part_298_38
    · exact alpha_part_298_39
    · exact alpha_part_298_40
    · exact alpha_part_298_41
    · exact alpha_part_298_42
    · exact alpha_part_298_43
    · exact alpha_part_298_44
    · exact alpha_part_298_45
    · exact alpha_part_298_46
    · exact alpha_part_298_47
    · exact alpha_part_298_48
    · exact alpha_part_298_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
