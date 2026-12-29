module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized848 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175751318757100948459940811 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_848 (col : Nat) : specialized848 col = jrNat 848 col := by
  rfl

def alphaSpecial848 (b : Nat) : Nat :=
  sumNat (fun j => (specialized848 (20*b+j) - if 848 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_848 (b : Nat) : alphaPart 848 b = alphaSpecial848 b := by
  unfold alphaPart alphaSpecial848
  simp only [specialized_correct_848]

theorem alpha_part_848_0 : alphaPart 848 0 = 6056252182843521454344636 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_1 : alphaPart 848 1 = 5999612995750904081308651 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_2 : alphaPart 848 2 = 6678082522224970989044699 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_3 : alphaPart 848 3 = 5624098111247031220847204 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_4 : alphaPart 848 4 = 5414690014085856701079537 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_5 : alphaPart 848 5 = 7010465727210114978205065 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_6 : alphaPart 848 6 = 5592165152485524771396507 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_7 : alphaPart 848 7 = 6833951693525647225250730 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_8 : alphaPart 848 8 = 5863199664933438922205081 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_9 : alphaPart 848 9 = 5776530330882739323131935 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_10 : alphaPart 848 10 = 8152324491065903377262391 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_11 : alphaPart 848 11 = 5029564793163801454672650 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_12 : alphaPart 848 12 = 6401256265872722304796229 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_13 : alphaPart 848 13 = 4308740203101515152166655 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_14 : alphaPart 848 14 = 6100934820291918745469024 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_15 : alphaPart 848 15 = 4834996170373128774121876 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_16 : alphaPart 848 16 = 6469664078473837501182423 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_17 : alphaPart 848 17 = 4996770710750933574277248 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_18 : alphaPart 848 18 = 7426042352383216207339820 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_19 : alphaPart 848 19 = 6109549469290325916249222 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_20 : alphaPart 848 20 = 4785134461885879494423592 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_21 : alphaPart 848 21 = 5472804222924865623610576 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_22 : alphaPart 848 22 = 6451108767459530534074511 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_23 : alphaPart 848 23 = 5385303891247623061710202 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_24 : alphaPart 848 24 = 4570273246363038463340541 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_25 : alphaPart 848 25 = 6859569714065704535743530 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_26 : alphaPart 848 26 = 7416134908796155469882900 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_27 : alphaPart 848 27 = 8943387323433662773026548 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_28 : alphaPart 848 28 = 5616303885631257466739837 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_29 : alphaPart 848 29 = 4659979623082849404746616 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_30 : alphaPart 848 30 = 4261565223712054978228748 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_31 : alphaPart 848 31 = 5846989167338748690825017 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_32 : alphaPart 848 32 = 6457144167623617003650788 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_33 : alphaPart 848 33 = 4132386418865599391851945 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_34 : alphaPart 848 34 = 6673030689490031059946282 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_35 : alphaPart 848 35 = 6536360196491755791350642 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_36 : alphaPart 848 36 = 5829444311520164279722825 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_37 : alphaPart 848 37 = 6905591913056452102206545 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_38 : alphaPart 848 38 = 6034697046557180370972908 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_39 : alphaPart 848 39 = 8179449769427517683361811 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_40 : alphaPart 848 40 = 5711090318935771731798884 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_41 : alphaPart 848 41 = 7487973458903145057650252 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_42 : alphaPart 848 42 = 4757790251155978385984971 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_43 : alphaPart 848 43 = 5351591286251084955967207 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_44 : alphaPart 848 44 = 6382469932477959171756356 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_45 : alphaPart 848 45 = 6075642040055474648116685 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_46 : alphaPart 848 46 = 6773989333757280318005553 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_47 : alphaPart 848 47 = 5269178154255810114689381 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_48 : alphaPart 848 48 = 4718834808481936838195042 := by
  rw [alpha_special_eq_848]
  decide +kernel
theorem alpha_part_848_49 : alphaPart 848 49 = 5279665479220538259252130 := by
  rw [alpha_special_eq_848]
  decide +kernel

def alphaValues848 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6056252182843521454344636 else (if b < 2 then 5999612995750904081308651 else 6678082522224970989044699)) else (if b < 4 then 5624098111247031220847204 else (if b < 5 then 5414690014085856701079537 else 7010465727210114978205065))) else (if b < 9 then (if b < 7 then 5592165152485524771396507 else (if b < 8 then 6833951693525647225250730 else 5863199664933438922205081)) else (if b < 10 then 5776530330882739323131935 else (if b < 11 then 8152324491065903377262391 else 5029564793163801454672650)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6401256265872722304796229 else (if b < 14 then 4308740203101515152166655 else 6100934820291918745469024)) else (if b < 16 then 4834996170373128774121876 else (if b < 17 then 6469664078473837501182423 else 4996770710750933574277248))) else (if b < 21 then (if b < 19 then 7426042352383216207339820 else (if b < 20 then 6109549469290325916249222 else 4785134461885879494423592)) else (if b < 23 then (if b < 22 then 5472804222924865623610576 else 6451108767459530534074511) else (if b < 24 then 5385303891247623061710202 else 4570273246363038463340541))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6859569714065704535743530 else (if b < 27 then 7416134908796155469882900 else 8943387323433662773026548)) else (if b < 29 then 5616303885631257466739837 else (if b < 30 then 4659979623082849404746616 else 4261565223712054978228748))) else (if b < 34 then (if b < 32 then 5846989167338748690825017 else (if b < 33 then 6457144167623617003650788 else 4132386418865599391851945)) else (if b < 35 then 6673030689490031059946282 else (if b < 36 then 6536360196491755791350642 else 5829444311520164279722825)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6905591913056452102206545 else (if b < 39 then 6034697046557180370972908 else 8179449769427517683361811)) else (if b < 41 then 5711090318935771731798884 else (if b < 42 then 7487973458903145057650252 else 4757790251155978385984971))) else (if b < 46 then (if b < 44 then 5351591286251084955967207 else (if b < 45 then 6382469932477959171756356 else 6075642040055474648116685)) else (if b < 48 then (if b < 47 then 6773989333757280318005553 else 5269178154255810114689381) else (if b < 49 then 4718834808481936838195042 else 5279665479220538259252130))))))

