module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized945 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r9 col / rDen col % 65536) + 1207659727225186019595696 * (r494 col / rDen col % 65536) + 1207646355664190197373384 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r19 col / rDen col % 65536) + 1190240244506686915532800 * (r504 col / rDen col % 65536) + 1111089169859652120599296 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r29 col / rDen col % 65536) + 1247728653750616417226562 * (r514 col / rDen col % 65536) + 1251246713195366971301693 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r39 col / rDen col % 65536) + 1152084525437506342029310 * (r524 col / rDen col % 65536) + 1144809707334485196320558 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r49 col / rDen col % 65536) + 1308204406531953971721087 * (r534 col / rDen col % 65536) + 1147862007698796217434859 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r59 col / rDen col % 65536) + 1184597673758987330588372 * (r544 col / rDen col % 65536) + 1153788136561936063109777 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r69 col / rDen col % 65536) + 1334355985416543703237236 * (r554 col / rDen col % 65536) + 1293846357551077882545116 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r79 col / rDen col % 65536) + 1232837881928223863232568 * (r564 col / rDen col % 65536) + 1032315402551774175456304 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r89 col / rDen col % 65536) + 1206827044890396555050512 * (r574 col / rDen col % 65536) + 1179606519809121764500096 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r99 col / rDen col % 65536) + 1278609047880117605993344 * (r584 col / rDen col % 65536) + 1226852970853117528744960 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r109 col / rDen col % 65536) + 1154074542022421137002094 * (r594 col / rDen col % 65536) + 1323175942871197721007274 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r119 col / rDen col % 65536) + 1203842815479187287562176 * (r604 col / rDen col % 65536) + 1278882996250143846887506 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r129 col / rDen col % 65536) + 1192266690256225184497566 * (r614 col / rDen col % 65536) + 1199958541200124322129658 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r139 col / rDen col % 65536) + 1281698449052749435825152 * (r624 col / rDen col % 65536) + 1188078969339904108600480 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r149 col / rDen col % 65536) + 1187512792330674501134344 * (r634 col / rDen col % 65536) + 1257523390826609475269701 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r159 col / rDen col % 65536) + 1189214642020046643750410 * (r644 col / rDen col % 65536) + 1211181155831772125018281 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r169 col / rDen col % 65536) + 952775227080958848631216 * (r654 col / rDen col % 65536) + 1290571605259186150857760 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r179 col / rDen col % 65536) + 1136556873075393765059680 * (r664 col / rDen col % 65536) + 1156791038125859771153384 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r189 col / rDen col % 65536) + 1282758815762469723941458 * (r674 col / rDen col % 65536) + 1287589569471007594682478 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r199 col / rDen col % 65536) + 1115565461693013907306491 * (r684 col / rDen col % 65536) + 1448167583091157786224676 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r209 col / rDen col % 65536) + 1216275208099788984696858 * (r694 col / rDen col % 65536) + 1190877606788039755961986 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r219 col / rDen col % 65536) + 1150431548089702474382264 * (r704 col / rDen col % 65536) + 1136026378514698720583923 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r229 col / rDen col % 65536) + 1265462426523055292108290 * (r714 col / rDen col % 65536) + 1172880683354753477998909 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r239 col / rDen col % 65536) + 1283623053585406888125256 * (r724 col / rDen col % 65536) + 1200576449014190490121731 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r249 col / rDen col % 65536) + 1314395699506806193884021 * (r734 col / rDen col % 65536) + 1134988383322164173840112 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r259 col / rDen col % 65536) + 1271934800581349263879549 * (r744 col / rDen col % 65536) + 1321636981456151735918398 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r269 col / rDen col % 65536) + 1403584402222691196731766 * (r754 col / rDen col % 65536) + 1217870597460169951845796 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r279 col / rDen col % 65536) + 1139889020989722137957376 * (r764 col / rDen col % 65536) + 1152842570946143582435840 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r289 col / rDen col % 65536) + 1115220303841355946124411 * (r774 col / rDen col % 65536) + 1270229746212997823080359 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r299 col / rDen col % 65536) + 1182606356336891762055594 * (r784 col / rDen col % 65536) + 1119147582725590644171890 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r309 col / rDen col % 65536) + 1150628346120170891227216 * (r794 col / rDen col % 65536) + 1470562049514422867151664 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r319 col / rDen col % 65536) + 1185083165162525711859472 * (r804 col / rDen col % 65536) + 1159816047906977200242720 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r329 col / rDen col % 65536) + 1199130274156836941030048 * (r814 col / rDen col % 65536) + 1192227537961460211791108 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r339 col / rDen col % 65536) + 1212052103659249673080544 * (r824 col / rDen col % 65536) + 1213629359920194485788832 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r349 col / rDen col % 65536) + 981743923477540476465426 * (r834 col / rDen col % 65536) + 1175833700080842357077541 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r359 col / rDen col % 65536) + 1156529994650410090527796 * (r844 col / rDen col % 65536) + 1247559878800611400491391 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r369 col / rDen col % 65536) + 1255691728474648900597120 * (r854 col / rDen col % 65536) + 1344639757929043032035392 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r379 col / rDen col % 65536) + 1278766049377294696880748 * (r864 col / rDen col % 65536) + 1135994735755690425663984 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r389 col / rDen col % 65536) + 1190644505898630869250290 * (r874 col / rDen col % 65536) + 1216650708550056281057032 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r399 col / rDen col % 65536) + 1212724591568562101768800 * (r884 col / rDen col % 65536) + 1213425761152443271267870 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r409 col / rDen col % 65536) + 1127752934931573208185088 * (r894 col / rDen col % 65536) + 1193124956743368047230936 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r419 col / rDen col % 65536) + 1340730759167638355592376 * (r904 col / rDen col % 65536) + 1286202916010886891190026 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r429 col / rDen col % 65536) + 1146175413009602283133396 * (r914 col / rDen col % 65536) + 1145467107282293336611816 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r439 col / rDen col % 65536) + 1191871390212359626851168 * (r924 col / rDen col % 65536) + 1222101604301231910704608 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r449 col / rDen col % 65536) + 1345998096896336405354881 * (r934 col / rDen col % 65536) + 1112903504622038686296996 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r459 col / rDen col % 65536) + 1117218887495599155970525 * (r944 col / rDen col % 65536) + 1207864017772883999058848 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r469 col / rDen col % 65536) + 1205990000174896550736876 * (r954 col / rDen col % 65536) + 1137726129727787527338776 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r479 col / rDen col % 65536) + 1284311630478724790262364 * (r964 col / rDen col % 65536) + 1231970598621719514048274 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r489 col / rDen col % 65536) + 1218414398613378687510846 * (r974 col / rDen col % 65536) + 1209204642520526344905167 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178586633209673565818981876 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_945 (col : Nat) : specialized945 col = jrNat 945 col := by
  rfl

