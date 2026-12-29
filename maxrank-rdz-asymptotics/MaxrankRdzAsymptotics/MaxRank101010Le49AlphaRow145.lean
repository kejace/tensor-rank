module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized145 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178928554561146646112284194 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_145 (col : Nat) : specialized145 col = jrNat 145 col := by
  rfl

def alphaSpecial145 (b : Nat) : Nat :=
  sumNat (fun j => (specialized145 (20*b+j) - if 145 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_145 (b : Nat) : alphaPart 145 b = alphaSpecial145 b := by
  unfold alphaPart alphaSpecial145
  simp only [specialized_correct_145]

theorem alpha_part_145_0 : alphaPart 145 0 = 6326468508944957086889361 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_1 : alphaPart 145 1 = 5387119453616495885020763 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_2 : alphaPart 145 2 = 6248440735684450964892221 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_3 : alphaPart 145 3 = 6189687934180999561949546 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_4 : alphaPart 145 4 = 5010521715828636983596750 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_5 : alphaPart 145 5 = 4517366769240590546539133 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_6 : alphaPart 145 6 = 5882164251664199533425206 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_7 : alphaPart 145 7 = 5070033005202206489064776 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_8 : alphaPart 145 8 = 5567552245352669705941815 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_9 : alphaPart 145 9 = 3805414228942964253971598 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_10 : alphaPart 145 10 = 5714541287674135802777561 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_11 : alphaPart 145 11 = 5085571324630371325086040 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_12 : alphaPart 145 12 = 7694765299746964550433724 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_13 : alphaPart 145 13 = 3210521680834445473959734 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_14 : alphaPart 145 14 = 7744394114558154107497482 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_15 : alphaPart 145 15 = 3676248266203083735463193 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_16 : alphaPart 145 16 = 4336920003054833456616688 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_17 : alphaPart 145 17 = 3754249715727060701487455 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_18 : alphaPart 145 18 = 4286015623282512672406390 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_19 : alphaPart 145 19 = 4717254167569051667617076 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_20 : alphaPart 145 20 = 4688723952225499605579679 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_21 : alphaPart 145 21 = 6555969255388682861414437 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_22 : alphaPart 145 22 = 4751079188549935267225566 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_23 : alphaPart 145 23 = 6028093497504499118910481 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_24 : alphaPart 145 24 = 4821441129116552932853911 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_25 : alphaPart 145 25 = 5604925249548278532734668 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_26 : alphaPart 145 26 = 5509061918059185715619215 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_27 : alphaPart 145 27 = 4857202713948025590969836 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_28 : alphaPart 145 28 = 5907890055046325934182020 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_29 : alphaPart 145 29 = 5923947794382618093345529 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_30 : alphaPart 145 30 = 4226475886680943731197668 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_31 : alphaPart 145 31 = 4113587925555247972484978 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_32 : alphaPart 145 32 = 3923661639472900889276518 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_33 : alphaPart 145 33 = 3509471129060955342908294 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_34 : alphaPart 145 34 = 7180874565241320765567663 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_35 : alphaPart 145 35 = 5941665604226066043035392 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_36 : alphaPart 145 36 = 5357424761448078319607504 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_37 : alphaPart 145 37 = 4547119093220227470877379 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_38 : alphaPart 145 38 = 4163294813462210513235332 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_39 : alphaPart 145 39 = 4226051304541710811053703 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_40 : alphaPart 145 40 = 5196415980431915665940008 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_41 : alphaPart 145 41 = 4315466664812265878911549 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_42 : alphaPart 145 42 = 4866215358187449522405551 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_43 : alphaPart 145 43 = 6022512064347584700592061 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_44 : alphaPart 145 44 = 5924624356279955508503956 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_45 : alphaPart 145 45 = 5745211529972888851594042 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_46 : alphaPart 145 46 = 4410824017517822244371817 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_47 : alphaPart 145 47 = 4590684731435449960183774 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_48 : alphaPart 145 48 = 4077359775405609184476356 := by
  rw [alpha_special_eq_145]
  decide +kernel
theorem alpha_part_145_49 : alphaPart 145 49 = 5124890311579345837820495 := by
  rw [alpha_special_eq_145]
  decide +kernel

def alphaValues145 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6326468508944957086889361 else (if b < 2 then 5387119453616495885020763 else 6248440735684450964892221)) else (if b < 4 then 6189687934180999561949546 else (if b < 5 then 5010521715828636983596750 else 4517366769240590546539133))) else (if b < 9 then (if b < 7 then 5882164251664199533425206 else (if b < 8 then 5070033005202206489064776 else 5567552245352669705941815)) else (if b < 10 then 3805414228942964253971598 else (if b < 11 then 5714541287674135802777561 else 5085571324630371325086040)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7694765299746964550433724 else (if b < 14 then 3210521680834445473959734 else 7744394114558154107497482)) else (if b < 16 then 3676248266203083735463193 else (if b < 17 then 4336920003054833456616688 else 3754249715727060701487455))) else (if b < 21 then (if b < 19 then 4286015623282512672406390 else (if b < 20 then 4717254167569051667617076 else 4688723952225499605579679)) else (if b < 23 then (if b < 22 then 6555969255388682861414437 else 4751079188549935267225566) else (if b < 24 then 6028093497504499118910481 else 4821441129116552932853911))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5604925249548278532734668 else (if b < 27 then 5509061918059185715619215 else 4857202713948025590969836)) else (if b < 29 then 5907890055046325934182020 else (if b < 30 then 5923947794382618093345529 else 4226475886680943731197668))) else (if b < 34 then (if b < 32 then 4113587925555247972484978 else (if b < 33 then 3923661639472900889276518 else 3509471129060955342908294)) else (if b < 35 then 7180874565241320765567663 else (if b < 36 then 5941665604226066043035392 else 5357424761448078319607504)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4547119093220227470877379 else (if b < 39 then 4163294813462210513235332 else 4226051304541710811053703)) else (if b < 41 then 5196415980431915665940008 else (if b < 42 then 4315466664812265878911549 else 4866215358187449522405551))) else (if b < 46 then (if b < 44 then 6022512064347584700592061 else (if b < 45 then 5924624356279955508503956 else 5745211529972888851594042)) else (if b < 48 then (if b < 47 then 4410824017517822244371817 else 4590684731435449960183774) else (if b < 49 then 4077359775405609184476356 else 5124890311579345837820495))))))

