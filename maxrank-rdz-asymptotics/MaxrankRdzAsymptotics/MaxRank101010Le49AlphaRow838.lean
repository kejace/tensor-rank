module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized838 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 174951892418391548174359556 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_838 (col : Nat) : specialized838 col = jrNat 838 col := by
  rfl

def alphaSpecial838 (b : Nat) : Nat :=
  sumNat (fun j => (specialized838 (20*b+j) - if 838 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_838 (b : Nat) : alphaPart 838 b = alphaSpecial838 b := by
  unfold alphaPart alphaSpecial838
  simp only [specialized_correct_838]

theorem alpha_part_838_0 : alphaPart 838 0 = 5647571579301325718623382 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_1 : alphaPart 838 1 = 6806651517762887271700003 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_2 : alphaPart 838 2 = 6716886458909794581959002 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_3 : alphaPart 838 3 = 5635023716408681652110204 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_4 : alphaPart 838 4 = 7004553883346559185779331 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_5 : alphaPart 838 5 = 6334606731325611298882370 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_6 : alphaPart 838 6 = 6129949480400399591058551 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_7 : alphaPart 838 7 = 6668555238608667780405185 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_8 : alphaPart 838 8 = 6344502172364848244810126 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_9 : alphaPart 838 9 = 6478945351448358962474056 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_10 : alphaPart 838 10 = 6092296571523465403577995 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_11 : alphaPart 838 11 = 7658547471357900854741723 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_12 : alphaPart 838 12 = 6280183485975529838565658 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_13 : alphaPart 838 13 = 7332996302454278094166455 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_14 : alphaPart 838 14 = 5547588295822801832960775 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_15 : alphaPart 838 15 = 7423436370588236481532838 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_16 : alphaPart 838 16 = 7740090929504143215670604 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_17 : alphaPart 838 17 = 6866031257339596982953163 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_18 : alphaPart 838 18 = 6542328710263584572247584 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_19 : alphaPart 838 19 = 6427951636337203241390988 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_20 : alphaPart 838 20 = 7541500762640466958439938 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_21 : alphaPart 838 21 = 7034005963345274952424214 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_22 : alphaPart 838 22 = 7274217646555058399953734 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_23 : alphaPart 838 23 = 6675237028435355662563059 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_24 : alphaPart 838 24 = 9135863125486556869589152 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_25 : alphaPart 838 25 = 10438879592481889278403436 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_26 : alphaPart 838 26 = 5871900708009188026922498 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_27 : alphaPart 838 27 = 5202948805054082454095504 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_28 : alphaPart 838 28 = 6053291462340025679207537 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_29 : alphaPart 838 29 = 6412089320543508056014063 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_30 : alphaPart 838 30 = 7388553850961118764804542 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_31 : alphaPart 838 31 = 7189213877432154924907374 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_32 : alphaPart 838 32 = 6001361829250098765041344 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_33 : alphaPart 838 33 = 5597367307666270536725290 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_34 : alphaPart 838 34 = 6520231170807841828116883 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_35 : alphaPart 838 35 = 6714820015521857486011223 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_36 : alphaPart 838 36 = 4399476799052637263236407 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_37 : alphaPart 838 37 = 7782919504013560593623379 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_38 : alphaPart 838 38 = 6270007785214109206127302 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_39 : alphaPart 838 39 = 6396641494188953113689361 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_40 : alphaPart 838 40 = 6766185998595916944505736 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_41 : alphaPart 838 41 = 9136722766128300814831131 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_42 : alphaPart 838 42 = 6924777989856461604743044 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_43 : alphaPart 838 43 = 7486104924828839039328584 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_44 : alphaPart 838 44 = 4891926545104623731391030 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_45 : alphaPart 838 45 = 4054628363768264355485846 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_46 : alphaPart 838 46 = 5235298167873656978040056 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_47 : alphaPart 838 47 = 5233710863528352320097157 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_48 : alphaPart 838 48 = 7506193744515886367427678 := by
  rw [alpha_special_eq_838]
  decide +kernel
theorem alpha_part_838_49 : alphaPart 838 49 = 6315678535084446998960770 := by
  rw [alpha_special_eq_838]
  decide +kernel

def alphaValues838 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5647571579301325718623382 else (if b < 2 then 6806651517762887271700003 else 6716886458909794581959002)) else (if b < 4 then 5635023716408681652110204 else (if b < 5 then 7004553883346559185779331 else 6334606731325611298882370))) else (if b < 9 then (if b < 7 then 6129949480400399591058551 else (if b < 8 then 6668555238608667780405185 else 6344502172364848244810126)) else (if b < 10 then 6478945351448358962474056 else (if b < 11 then 6092296571523465403577995 else 7658547471357900854741723)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6280183485975529838565658 else (if b < 14 then 7332996302454278094166455 else 5547588295822801832960775)) else (if b < 16 then 7423436370588236481532838 else (if b < 17 then 7740090929504143215670604 else 6866031257339596982953163))) else (if b < 21 then (if b < 19 then 6542328710263584572247584 else (if b < 20 then 6427951636337203241390988 else 7541500762640466958439938)) else (if b < 23 then (if b < 22 then 7034005963345274952424214 else 7274217646555058399953734) else (if b < 24 then 6675237028435355662563059 else 9135863125486556869589152))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 10438879592481889278403436 else (if b < 27 then 5871900708009188026922498 else 5202948805054082454095504)) else (if b < 29 then 6053291462340025679207537 else (if b < 30 then 6412089320543508056014063 else 7388553850961118764804542))) else (if b < 34 then (if b < 32 then 7189213877432154924907374 else (if b < 33 then 6001361829250098765041344 else 5597367307666270536725290)) else (if b < 35 then 6520231170807841828116883 else (if b < 36 then 6714820015521857486011223 else 4399476799052637263236407)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7782919504013560593623379 else (if b < 39 then 6270007785214109206127302 else 6396641494188953113689361)) else (if b < 41 then 6766185998595916944505736 else (if b < 42 then 9136722766128300814831131 else 6924777989856461604743044))) else (if b < 46 then (if b < 44 then 7486104924828839039328584 else (if b < 45 then 4891926545104623731391030 else 4054628363768264355485846)) else (if b < 48 then (if b < 47 then 5235298167873656978040056 else 5233710863528352320097157) else (if b < 49 then 7506193744515886367427678 else 6315678535084446998960770))))))

