module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized645 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177756360141329774378982908 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_645 (col : Nat) : specialized645 col = jrNat 645 col := by
  rfl

def alphaSpecial645 (b : Nat) : Nat :=
  sumNat (fun j => (specialized645 (20*b+j) - if 645 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_645 (b : Nat) : alphaPart 645 b = alphaSpecial645 b := by
  unfold alphaPart alphaSpecial645
  simp only [specialized_correct_645]

theorem alpha_part_645_0 : alphaPart 645 0 = 5187040625399581995490293 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_1 : alphaPart 645 1 = 4519325938953640830551761 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_2 : alphaPart 645 2 = 3683082926462190503219934 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_3 : alphaPart 645 3 = 6194080745708628045086974 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_4 : alphaPart 645 4 = 4524392251526638468012188 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_5 : alphaPart 645 5 = 5721030745746945559225781 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_6 : alphaPart 645 6 = 4704294203853559670358573 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_7 : alphaPart 645 7 = 6123170337791417161687112 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_8 : alphaPart 645 8 = 6600092788862219903396517 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_9 : alphaPart 645 9 = 5515789474479603456367678 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_10 : alphaPart 645 10 = 7296185496217363815672854 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_11 : alphaPart 645 11 = 5635213429218294670304813 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_12 : alphaPart 645 12 = 7021184313981217132429622 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_13 : alphaPart 645 13 = 6675460258300854396290191 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_14 : alphaPart 645 14 = 6796128140201909095482490 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_15 : alphaPart 645 15 = 6238472966842937095917582 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_16 : alphaPart 645 16 = 5497599502464500614984138 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_17 : alphaPart 645 17 = 5775939511448834198288899 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_18 : alphaPart 645 18 = 5936417672047115227660918 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_19 : alphaPart 645 19 = 5400517410215013073049349 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_20 : alphaPart 645 20 = 5131195717224980018794959 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_21 : alphaPart 645 21 = 6265778803786548870496544 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_22 : alphaPart 645 22 = 5231277427776459919248291 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_23 : alphaPart 645 23 = 5732951311172207451980718 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_24 : alphaPart 645 24 = 5623198858217833931563666 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_25 : alphaPart 645 25 = 4758149107949599148995316 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_26 : alphaPart 645 26 = 6146901176360668667094941 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_27 : alphaPart 645 27 = 5714780755499215109901902 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_28 : alphaPart 645 28 = 4917640714167642712569714 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_29 : alphaPart 645 29 = 5944690779110951661372259 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_30 : alphaPart 645 30 = 6036326816429088348639866 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_31 : alphaPart 645 31 = 4682671844903655623502681 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_32 : alphaPart 645 32 = 6715882076162392938962430 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_33 : alphaPart 645 33 = 4813476263531196507091090 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_34 : alphaPart 645 34 = 5015424032968849947410899 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_35 : alphaPart 645 35 = 6311209375545701218556236 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_36 : alphaPart 645 36 = 6718993732695078877791462 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_37 : alphaPart 645 37 = 4273251075666305335939786 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_38 : alphaPart 645 38 = 4540873058537237506536379 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_39 : alphaPart 645 39 = 6379094252541157480044509 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_40 : alphaPart 645 40 = 6543368109008006388492665 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_41 : alphaPart 645 41 = 6829511481729434960458748 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_42 : alphaPart 645 42 = 5743899723995307966047999 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_43 : alphaPart 645 43 = 4922022345497907042393034 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_44 : alphaPart 645 44 = 4996147177765525419931224 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_45 : alphaPart 645 45 = 5202536486684514795100872 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_46 : alphaPart 645 46 = 4900017639222131988993058 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_47 : alphaPart 645 47 = 6528173949849633401725560 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_48 : alphaPart 645 48 = 5275937864980946243088850 := by
  rw [alpha_special_eq_645]
  decide +kernel
theorem alpha_part_645_49 : alphaPart 645 49 = 5959504269437011960851998 := by
  rw [alpha_special_eq_645]
  decide +kernel

def alphaValues645 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5187040625399581995490293 else (if b < 2 then 4519325938953640830551761 else 3683082926462190503219934)) else (if b < 4 then 6194080745708628045086974 else (if b < 5 then 4524392251526638468012188 else 5721030745746945559225781))) else (if b < 9 then (if b < 7 then 4704294203853559670358573 else (if b < 8 then 6123170337791417161687112 else 6600092788862219903396517)) else (if b < 10 then 5515789474479603456367678 else (if b < 11 then 7296185496217363815672854 else 5635213429218294670304813)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7021184313981217132429622 else (if b < 14 then 6675460258300854396290191 else 6796128140201909095482490)) else (if b < 16 then 6238472966842937095917582 else (if b < 17 then 5497599502464500614984138 else 5775939511448834198288899))) else (if b < 21 then (if b < 19 then 5936417672047115227660918 else (if b < 20 then 5400517410215013073049349 else 5131195717224980018794959)) else (if b < 23 then (if b < 22 then 6265778803786548870496544 else 5231277427776459919248291) else (if b < 24 then 5732951311172207451980718 else 5623198858217833931563666))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4758149107949599148995316 else (if b < 27 then 6146901176360668667094941 else 5714780755499215109901902)) else (if b < 29 then 4917640714167642712569714 else (if b < 30 then 5944690779110951661372259 else 6036326816429088348639866))) else (if b < 34 then (if b < 32 then 4682671844903655623502681 else (if b < 33 then 6715882076162392938962430 else 4813476263531196507091090)) else (if b < 35 then 5015424032968849947410899 else (if b < 36 then 6311209375545701218556236 else 6718993732695078877791462)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4273251075666305335939786 else (if b < 39 then 4540873058537237506536379 else 6379094252541157480044509)) else (if b < 41 then 6543368109008006388492665 else (if b < 42 then 6829511481729434960458748 else 5743899723995307966047999))) else (if b < 46 then (if b < 44 then 4922022345497907042393034 else (if b < 45 then 4996147177765525419931224 else 5202536486684514795100872)) else (if b < 48 then (if b < 47 then 4900017639222131988993058 else 6528173949849633401725560) else (if b < 49 then 5275937864980946243088850 else 5959504269437011960851998))))))