theorem alpha_row_848 : alphaRow 848 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 848 380000000000000000000000000 alphaValues848
  · intro b
    fin_cases b
    · exact alpha_part_848_0
    · exact alpha_part_848_1
    · exact alpha_part_848_2
    · exact alpha_part_848_3
    · exact alpha_part_848_4
    · exact alpha_part_848_5
    · exact alpha_part_848_6
    · exact alpha_part_848_7
    · exact alpha_part_848_8
    · exact alpha_part_848_9
    · exact alpha_part_848_10
    · exact alpha_part_848_11
    · exact alpha_part_848_12
    · exact alpha_part_848_13
    · exact alpha_part_848_14
    · exact alpha_part_848_15
    · exact alpha_part_848_16
    · exact alpha_part_848_17
    · exact alpha_part_848_18
    · exact alpha_part_848_19
    · exact alpha_part_848_20
    · exact alpha_part_848_21
    · exact alpha_part_848_22
    · exact alpha_part_848_23
    · exact alpha_part_848_24
    · exact alpha_part_848_25
    · exact alpha_part_848_26
    · exact alpha_part_848_27
    · exact alpha_part_848_28
    · exact alpha_part_848_29
    · exact alpha_part_848_30
    · exact alpha_part_848_31
    · exact alpha_part_848_32
    · exact alpha_part_848_33
    · exact alpha_part_848_34
    · exact alpha_part_848_35
    · exact alpha_part_848_36
    · exact alpha_part_848_37
    · exact alpha_part_848_38
    · exact alpha_part_848_39
    · exact alpha_part_848_40
    · exact alpha_part_848_41
    · exact alpha_part_848_42
    · exact alpha_part_848_43
    · exact alpha_part_848_44
    · exact alpha_part_848_45
    · exact alpha_part_848_46
    · exact alpha_part_848_47
    · exact alpha_part_848_48
    · exact alpha_part_848_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
