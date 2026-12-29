module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized845 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178505308951760867258438025 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_845 (col : Nat) : specialized845 col = jrNat 845 col := by
  rfl

def alphaSpecial845 (b : Nat) : Nat :=
  sumNat (fun j => (specialized845 (20*b+j) - if 845 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_845 (b : Nat) : alphaPart 845 b = alphaSpecial845 b := by
  unfold alphaPart alphaSpecial845
  simp only [specialized_correct_845]

theorem alpha_part_845_0 : alphaPart 845 0 = 3855005623840712456985482 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_1 : alphaPart 845 1 = 4488545490971787201544151 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_2 : alphaPart 845 2 = 4665982199644934329924482 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_3 : alphaPart 845 3 = 4170144150133689210159279 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_4 : alphaPart 845 4 = 4329117120625991766999002 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_5 : alphaPart 845 5 = 5282280674938068998413610 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_6 : alphaPart 845 6 = 5367228197829846465409412 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_7 : alphaPart 845 7 = 6654102805376169890693139 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_8 : alphaPart 845 8 = 4372420115507857563090839 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_9 : alphaPart 845 9 = 5741173231427815733633195 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_10 : alphaPart 845 10 = 4555936219153959500252162 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_11 : alphaPart 845 11 = 4667528804443814610742358 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_12 : alphaPart 845 12 = 6298386618407783256608673 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_13 : alphaPart 845 13 = 3778332325673289117219368 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_14 : alphaPart 845 14 = 4765175982628193123819950 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_15 : alphaPart 845 15 = 4868019493148763898763355 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_16 : alphaPart 845 16 = 6075233133306189192694097 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_17 : alphaPart 845 17 = 3758443267433788056150034 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_18 : alphaPart 845 18 = 3696243718083591947490493 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_19 : alphaPart 845 19 = 4312129867729437155760473 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_20 : alphaPart 845 20 = 6272476037794495454986672 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_21 : alphaPart 845 21 = 5946461360996307407706212 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_22 : alphaPart 845 22 = 5166869994050290580532701 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_23 : alphaPart 845 23 = 4966779036535249807957598 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_24 : alphaPart 845 24 = 5767533280613604071293766 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_25 : alphaPart 845 25 = 5752170907665629852000263 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_26 : alphaPart 845 26 = 4222135185708672567146074 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_27 : alphaPart 845 27 = 5688933445981902484890539 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_28 : alphaPart 845 28 = 4465192818667982706152884 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_29 : alphaPart 845 29 = 3259967602490412853706258 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_30 : alphaPart 845 30 = 4533337618730009800047205 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_31 : alphaPart 845 31 = 6464202144122846881560129 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_32 : alphaPart 845 32 = 4694856051397464472232012 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_33 : alphaPart 845 33 = 6701604773322979800072219 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_34 : alphaPart 845 34 = 4893608059690884132359361 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_35 : alphaPart 845 35 = 5508024365542325265734487 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_36 : alphaPart 845 36 = 4170875146929641184394957 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_37 : alphaPart 845 37 = 4355229831651519520053373 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_38 : alphaPart 845 38 = 4687022077709828322050656 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_39 : alphaPart 845 39 = 5734821028347655577906546 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_40 : alphaPart 845 40 = 5643152127636860610003377 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_41 : alphaPart 845 41 = 5883603534119426203487266 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_42 : alphaPart 845 42 = 5417105148424693235109325 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_43 : alphaPart 845 43 = 4342031036866112368593491 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_44 : alphaPart 845 44 = 5379511322661018580987118 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_45 : alphaPart 845 45 = 6608494042225813735487133 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_46 : alphaPart 845 46 = 4747373250726079062961250 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_47 : alphaPart 845 47 = 4886381644401655593377789 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_48 : alphaPart 845 48 = 5701358907197827972776281 := by
  rw [alpha_special_eq_845]
  decide +kernel
theorem alpha_part_845_49 : alphaPart 845 49 = 5724254473953278238283994 := by
  rw [alpha_special_eq_845]
  decide +kernel

def alphaValues845 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3855005623840712456985482 else (if b < 2 then 4488545490971787201544151 else 4665982199644934329924482)) else (if b < 4 then 4170144150133689210159279 else (if b < 5 then 4329117120625991766999002 else 5282280674938068998413610))) else (if b < 9 then (if b < 7 then 5367228197829846465409412 else (if b < 8 then 6654102805376169890693139 else 4372420115507857563090839)) else (if b < 10 then 5741173231427815733633195 else (if b < 11 then 4555936219153959500252162 else 4667528804443814610742358)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6298386618407783256608673 else (if b < 14 then 3778332325673289117219368 else 4765175982628193123819950)) else (if b < 16 then 4868019493148763898763355 else (if b < 17 then 6075233133306189192694097 else 3758443267433788056150034))) else (if b < 21 then (if b < 19 then 3696243718083591947490493 else (if b < 20 then 4312129867729437155760473 else 6272476037794495454986672)) else (if b < 23 then (if b < 22 then 5946461360996307407706212 else 5166869994050290580532701) else (if b < 24 then 4966779036535249807957598 else 5767533280613604071293766))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5752170907665629852000263 else (if b < 27 then 4222135185708672567146074 else 5688933445981902484890539)) else (if b < 29 then 4465192818667982706152884 else (if b < 30 then 3259967602490412853706258 else 4533337618730009800047205))) else (if b < 34 then (if b < 32 then 6464202144122846881560129 else (if b < 33 then 4694856051397464472232012 else 6701604773322979800072219)) else (if b < 35 then 4893608059690884132359361 else (if b < 36 then 5508024365542325265734487 else 4170875146929641184394957)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4355229831651519520053373 else (if b < 39 then 4687022077709828322050656 else 5734821028347655577906546)) else (if b < 41 then 5643152127636860610003377 else (if b < 42 then 5883603534119426203487266 else 5417105148424693235109325))) else (if b < 46 then (if b < 44 then 4342031036866112368593491 else (if b < 45 then 5379511322661018580987118 else 6608494042225813735487133)) else (if b < 48 then (if b < 47 then 4747373250726079062961250 else 4886381644401655593377789) else (if b < 49 then 5701358907197827972776281 else 5724254473953278238283994))))))

