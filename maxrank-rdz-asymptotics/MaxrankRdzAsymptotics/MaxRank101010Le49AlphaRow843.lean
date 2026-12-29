module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized843 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175092236537485147351331141 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_843 (col : Nat) : specialized843 col = jrNat 843 col := by
  rfl

def alphaSpecial843 (b : Nat) : Nat :=
  sumNat (fun j => (specialized843 (20*b+j) - if 843 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_843 (b : Nat) : alphaPart 843 b = alphaSpecial843 b := by
  unfold alphaPart alphaSpecial843
  simp only [specialized_correct_843]

theorem alpha_part_843_0 : alphaPart 843 0 = 5828291343131686248534866 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_1 : alphaPart 843 1 = 6222726646957840055547334 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_2 : alphaPart 843 2 = 4894903856797687660421863 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_3 : alphaPart 843 3 = 7248622497194523840680522 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_4 : alphaPart 843 4 = 5476693583639550100250301 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_5 : alphaPart 843 5 = 4662004847499218662731699 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_6 : alphaPart 843 6 = 5871969832909087714427851 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_7 : alphaPart 843 7 = 4637335735331192479027451 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_8 : alphaPart 843 8 = 4836129561530242906586050 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_9 : alphaPart 843 9 = 5289596196170293196678038 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_10 : alphaPart 843 10 = 3991977846836665862928753 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_11 : alphaPart 843 11 = 7460523208667251341853556 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_12 : alphaPart 843 12 = 3465622324415378529301679 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_13 : alphaPart 843 13 = 5584380580081217906593619 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_14 : alphaPart 843 14 = 4518820769109997873745474 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_15 : alphaPart 843 15 = 6923564538950593164318579 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_16 : alphaPart 843 16 = 5757982825991712954021882 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_17 : alphaPart 843 17 = 4084382111752636329466409 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_18 : alphaPart 843 18 = 9354357874727022889510298 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_19 : alphaPart 843 19 = 5344458827327504642467169 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_20 : alphaPart 843 20 = 6025109305996311002376190 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_21 : alphaPart 843 21 = 6656023178242145183792097 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_22 : alphaPart 843 22 = 4502023622819737312890286 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_23 : alphaPart 843 23 = 6606445943013623145611229 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_24 : alphaPart 843 24 = 6222617868731054327823159 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_25 : alphaPart 843 25 = 4814401152342165875318242 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_26 : alphaPart 843 26 = 4677593892042676506989588 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_27 : alphaPart 843 27 = 5590147672234981726283947 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_28 : alphaPart 843 28 = 6263350897716375447514847 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_29 : alphaPart 843 29 = 5230407922544607842896486 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_30 : alphaPart 843 30 = 7115634373493704803171021 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_31 : alphaPart 843 31 = 4417572576018340293436394 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_32 : alphaPart 843 32 = 5299401009229134509853332 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_33 : alphaPart 843 33 = 5860186702587205244676433 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_34 : alphaPart 843 34 = 5171498816137266510236836 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_35 : alphaPart 843 35 = 6923039299280404702756305 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_36 : alphaPart 843 36 = 5918575808997670923613305 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_37 : alphaPart 843 37 = 3878613409481102316561452 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_38 : alphaPart 843 38 = 7447194357273112782743354 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_39 : alphaPart 843 39 = 6999447521963092805165626 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_40 : alphaPart 843 40 = 7057575563529577954686629 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_41 : alphaPart 843 41 = 4599211308565016254818933 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_42 : alphaPart 843 42 = 5895375094485403533952365 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_43 : alphaPart 843 43 = 5056428325991834877109914 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_44 : alphaPart 843 44 = 4987185588020690763003429 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_45 : alphaPart 843 45 = 6876548686309245118437504 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_46 : alphaPart 843 46 = 5400943096291076647175708 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_47 : alphaPart 843 47 = 6895558278552885122957030 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_48 : alphaPart 843 48 = 5124260170659972483313441 := by
  rw [alpha_special_eq_843]
  decide +kernel
theorem alpha_part_843_49 : alphaPart 843 49 = 6115830414986990533069474 := by
  rw [alpha_special_eq_843]
  decide +kernel

def alphaValues843 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5828291343131686248534866 else (if b < 2 then 6222726646957840055547334 else 4894903856797687660421863)) else (if b < 4 then 7248622497194523840680522 else (if b < 5 then 5476693583639550100250301 else 4662004847499218662731699))) else (if b < 9 then (if b < 7 then 5871969832909087714427851 else (if b < 8 then 4637335735331192479027451 else 4836129561530242906586050)) else (if b < 10 then 5289596196170293196678038 else (if b < 11 then 3991977846836665862928753 else 7460523208667251341853556)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3465622324415378529301679 else (if b < 14 then 5584380580081217906593619 else 4518820769109997873745474)) else (if b < 16 then 6923564538950593164318579 else (if b < 17 then 5757982825991712954021882 else 4084382111752636329466409))) else (if b < 21 then (if b < 19 then 9354357874727022889510298 else (if b < 20 then 5344458827327504642467169 else 6025109305996311002376190)) else (if b < 23 then (if b < 22 then 6656023178242145183792097 else 4502023622819737312890286) else (if b < 24 then 6606445943013623145611229 else 6222617868731054327823159))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4814401152342165875318242 else (if b < 27 then 4677593892042676506989588 else 5590147672234981726283947)) else (if b < 29 then 6263350897716375447514847 else (if b < 30 then 5230407922544607842896486 else 7115634373493704803171021))) else (if b < 34 then (if b < 32 then 4417572576018340293436394 else (if b < 33 then 5299401009229134509853332 else 5860186702587205244676433)) else (if b < 35 then 5171498816137266510236836 else (if b < 36 then 6923039299280404702756305 else 5918575808997670923613305)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3878613409481102316561452 else (if b < 39 then 7447194357273112782743354 else 6999447521963092805165626)) else (if b < 41 then 7057575563529577954686629 else (if b < 42 then 4599211308565016254818933 else 5895375094485403533952365))) else (if b < 46 then (if b < 44 then 5056428325991834877109914 else (if b < 45 then 4987185588020690763003429 else 6876548686309245118437504)) else (if b < 48 then (if b < 47 then 5400943096291076647175708 else 6895558278552885122957030) else (if b < 49 then 5124260170659972483313441 else 6115830414986990533069474))))))