theorem alpha_row_645 : alphaRow 645 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 645 380000000000000000000000000 alphaValues645
  · intro b
    fin_cases b
    · exact alpha_part_645_0
    · exact alpha_part_645_1
    · exact alpha_part_645_2
    · exact alpha_part_645_3
    · exact alpha_part_645_4
    · exact alpha_part_645_5
    · exact alpha_part_645_6
    · exact alpha_part_645_7
    · exact alpha_part_645_8
    · exact alpha_part_645_9
    · exact alpha_part_645_10
    · exact alpha_part_645_11
    · exact alpha_part_645_12
    · exact alpha_part_645_13
    · exact alpha_part_645_14
    · exact alpha_part_645_15
    · exact alpha_part_645_16
    · exact alpha_part_645_17
    · exact alpha_part_645_18
    · exact alpha_part_645_19
    · exact alpha_part_645_20
    · exact alpha_part_645_21
    · exact alpha_part_645_22
    · exact alpha_part_645_23
    · exact alpha_part_645_24
    · exact alpha_part_645_25
    · exact alpha_part_645_26
    · exact alpha_part_645_27
    · exact alpha_part_645_28
    · exact alpha_part_645_29
    · exact alpha_part_645_30
    · exact alpha_part_645_31
    · exact alpha_part_645_32
    · exact alpha_part_645_33
    · exact alpha_part_645_34
    · exact alpha_part_645_35
    · exact alpha_part_645_36
    · exact alpha_part_645_37
    · exact alpha_part_645_38
    · exact alpha_part_645_39
    · exact alpha_part_645_40
    · exact alpha_part_645_41
    · exact alpha_part_645_42
    · exact alpha_part_645_43
    · exact alpha_part_645_44
    · exact alpha_part_645_45
    · exact alpha_part_645_46
    · exact alpha_part_645_47
    · exact alpha_part_645_48
    · exact alpha_part_645_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
