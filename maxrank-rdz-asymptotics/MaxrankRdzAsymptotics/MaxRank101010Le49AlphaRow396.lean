module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized396 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177843085762181508677048452 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_396 (col : Nat) : specialized396 col = jrNat 396 col := by
  rfl

def alphaSpecial396 (b : Nat) : Nat :=
  sumNat (fun j => (specialized396 (20*b+j) - if 396 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_396 (b : Nat) : alphaPart 396 b = alphaSpecial396 b := by
  unfold alphaPart alphaSpecial396
  simp only [specialized_correct_396]

theorem alpha_part_396_0 : alphaPart 396 0 = 5351643174318396996390868 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_1 : alphaPart 396 1 = 3391877288702912394761151 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_2 : alphaPart 396 2 = 6203489274690077231926425 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_3 : alphaPart 396 3 = 4139914143409118779325137 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_4 : alphaPart 396 4 = 4597940561502366745783046 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_5 : alphaPart 396 5 = 5738975228048022190622643 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_6 : alphaPart 396 6 = 5891352895988723675924897 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_7 : alphaPart 396 7 = 5901426161958871504498884 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_8 : alphaPart 396 8 = 4306076461650563138524343 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_9 : alphaPart 396 9 = 6646549209959394812890740 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_10 : alphaPart 396 10 = 5394898479332445973541354 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_11 : alphaPart 396 11 = 6133043715695079233398476 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_12 : alphaPart 396 12 = 6771612644991345039095445 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_13 : alphaPart 396 13 = 5630408499376593919562995 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_14 : alphaPart 396 14 = 5082148957075250478031326 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_15 : alphaPart 396 15 = 7428317395994034833127996 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_16 : alphaPart 396 16 = 6661180961183713657687280 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_17 : alphaPart 396 17 = 6114374914199463970801032 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_18 : alphaPart 396 18 = 3876168803996779184830706 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_19 : alphaPart 396 19 = 5965113941463673901945641 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_20 : alphaPart 396 20 = 4342629780488987797433352 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_21 : alphaPart 396 21 = 5959523756897326278685438 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_22 : alphaPart 396 22 = 5935325488531428345552193 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_23 : alphaPart 396 23 = 5341394510288807497369249 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_24 : alphaPart 396 24 = 5091783737139323598006429 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_25 : alphaPart 396 25 = 5128226946076390014650815 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_26 : alphaPart 396 26 = 5412243333697123168800509 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_27 : alphaPart 396 27 = 6083218047640523211626772 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_28 : alphaPart 396 28 = 7511389575006191147880194 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_29 : alphaPart 396 29 = 5531698845533836353246809 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_30 : alphaPart 396 30 = 5789231932190682109002129 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_31 : alphaPart 396 31 = 4759089024538634705844459 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_32 : alphaPart 396 32 = 6373028902396237503583816 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_33 : alphaPart 396 33 = 4397247312818308168361326 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_34 : alphaPart 396 34 = 5386085638693851646927049 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_35 : alphaPart 396 35 = 4893810942850682629053481 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_36 : alphaPart 396 36 = 4745466151504881573222327 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_37 : alphaPart 396 37 = 5496643138733907013250657 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_38 : alphaPart 396 38 = 7116331985141576515371070 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_39 : alphaPart 396 39 = 6626989136530839291240411 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_40 : alphaPart 396 40 = 4947304150374749545180730 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_41 : alphaPart 396 41 = 5643627207244804553649689 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_42 : alphaPart 396 42 = 3942389704827583627654111 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_43 : alphaPart 396 43 = 4939048825502446282295889 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_44 : alphaPart 396 44 = 5405859123273316053312859 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_45 : alphaPart 396 45 = 4971899285833358207093850 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_46 : alphaPart 396 46 = 5620598395967647245654519 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_47 : alphaPart 396 47 = 5535413201436147849923177 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_48 : alphaPart 396 48 = 4230193148780059730111690 := by
  rw [alpha_special_eq_396]
  decide +kernel
theorem alpha_part_396_49 : alphaPart 396 49 = 5891490984762704226691540 := by
  rw [alpha_special_eq_396]
  decide +kernel

def alphaValues396 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5351643174318396996390868 else (if b < 2 then 3391877288702912394761151 else 6203489274690077231926425)) else (if b < 4 then 4139914143409118779325137 else (if b < 5 then 4597940561502366745783046 else 5738975228048022190622643))) else (if b < 9 then (if b < 7 then 5891352895988723675924897 else (if b < 8 then 5901426161958871504498884 else 4306076461650563138524343)) else (if b < 10 then 6646549209959394812890740 else (if b < 11 then 5394898479332445973541354 else 6133043715695079233398476)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6771612644991345039095445 else (if b < 14 then 5630408499376593919562995 else 5082148957075250478031326)) else (if b < 16 then 7428317395994034833127996 else (if b < 17 then 6661180961183713657687280 else 6114374914199463970801032))) else (if b < 21 then (if b < 19 then 3876168803996779184830706 else (if b < 20 then 5965113941463673901945641 else 4342629780488987797433352)) else (if b < 23 then (if b < 22 then 5959523756897326278685438 else 5935325488531428345552193) else (if b < 24 then 5341394510288807497369249 else 5091783737139323598006429))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5128226946076390014650815 else (if b < 27 then 5412243333697123168800509 else 6083218047640523211626772)) else (if b < 29 then 7511389575006191147880194 else (if b < 30 then 5531698845533836353246809 else 5789231932190682109002129))) else (if b < 34 then (if b < 32 then 4759089024538634705844459 else (if b < 33 then 6373028902396237503583816 else 4397247312818308168361326)) else (if b < 35 then 5386085638693851646927049 else (if b < 36 then 4893810942850682629053481 else 4745466151504881573222327)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5496643138733907013250657 else (if b < 39 then 7116331985141576515371070 else 6626989136530839291240411)) else (if b < 41 then 4947304150374749545180730 else (if b < 42 then 5643627207244804553649689 else 3942389704827583627654111))) else (if b < 46 then (if b < 44 then 4939048825502446282295889 else (if b < 45 then 5405859123273316053312859 else 4971899285833358207093850)) else (if b < 48 then (if b < 47 then 5620598395967647245654519 else 5535413201436147849923177) else (if b < 49 then 4230193148780059730111690 else 5891490984762704226691540))))))