theorem alpha_row_838 : alphaRow 838 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 838 380000000000000000000000000 alphaValues838
  · intro b
    fin_cases b
    · exact alpha_part_838_0
    · exact alpha_part_838_1
    · exact alpha_part_838_2
    · exact alpha_part_838_3
    · exact alpha_part_838_4
    · exact alpha_part_838_5
    · exact alpha_part_838_6
    · exact alpha_part_838_7
    · exact alpha_part_838_8
    · exact alpha_part_838_9
    · exact alpha_part_838_10
    · exact alpha_part_838_11
    · exact alpha_part_838_12
    · exact alpha_part_838_13
    · exact alpha_part_838_14
    · exact alpha_part_838_15
    · exact alpha_part_838_16
    · exact alpha_part_838_17
    · exact alpha_part_838_18
    · exact alpha_part_838_19
    · exact alpha_part_838_20
    · exact alpha_part_838_21
    · exact alpha_part_838_22
    · exact alpha_part_838_23
    · exact alpha_part_838_24
    · exact alpha_part_838_25
    · exact alpha_part_838_26
    · exact alpha_part_838_27
    · exact alpha_part_838_28
    · exact alpha_part_838_29
    · exact alpha_part_838_30
    · exact alpha_part_838_31
    · exact alpha_part_838_32
    · exact alpha_part_838_33
    · exact alpha_part_838_34
    · exact alpha_part_838_35
    · exact alpha_part_838_36
    · exact alpha_part_838_37
    · exact alpha_part_838_38
    · exact alpha_part_838_39
    · exact alpha_part_838_40
    · exact alpha_part_838_41
    · exact alpha_part_838_42
    · exact alpha_part_838_43
    · exact alpha_part_838_44
    · exact alpha_part_838_45
    · exact alpha_part_838_46
    · exact alpha_part_838_47
    · exact alpha_part_838_48
    · exact alpha_part_838_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
