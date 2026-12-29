module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized872 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r497 col / rDen col % 65536) + 1219992191377619715521590 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r507 col / rDen col % 65536) + 1132773772683294061784551 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r517 col / rDen col % 65536) + 1526239874032644404730328 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r527 col / rDen col % 65536) + 1328142764268844202389082 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r537 col / rDen col % 65536) + 1319321375085340442489044 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r547 col / rDen col % 65536) + 1139754449653020958926338 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r557 col / rDen col % 65536) + 1257145915116117056426526 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r567 col / rDen col % 65536) + 1199461881174064954755520 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r577 col / rDen col % 65536) + 1188775699390109316404286 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r587 col / rDen col % 65536) + 1265895993934612397983758 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r597 col / rDen col % 65536) + 1212236853276076209600596 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r607 col / rDen col % 65536) + 1191532954053959888452376 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r617 col / rDen col % 65536) + 1004308850578830877696866 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r627 col / rDen col % 65536) + 1170062733938310875902288 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r637 col / rDen col % 65536) + 1153935533695335857686609 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r647 col / rDen col % 65536) + 1099607640394686512837016 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r657 col / rDen col % 65536) + 1328249160621591738277339 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r667 col / rDen col % 65536) + 1395559264323499549908052 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r677 col / rDen col % 65536) + 1135695359813951844399358 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r687 col / rDen col % 65536) + 1234876566692687649435084 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r697 col / rDen col % 65536) + 1188724512799346757890689 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r707 col / rDen col % 65536) + 1205308080028829499424361 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r717 col / rDen col % 65536) + 1178125414396283521586290 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r727 col / rDen col % 65536) + 1273540512861735000146986 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r737 col / rDen col % 65536) + 1121460483202038918612958 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r747 col / rDen col % 65536) + 1210747708199556001697971 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r757 col / rDen col % 65536) + 1204205068500675323692606 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r767 col / rDen col % 65536) + 1026922582486739896814792 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r777 col / rDen col % 65536) + 1232321122348191282588853 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r787 col / rDen col % 65536) + 1182978839127822321777994 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r797 col / rDen col % 65536) + 1195135816010973645829524 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r807 col / rDen col % 65536) + 1136359093360609223281504 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r817 col / rDen col % 65536) + 1190355033886704605114736 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r827 col / rDen col % 65536) + 1332821736050625374007928 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r837 col / rDen col % 65536) + 1310199988374513518644009 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r847 col / rDen col % 65536) + 1324277192246372640378168 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r857 col / rDen col % 65536) + 1225582351734886001100825 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r867 col / rDen col % 65536) + 1291098629682647915597458 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r877 col / rDen col % 65536) + 1154293915963341883525996 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r887 col / rDen col % 65536) + 1178023812263533744321522 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r897 col / rDen col % 65536) + 1112619112599166446394996 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r907 col / rDen col % 65536) + 1190673394181680953934324 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r917 col / rDen col % 65536) + 1190949644508102578197861 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r927 col / rDen col % 65536) + 1490024245385511419075176 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r937 col / rDen col % 65536) + 1332292985138776939260556 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r947 col / rDen col % 65536) + 1240570337274635040786305 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r957 col / rDen col % 65536) + 1178269277565726375112696 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r967 col / rDen col % 65536) + 1266239784239947604320520 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r977 col / rDen col % 65536) + 1155180259701832292613794 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 180063983091674840826737485 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_872 (col : Nat) : specialized872 col = jrNat 872 col := by
  rfl

