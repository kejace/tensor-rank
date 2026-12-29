module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized841 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352945948816748262392284 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r981 col / rDen col % 65536))) + (1241667899012047345978876 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r991 col / rDen col % 65536))) + (1044505112841003046978445 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1001 col / rDen col % 65536))) + (1360438888275514333445562 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1011 col / rDen col % 65536))) + (1038619295685474429538165 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1021 col / rDen col % 65536))) + (1159575901307472533199250 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1031 col / rDen col % 65536))) + (1072714903314046359428006 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1041 col / rDen col % 65536))) + (1269067285712460555447732 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1051 col / rDen col % 65536))) + (1034305079035085225296696 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1061 col / rDen col % 65536))) + (1205074023982839425907352 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1071 col / rDen col % 65536))) + (1170288735517490422136149 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1081 col / rDen col % 65536))) + (1139846946274921893810010 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1091 col / rDen col % 65536))) + (1343158894954137286780871 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1101 col / rDen col % 65536))) + (1220693452618269106566562 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1111 col / rDen col % 65536))) + (1211100065885397686671876 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1121 col / rDen col % 65536))) + (1211441478284997140948971 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1131 col / rDen col % 65536))) + (1262704324117723888837976 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1141 col / rDen col % 65536))) + (1403884244588410864688085 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1151 col / rDen col % 65536))) + (1263334249932768480651480 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1161 col / rDen col % 65536))) + (1359029250547733014106176 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1171 col / rDen col % 65536))) + (1300852491422291431817236 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1181 col / rDen col % 65536))) + (1156056086559004483185568 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1191 col / rDen col % 65536))) + (1150724711769490970514962 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1201 col / rDen col % 65536))) + (1211917172449615890747028 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1211 col / rDen col % 65536))) + (1260558359240276578656496 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1221 col / rDen col % 65536))) + (1146353792416693563640946 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1231 col / rDen col % 65536))) + (1207583552623098062431072 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1241 col / rDen col % 65536))) + (1204850446722666612903255 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1251 col / rDen col % 65536))) + (1209802619061918792071145 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1261 col / rDen col % 65536))) + (1143708175168717439032616 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1271 col / rDen col % 65536))) + (1278130489981734888020952 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1281 col / rDen col % 65536))) + (1242636255416679997611422 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1291 col / rDen col % 65536))) + (1344609266014568590007500 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1301 col / rDen col % 65536))) + (1281848139089561880005250 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1311 col / rDen col % 65536))) + (1185307085165502007046410 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1321 col / rDen col % 65536))) + (1211170749782742387397330 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1331 col / rDen col % 65536))) + (1288790776460570343647612 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1341 col / rDen col % 65536))) + (1176101241042727386294700 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1351 col / rDen col % 65536))) + (1209914813616672244222696 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1361 col / rDen col % 65536))) + (1207977166484101543732324 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1371 col / rDen col % 65536))) + (1165319203389133229291191 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1381 col / rDen col % 65536))) + (1166115689997362622053909 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1391 col / rDen col % 65536))) + (1153591458199161773597850 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1401 col / rDen col % 65536))) + (1286186888082279059018638 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1411 col / rDen col % 65536))) + (1068620978521260409180100 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1421 col / rDen col % 65536))) + (1208480855481449329080544 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1431 col / rDen col % 65536))) + (1207865785886840485016058 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1441 col / rDen col % 65536))) + (1222801088582583498731524 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1451 col / rDen col % 65536))) + (1207445122198986715585692 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177693395268591818583411892 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_841 (col : Nat) : specialized841 col = jrNat 841 col := by
  rfl

def alphaSpecial841 (b : Nat) : Nat :=
  sumNat (fun j => (specialized841 (20*b+j) - if 841 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_841 (b : Nat) : alphaPart 841 b = alphaSpecial841 b := by
  unfold alphaPart alphaSpecial841
  simp only [specialized_correct_841]

theorem alpha_part_841_0 : alphaPart 841 0 = 5510983509921938057224519 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_1 : alphaPart 841 1 = 4402964795416622097923523 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_2 : alphaPart 841 2 = 4585155027357841338858911 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_3 : alphaPart 841 3 = 7313052753769863907266292 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_4 : alphaPart 841 4 = 4681585287216727728748820 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_5 : alphaPart 841 5 = 5015945384447133686413183 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_6 : alphaPart 841 6 = 5860927738892559688412524 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_7 : alphaPart 841 7 = 4560166751589123734345306 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_8 : alphaPart 841 8 = 3954325172699023084820522 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_9 : alphaPart 841 9 = 4938497678382361636949697 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_10 : alphaPart 841 10 = 4952789875396317841050759 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_11 : alphaPart 841 11 = 4850669588450081408497169 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_12 : alphaPart 841 12 = 3463334686127865318911395 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_13 : alphaPart 841 13 = 4263477583766200763257544 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_14 : alphaPart 841 14 = 3848189062336709683423755 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_15 : alphaPart 841 15 = 5591739634856908060046271 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_16 : alphaPart 841 16 = 4632111368370080893555536 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_17 : alphaPart 841 17 = 3578027878398559737564560 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_18 : alphaPart 841 18 = 3445645680831338545468158 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_19 : alphaPart 841 19 = 4659567766567252498758656 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_20 : alphaPart 841 20 = 4036557156113415513943686 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_21 : alphaPart 841 21 = 5420692824335922659960582 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_22 : alphaPart 841 22 = 5317807656532088452315862 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_23 : alphaPart 841 23 = 4196440843787559796108323 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_24 : alphaPart 841 24 = 5421499560762193666018760 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_25 : alphaPart 841 25 = 5522429133412806629720418 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_26 : alphaPart 841 26 = 6459469744603360019353533 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_27 : alphaPart 841 27 = 4699650229573316227188434 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_28 : alphaPart 841 28 = 3696435659141212323946217 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_29 : alphaPart 841 29 = 4930698678279349810148870 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_30 : alphaPart 841 30 = 5262168528457471598240957 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_31 : alphaPart 841 31 = 3435405078024730305193473 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_32 : alphaPart 841 32 = 6638936337783934811791756 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_33 : alphaPart 841 33 = 3951655429661771071210888 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_34 : alphaPart 841 34 = 4704237926088170006043031 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_35 : alphaPart 841 35 = 5213185883261174976884496 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_36 : alphaPart 841 36 = 5877568474705048108304873 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_37 : alphaPart 841 37 = 3957021009581887103807898 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_38 : alphaPart 841 38 = 5158930359862120173546963 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_39 : alphaPart 841 39 = 5185176720667631786846555 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_40 : alphaPart 841 40 = 5998264614549330732061421 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_41 : alphaPart 841 41 = 5332672321527595181961291 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_42 : alphaPart 841 42 = 4507267973259662362628528 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_43 : alphaPart 841 43 = 5569358616620769573915680 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_44 : alphaPart 841 44 = 5561141963850240010914236 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_45 : alphaPart 841 45 = 6006848689209195074994508 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_46 : alphaPart 841 46 = 3816099670971324703933852 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_47 : alphaPart 841 47 = 5309336529830999033668747 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_48 : alphaPart 841 48 = 6271436973159384707834530 := by
  rw [alpha_special_eq_841]
  decide +kernel
theorem alpha_part_841_49 : alphaPart 841 49 = 5637838086766449118183244 := by
  rw [alpha_special_eq_841]
  decide +kernel

def alphaValues841 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5510983509921938057224519 else (if b < 2 then 4402964795416622097923523 else 4585155027357841338858911)) else (if b < 4 then 7313052753769863907266292 else (if b < 5 then 4681585287216727728748820 else 5015945384447133686413183))) else (if b < 9 then (if b < 7 then 5860927738892559688412524 else (if b < 8 then 4560166751589123734345306 else 3954325172699023084820522)) else (if b < 10 then 4938497678382361636949697 else (if b < 11 then 4952789875396317841050759 else 4850669588450081408497169)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3463334686127865318911395 else (if b < 14 then 4263477583766200763257544 else 3848189062336709683423755)) else (if b < 16 then 5591739634856908060046271 else (if b < 17 then 4632111368370080893555536 else 3578027878398559737564560))) else (if b < 21 then (if b < 19 then 3445645680831338545468158 else (if b < 20 then 4659567766567252498758656 else 4036557156113415513943686)) else (if b < 23 then (if b < 22 then 5420692824335922659960582 else 5317807656532088452315862) else (if b < 24 then 4196440843787559796108323 else 5421499560762193666018760))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5522429133412806629720418 else (if b < 27 then 6459469744603360019353533 else 4699650229573316227188434)) else (if b < 29 then 3696435659141212323946217 else (if b < 30 then 4930698678279349810148870 else 5262168528457471598240957))) else (if b < 34 then (if b < 32 then 3435405078024730305193473 else (if b < 33 then 6638936337783934811791756 else 3951655429661771071210888)) else (if b < 35 then 4704237926088170006043031 else (if b < 36 then 5213185883261174976884496 else 5877568474705048108304873)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3957021009581887103807898 else (if b < 39 then 5158930359862120173546963 else 5185176720667631786846555)) else (if b < 41 then 5998264614549330732061421 else (if b < 42 then 5332672321527595181961291 else 4507267973259662362628528))) else (if b < 46 then (if b < 44 then 5569358616620769573915680 else (if b < 45 then 5561141963850240010914236 else 6006848689209195074994508)) else (if b < 48 then (if b < 47 then 3816099670971324703933852 else 5309336529830999033668747) else (if b < 49 then 6271436973159384707834530 else 5637838086766449118183244))))))