def alphaSpecial945 (b : Nat) : Nat :=
  sumNat (fun j => (specialized945 (20*b+j) - if 945 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_945 (b : Nat) : alphaPart 945 b = alphaSpecial945 b := by
  unfold alphaPart alphaSpecial945
  simp only [specialized_correct_945]

theorem alpha_part_945_0 : alphaPart 945 0 = 4548679871600411312922735 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_1 : alphaPart 945 1 = 3828161823683789433476813 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_2 : alphaPart 945 2 = 4721085267233101044653681 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_3 : alphaPart 945 3 = 4810049339331527850963585 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_4 : alphaPart 945 4 = 4607884705206276447262962 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_5 : alphaPart 945 5 = 5163700905282520744641003 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_6 : alphaPart 945 6 = 4331591682594398423900903 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_7 : alphaPart 945 7 = 4871246264075548427955768 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_8 : alphaPart 945 8 = 5702912997806300350865356 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_9 : alphaPart 945 9 = 3485305233994362976507828 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_10 : alphaPart 945 10 = 6260618585146902873972302 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_11 : alphaPart 945 11 = 4458244883815224774406369 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_12 : alphaPart 945 12 = 5718175841136889834011507 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_13 : alphaPart 945 13 = 4831554874919763533116104 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_14 : alphaPart 945 14 = 4106158308477310951578157 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_15 : alphaPart 945 15 = 4850757018244238687365432 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_16 : alphaPart 945 16 = 4223176531184897918624108 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_17 : alphaPart 945 17 = 4987535298615658970790698 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_18 : alphaPart 945 18 = 3818493787441619102681302 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_19 : alphaPart 945 19 = 3670183368110945557086048 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_20 : alphaPart 945 20 = 4556682352468243537163278 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_21 : alphaPart 945 21 = 4842724883637945368889651 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_22 : alphaPart 945 22 = 5191267325657396184034054 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_23 : alphaPart 945 23 = 4671380598237948673317758 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_24 : alphaPart 945 24 = 4749526219023440009284747 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_25 : alphaPart 945 25 = 3610307347095747097114065 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_26 : alphaPart 945 26 = 6111179388270853685237278 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_27 : alphaPart 945 27 = 4655280487592953916410649 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_28 : alphaPart 945 28 = 4366122937158620427785683 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_29 : alphaPart 945 29 = 4927922613342352436795214 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_30 : alphaPart 945 30 = 5101595747182507739888308 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_31 : alphaPart 945 31 = 4281186905364357697749656 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_32 : alphaPart 945 32 = 5262102035457795309879818 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_33 : alphaPart 945 33 = 4592628997624468014288447 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_34 : alphaPart 945 34 = 4425511384087047047319926 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_35 : alphaPart 945 35 = 3715863670833586512831069 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_36 : alphaPart 945 36 = 3546136735893659183557631 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_37 : alphaPart 945 37 = 5549272928234727140509554 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_38 : alphaPart 945 38 = 3411265318483118626319848 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_39 : alphaPart 945 39 = 3813616381920776899050332 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_40 : alphaPart 945 40 = 5363844533774461325181040 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_41 : alphaPart 945 41 = 4253144542899464216870868 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_42 : alphaPart 945 42 = 6172111005653665045582045 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_43 : alphaPart 945 43 = 3255643473578036807496700 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_44 : alphaPart 945 44 = 4856462297164208603460017 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_45 : alphaPart 945 45 = 4171851234620414361175383 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_46 : alphaPart 945 46 = 5003020465764773203401370 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_47 : alphaPart 945 47 = 5073861273664404492677780 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_48 : alphaPart 945 48 = 4113548333464614736314888 := by
  rw [alpha_special_eq_945]
  decide +kernel
theorem alpha_part_945_49 : alphaPart 945 49 = 4301527942824805684924494 := by
  rw [alpha_special_eq_945]
  decide +kernel

def alphaValues945 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4548679871600411312922735 else (if b < 2 then 3828161823683789433476813 else 4721085267233101044653681)) else (if b < 4 then 4810049339331527850963585 else (if b < 5 then 4607884705206276447262962 else 5163700905282520744641003))) else (if b < 9 then (if b < 7 then 4331591682594398423900903 else (if b < 8 then 4871246264075548427955768 else 5702912997806300350865356)) else (if b < 10 then 3485305233994362976507828 else (if b < 11 then 6260618585146902873972302 else 4458244883815224774406369)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5718175841136889834011507 else (if b < 14 then 4831554874919763533116104 else 4106158308477310951578157)) else (if b < 16 then 4850757018244238687365432 else (if b < 17 then 4223176531184897918624108 else 4987535298615658970790698))) else (if b < 21 then (if b < 19 then 3818493787441619102681302 else (if b < 20 then 3670183368110945557086048 else 4556682352468243537163278)) else (if b < 23 then (if b < 22 then 4842724883637945368889651 else 5191267325657396184034054) else (if b < 24 then 4671380598237948673317758 else 4749526219023440009284747))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3610307347095747097114065 else (if b < 27 then 6111179388270853685237278 else 4655280487592953916410649)) else (if b < 29 then 4366122937158620427785683 else (if b < 30 then 4927922613342352436795214 else 5101595747182507739888308))) else (if b < 34 then (if b < 32 then 4281186905364357697749656 else (if b < 33 then 5262102035457795309879818 else 4592628997624468014288447)) else (if b < 35 then 4425511384087047047319926 else (if b < 36 then 3715863670833586512831069 else 3546136735893659183557631)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5549272928234727140509554 else (if b < 39 then 3411265318483118626319848 else 3813616381920776899050332)) else (if b < 41 then 5363844533774461325181040 else (if b < 42 then 4253144542899464216870868 else 6172111005653665045582045))) else (if b < 46 then (if b < 44 then 3255643473578036807496700 else (if b < 45 then 4856462297164208603460017 else 4171851234620414361175383)) else (if b < 48 then (if b < 47 then 5003020465764773203401370 else 5073861273664404492677780) else (if b < 49 then 4113548333464614736314888 else 4301527942824805684924494))))))