def alphaSpecial872 (b : Nat) : Nat :=
  sumNat (fun j => (specialized872 (20*b+j) - if 872 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_872 (b : Nat) : alphaPart 872 b = alphaSpecial872 b := by
  unfold alphaPart alphaSpecial872
  simp only [specialized_correct_872]

theorem alpha_part_872_0 : alphaPart 872 0 = 5337737003310674805785784 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_1 : alphaPart 872 1 = 5285792894845456647738977 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_2 : alphaPart 872 2 = 5326200741559302136657195 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_3 : alphaPart 872 3 = 4377519884336274398760698 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_4 : alphaPart 872 4 = 4328335231755538447231270 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_5 : alphaPart 872 5 = 4823695407925068100194390 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_6 : alphaPart 872 6 = 4224361489512450968667193 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_7 : alphaPart 872 7 = 4349344749277279359383676 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_8 : alphaPart 872 8 = 4951564098226083574147254 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_9 : alphaPart 872 9 = 5666638429903581107956147 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_10 : alphaPart 872 10 = 4126328238361053987562049 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_11 : alphaPart 872 11 = 5051921334741509337199175 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_12 : alphaPart 872 12 = 5456352975811732487175434 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_13 : alphaPart 872 13 = 3030353704500238622085755 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_14 : alphaPart 872 14 = 5069447748400896775082199 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_15 : alphaPart 872 15 = 4929061384126773182868357 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_16 : alphaPart 872 16 = 5139960159141928084452403 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_17 : alphaPart 872 17 = 6044424779953699920596534 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_18 : alphaPart 872 18 = 5938587845134032085687159 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_19 : alphaPart 872 19 = 4709754073456160430108371 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_20 : alphaPart 872 20 = 4583500369026812660012035 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_21 : alphaPart 872 21 = 6002010349940758161554488 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_22 : alphaPart 872 22 = 5997921632237246500797682 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_23 : alphaPart 872 23 = 6198475817545355390752050 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_24 : alphaPart 872 24 = 5302659549595379065506208 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_25 : alphaPart 872 25 = 4690011048890653227295244 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_26 : alphaPart 872 26 = 6893474292738395798974043 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_27 : alphaPart 872 27 = 3872357651607870410269376 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_28 : alphaPart 872 28 = 5536594072787511954744297 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_29 : alphaPart 872 29 = 4745806839869429768807766 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_30 : alphaPart 872 30 = 5339376346039797163655361 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_31 : alphaPart 872 31 = 5050672455851768341406487 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_32 : alphaPart 872 32 = 4693138962774058516914266 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_33 : alphaPart 872 33 = 4397780285829857209758910 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_34 : alphaPart 872 34 = 5759537115256509460093321 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_35 : alphaPart 872 35 = 5590359296480268857247653 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_36 : alphaPart 872 36 = 5149532487826879818554268 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_37 : alphaPart 872 37 = 5871836405379423054803713 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_38 : alphaPart 872 38 = 5044847233519874568903673 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_39 : alphaPart 872 39 = 2887552124882611726515828 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_40 : alphaPart 872 40 = 5194968209644935872145711 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_41 : alphaPart 872 41 = 4901170420054529857833060 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_42 : alphaPart 872 42 = 4357535293377611536535693 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_43 : alphaPart 872 43 = 5244061696584857368423761 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_44 : alphaPart 872 44 = 5759216979771579263289788 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_45 : alphaPart 872 45 = 5328964607234408524192212 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_46 : alphaPart 872 46 = 4887781328753134959951863 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_47 : alphaPart 872 47 = 4977350139628245708147140 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_48 : alphaPart 872 48 = 5353068283765863289505071 := by
  rw [alpha_special_eq_872]
  decide +kernel
theorem alpha_part_872_49 : alphaPart 872 49 = 5957346335490653925040170 := by
  rw [alpha_special_eq_872]
  decide +kernel

def alphaValues872 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5337737003310674805785784 else (if b < 2 then 5285792894845456647738977 else 5326200741559302136657195)) else (if b < 4 then 4377519884336274398760698 else (if b < 5 then 4328335231755538447231270 else 4823695407925068100194390))) else (if b < 9 then (if b < 7 then 4224361489512450968667193 else (if b < 8 then 4349344749277279359383676 else 4951564098226083574147254)) else (if b < 10 then 5666638429903581107956147 else (if b < 11 then 4126328238361053987562049 else 5051921334741509337199175)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5456352975811732487175434 else (if b < 14 then 3030353704500238622085755 else 5069447748400896775082199)) else (if b < 16 then 4929061384126773182868357 else (if b < 17 then 5139960159141928084452403 else 6044424779953699920596534))) else (if b < 21 then (if b < 19 then 5938587845134032085687159 else (if b < 20 then 4709754073456160430108371 else 4583500369026812660012035)) else (if b < 23 then (if b < 22 then 6002010349940758161554488 else 5997921632237246500797682) else (if b < 24 then 6198475817545355390752050 else 5302659549595379065506208))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4690011048890653227295244 else (if b < 27 then 6893474292738395798974043 else 3872357651607870410269376)) else (if b < 29 then 5536594072787511954744297 else (if b < 30 then 4745806839869429768807766 else 5339376346039797163655361))) else (if b < 34 then (if b < 32 then 5050672455851768341406487 else (if b < 33 then 4693138962774058516914266 else 4397780285829857209758910)) else (if b < 35 then 5759537115256509460093321 else (if b < 36 then 5590359296480268857247653 else 5149532487826879818554268)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5871836405379423054803713 else (if b < 39 then 5044847233519874568903673 else 2887552124882611726515828)) else (if b < 41 then 5194968209644935872145711 else (if b < 42 then 4901170420054529857833060 else 4357535293377611536535693))) else (if b < 46 then (if b < 44 then 5244061696584857368423761 else (if b < 45 then 5759216979771579263289788 else 5328964607234408524192212)) else (if b < 48 then (if b < 47 then 4887781328753134959951863 else 4977350139628245708147140) else (if b < 49 then 5353068283765863289505071 else 5957346335490653925040170))))))

theorem alpha_row_872 : alphaRow 872 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 872 380000000000000000000000000 alphaValues872
  · intro b
    fin_cases b
    · exact alpha_part_872_0
    · exact alpha_part_872_1
    · exact alpha_part_872_2
    · exact alpha_part_872_3
    · exact alpha_part_872_4
    · exact alpha_part_872_5
    · exact alpha_part_872_6
    · exact alpha_part_872_7
    · exact alpha_part_872_8
    · exact alpha_part_872_9
    · exact alpha_part_872_10
    · exact alpha_part_872_11
    · exact alpha_part_872_12
    · exact alpha_part_872_13
    · exact alpha_part_872_14
    · exact alpha_part_872_15
    · exact alpha_part_872_16
    · exact alpha_part_872_17
    · exact alpha_part_872_18
    · exact alpha_part_872_19
    · exact alpha_part_872_20
    · exact alpha_part_872_21
    · exact alpha_part_872_22
    · exact alpha_part_872_23
    · exact alpha_part_872_24
    · exact alpha_part_872_25
    · exact alpha_part_872_26
    · exact alpha_part_872_27
    · exact alpha_part_872_28
    · exact alpha_part_872_29
    · exact alpha_part_872_30
    · exact alpha_part_872_31
    · exact alpha_part_872_32
    · exact alpha_part_872_33
    · exact alpha_part_872_34
    · exact alpha_part_872_35
    · exact alpha_part_872_36
    · exact alpha_part_872_37
    · exact alpha_part_872_38
    · exact alpha_part_872_39
    · exact alpha_part_872_40
    · exact alpha_part_872_41
    · exact alpha_part_872_42
    · exact alpha_part_872_43
    · exact alpha_part_872_44
    · exact alpha_part_872_45
    · exact alpha_part_872_46
    · exact alpha_part_872_47
    · exact alpha_part_872_48
    · exact alpha_part_872_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