theorem alpha_row_396 : alphaRow 396 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 396 380000000000000000000000000 alphaValues396
  · intro b
    fin_cases b
    · exact alpha_part_396_0
    · exact alpha_part_396_1
    · exact alpha_part_396_2
    · exact alpha_part_396_3
    · exact alpha_part_396_4
    · exact alpha_part_396_5
    · exact alpha_part_396_6
    · exact alpha_part_396_7
    · exact alpha_part_396_8
    · exact alpha_part_396_9
    · exact alpha_part_396_10
    · exact alpha_part_396_11
    · exact alpha_part_396_12
    · exact alpha_part_396_13
    · exact alpha_part_396_14
    · exact alpha_part_396_15
    · exact alpha_part_396_16
    · exact alpha_part_396_17
    · exact alpha_part_396_18
    · exact alpha_part_396_19
    · exact alpha_part_396_20
    · exact alpha_part_396_21
    · exact alpha_part_396_22
    · exact alpha_part_396_23
    · exact alpha_part_396_24
    · exact alpha_part_396_25
    · exact alpha_part_396_26
    · exact alpha_part_396_27
    · exact alpha_part_396_28
    · exact alpha_part_396_29
    · exact alpha_part_396_30
    · exact alpha_part_396_31
    · exact alpha_part_396_32
    · exact alpha_part_396_33
    · exact alpha_part_396_34
    · exact alpha_part_396_35
    · exact alpha_part_396_36
    · exact alpha_part_396_37
    · exact alpha_part_396_38
    · exact alpha_part_396_39
    · exact alpha_part_396_40
    · exact alpha_part_396_41
    · exact alpha_part_396_42
    · exact alpha_part_396_43
    · exact alpha_part_396_44
    · exact alpha_part_396_45
    · exact alpha_part_396_46
    · exact alpha_part_396_47
    · exact alpha_part_396_48
    · exact alpha_part_396_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