theorem alpha_row_945 : alphaRow 945 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 945 380000000000000000000000000 alphaValues945
  · intro b
    fin_cases b
    · exact alpha_part_945_0
    · exact alpha_part_945_1
    · exact alpha_part_945_2
    · exact alpha_part_945_3
    · exact alpha_part_945_4
    · exact alpha_part_945_5
    · exact alpha_part_945_6
    · exact alpha_part_945_7
    · exact alpha_part_945_8
    · exact alpha_part_945_9
    · exact alpha_part_945_10
    · exact alpha_part_945_11
    · exact alpha_part_945_12
    · exact alpha_part_945_13
    · exact alpha_part_945_14
    · exact alpha_part_945_15
    · exact alpha_part_945_16
    · exact alpha_part_945_17
    · exact alpha_part_945_18
    · exact alpha_part_945_19
    · exact alpha_part_945_20
    · exact alpha_part_945_21
    · exact alpha_part_945_22
    · exact alpha_part_945_23
    · exact alpha_part_945_24
    · exact alpha_part_945_25
    · exact alpha_part_945_26
    · exact alpha_part_945_27
    · exact alpha_part_945_28
    · exact alpha_part_945_29
    · exact alpha_part_945_30
    · exact alpha_part_945_31
    · exact alpha_part_945_32
    · exact alpha_part_945_33
    · exact alpha_part_945_34
    · exact alpha_part_945_35
    · exact alpha_part_945_36
    · exact alpha_part_945_37
    · exact alpha_part_945_38
    · exact alpha_part_945_39
    · exact alpha_part_945_40
    · exact alpha_part_945_41
    · exact alpha_part_945_42
    · exact alpha_part_945_43
    · exact alpha_part_945_44
    · exact alpha_part_945_45
    · exact alpha_part_945_46
    · exact alpha_part_945_47
    · exact alpha_part_945_48
    · exact alpha_part_945_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