theorem alpha_row_845 : alphaRow 845 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 845 380000000000000000000000000 alphaValues845
  · intro b
    fin_cases b
    · exact alpha_part_845_0
    · exact alpha_part_845_1
    · exact alpha_part_845_2
    · exact alpha_part_845_3
    · exact alpha_part_845_4
    · exact alpha_part_845_5
    · exact alpha_part_845_6
    · exact alpha_part_845_7
    · exact alpha_part_845_8
    · exact alpha_part_845_9
    · exact alpha_part_845_10
    · exact alpha_part_845_11
    · exact alpha_part_845_12
    · exact alpha_part_845_13
    · exact alpha_part_845_14
    · exact alpha_part_845_15
    · exact alpha_part_845_16
    · exact alpha_part_845_17
    · exact alpha_part_845_18
    · exact alpha_part_845_19
    · exact alpha_part_845_20
    · exact alpha_part_845_21
    · exact alpha_part_845_22
    · exact alpha_part_845_23
    · exact alpha_part_845_24
    · exact alpha_part_845_25
    · exact alpha_part_845_26
    · exact alpha_part_845_27
    · exact alpha_part_845_28
    · exact alpha_part_845_29
    · exact alpha_part_845_30
    · exact alpha_part_845_31
    · exact alpha_part_845_32
    · exact alpha_part_845_33
    · exact alpha_part_845_34
    · exact alpha_part_845_35
    · exact alpha_part_845_36
    · exact alpha_part_845_37
    · exact alpha_part_845_38
    · exact alpha_part_845_39
    · exact alpha_part_845_40
    · exact alpha_part_845_41
    · exact alpha_part_845_42
    · exact alpha_part_845_43
    · exact alpha_part_845_44
    · exact alpha_part_845_45
    · exact alpha_part_845_46
    · exact alpha_part_845_47
    · exact alpha_part_845_48
    · exact alpha_part_845_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