theorem alpha_row_145 : alphaRow 145 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 145 380000000000000000000000000 alphaValues145
  · intro b
    fin_cases b
    · exact alpha_part_145_0
    · exact alpha_part_145_1
    · exact alpha_part_145_2
    · exact alpha_part_145_3
    · exact alpha_part_145_4
    · exact alpha_part_145_5
    · exact alpha_part_145_6
    · exact alpha_part_145_7
    · exact alpha_part_145_8
    · exact alpha_part_145_9
    · exact alpha_part_145_10
    · exact alpha_part_145_11
    · exact alpha_part_145_12
    · exact alpha_part_145_13
    · exact alpha_part_145_14
    · exact alpha_part_145_15
    · exact alpha_part_145_16
    · exact alpha_part_145_17
    · exact alpha_part_145_18
    · exact alpha_part_145_19
    · exact alpha_part_145_20
    · exact alpha_part_145_21
    · exact alpha_part_145_22
    · exact alpha_part_145_23
    · exact alpha_part_145_24
    · exact alpha_part_145_25
    · exact alpha_part_145_26
    · exact alpha_part_145_27
    · exact alpha_part_145_28
    · exact alpha_part_145_29
    · exact alpha_part_145_30
    · exact alpha_part_145_31
    · exact alpha_part_145_32
    · exact alpha_part_145_33
    · exact alpha_part_145_34
    · exact alpha_part_145_35
    · exact alpha_part_145_36
    · exact alpha_part_145_37
    · exact alpha_part_145_38
    · exact alpha_part_145_39
    · exact alpha_part_145_40
    · exact alpha_part_145_41
    · exact alpha_part_145_42
    · exact alpha_part_145_43
    · exact alpha_part_145_44
    · exact alpha_part_145_45
    · exact alpha_part_145_46
    · exact alpha_part_145_47
    · exact alpha_part_145_48
    · exact alpha_part_145_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