theorem alpha_row_841 : alphaRow 841 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 841 380000000000000000000000000 alphaValues841
  · intro b
    fin_cases b
    · exact alpha_part_841_0
    · exact alpha_part_841_1
    · exact alpha_part_841_2
    · exact alpha_part_841_3
    · exact alpha_part_841_4
    · exact alpha_part_841_5
    · exact alpha_part_841_6
    · exact alpha_part_841_7
    · exact alpha_part_841_8
    · exact alpha_part_841_9
    · exact alpha_part_841_10
    · exact alpha_part_841_11
    · exact alpha_part_841_12
    · exact alpha_part_841_13
    · exact alpha_part_841_14
    · exact alpha_part_841_15
    · exact alpha_part_841_16
    · exact alpha_part_841_17
    · exact alpha_part_841_18
    · exact alpha_part_841_19
    · exact alpha_part_841_20
    · exact alpha_part_841_21
    · exact alpha_part_841_22
    · exact alpha_part_841_23
    · exact alpha_part_841_24
    · exact alpha_part_841_25
    · exact alpha_part_841_26
    · exact alpha_part_841_27
    · exact alpha_part_841_28
    · exact alpha_part_841_29
    · exact alpha_part_841_30
    · exact alpha_part_841_31
    · exact alpha_part_841_32
    · exact alpha_part_841_33
    · exact alpha_part_841_34
    · exact alpha_part_841_35
    · exact alpha_part_841_36
    · exact alpha_part_841_37
    · exact alpha_part_841_38
    · exact alpha_part_841_39
    · exact alpha_part_841_40
    · exact alpha_part_841_41
    · exact alpha_part_841_42
    · exact alpha_part_841_43
    · exact alpha_part_841_44
    · exact alpha_part_841_45
    · exact alpha_part_841_46
    · exact alpha_part_841_47
    · exact alpha_part_841_48
    · exact alpha_part_841_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