theorem alpha_row_843 : alphaRow 843 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 843 380000000000000000000000000 alphaValues843
  · intro b
    fin_cases b
    · exact alpha_part_843_0
    · exact alpha_part_843_1
    · exact alpha_part_843_2
    · exact alpha_part_843_3
    · exact alpha_part_843_4
    · exact alpha_part_843_5
    · exact alpha_part_843_6
    · exact alpha_part_843_7
    · exact alpha_part_843_8
    · exact alpha_part_843_9
    · exact alpha_part_843_10
    · exact alpha_part_843_11
    · exact alpha_part_843_12
    · exact alpha_part_843_13
    · exact alpha_part_843_14
    · exact alpha_part_843_15
    · exact alpha_part_843_16
    · exact alpha_part_843_17
    · exact alpha_part_843_18
    · exact alpha_part_843_19
    · exact alpha_part_843_20
    · exact alpha_part_843_21
    · exact alpha_part_843_22
    · exact alpha_part_843_23
    · exact alpha_part_843_24
    · exact alpha_part_843_25
    · exact alpha_part_843_26
    · exact alpha_part_843_27
    · exact alpha_part_843_28
    · exact alpha_part_843_29
    · exact alpha_part_843_30
    · exact alpha_part_843_31
    · exact alpha_part_843_32
    · exact alpha_part_843_33
    · exact alpha_part_843_34
    · exact alpha_part_843_35
    · exact alpha_part_843_36
    · exact alpha_part_843_37
    · exact alpha_part_843_38
    · exact alpha_part_843_39
    · exact alpha_part_843_40
    · exact alpha_part_843_41
    · exact alpha_part_843_42
    · exact alpha_part_843_43
    · exact alpha_part_843_44
    · exact alpha_part_843_45
    · exact alpha_part_843_46
    · exact alpha_part_843_47
    · exact alpha_part_843_48
    · exact alpha_part_843_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
