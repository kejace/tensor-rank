module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized642 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176755183010584739578079959 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_642 (col : Nat) : specialized642 col = jrNat 642 col := by
  rfl

def alphaSpecial642 (b : Nat) : Nat :=
  sumNat (fun j => (specialized642 (20*b+j) - if 642 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_642 (b : Nat) : alphaPart 642 b = alphaSpecial642 b := by
  unfold alphaPart alphaSpecial642
  simp only [specialized_correct_642]

theorem alpha_part_642_0 : alphaPart 642 0 = 6457050260437613228927015 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_1 : alphaPart 642 1 = 7131370419152978284498885 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_2 : alphaPart 642 2 = 5658375743610105872014012 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_3 : alphaPart 642 3 = 6512977752213860300107073 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_4 : alphaPart 642 4 = 8264593874417977030409447 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_5 : alphaPart 642 5 = 6030683029039396236407956 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_6 : alphaPart 642 6 = 6384006260471601427600031 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_7 : alphaPart 642 7 = 5327547050760445150325486 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_8 : alphaPart 642 8 = 5797063587343382951148120 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_9 : alphaPart 642 9 = 9147510958033174264488701 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_10 : alphaPart 642 10 = 4469962886196775260999611 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_11 : alphaPart 642 11 = 4557145190797155199305138 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_12 : alphaPart 642 12 = 6711164382883842092114423 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_13 : alphaPart 642 13 = 6654258966759456639742170 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_14 : alphaPart 642 14 = 6278678515427517075765163 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_15 : alphaPart 642 15 = 5969995146254733853119050 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_16 : alphaPart 642 16 = 4604239792975124077655603 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_17 : alphaPart 642 17 = 7071806290914694691106219 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_18 : alphaPart 642 18 = 5145886634946985296983568 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_19 : alphaPart 642 19 = 7481960137537137171128105 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_20 : alphaPart 642 20 = 5329925280877519047949055 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_21 : alphaPart 642 21 = 8090888686252507396567091 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_22 : alphaPart 642 22 = 8829120563621092901671838 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_23 : alphaPart 642 23 = 4570422682320190901897210 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_24 : alphaPart 642 24 = 5042887409025982143361444 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_25 : alphaPart 642 25 = 6479356949241395233239846 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_26 : alphaPart 642 26 = 5526007321309430672406816 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_27 : alphaPart 642 27 = 5892378288348777009873254 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_28 : alphaPart 642 28 = 6402145677655304200211732 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_29 : alphaPart 642 29 = 6420100798323101161973317 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_30 : alphaPart 642 30 = 7358615346496649466360980 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_31 : alphaPart 642 31 = 6254801355567097770799152 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_32 : alphaPart 642 32 = 5396126511610947408278384 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_33 : alphaPart 642 33 = 5742473309229848702256580 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_34 : alphaPart 642 34 = 5281616191963404811562645 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_35 : alphaPart 642 35 = 8042991751941048085179554 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_36 : alphaPart 642 36 = 5538147046611295462364419 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_37 : alphaPart 642 37 = 5361067086085441889613530 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_38 : alphaPart 642 38 = 6185122487883502937196730 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_39 : alphaPart 642 39 = 5650562084464720679350721 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_40 : alphaPart 642 40 = 5877656113707851279392123 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_41 : alphaPart 642 41 = 4705971122711997686004221 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_42 : alphaPart 642 42 = 6664231268429172750994283 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_43 : alphaPart 642 43 = 8043847076080370172391283 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_44 : alphaPart 642 44 = 8905333218983474846348505 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_45 : alphaPart 642 45 = 6519731236438683960775329 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_46 : alphaPart 642 46 = 6096362326651679750319271 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_47 : alphaPart 642 47 = 6380600606414640326410182 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_48 : alphaPart 642 48 = 5323335993134254230640379 := by
  rw [alpha_special_eq_642]
  decide +kernel
theorem alpha_part_642_49 : alphaPart 642 49 = 6134712669490220821650858 := by
  rw [alpha_special_eq_642]
  decide +kernel

def alphaValues642 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6457050260437613228927015 else (if b < 2 then 7131370419152978284498885 else 5658375743610105872014012)) else (if b < 4 then 6512977752213860300107073 else (if b < 5 then 8264593874417977030409447 else 6030683029039396236407956))) else (if b < 9 then (if b < 7 then 6384006260471601427600031 else (if b < 8 then 5327547050760445150325486 else 5797063587343382951148120)) else (if b < 10 then 9147510958033174264488701 else (if b < 11 then 4469962886196775260999611 else 4557145190797155199305138)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6711164382883842092114423 else (if b < 14 then 6654258966759456639742170 else 6278678515427517075765163)) else (if b < 16 then 5969995146254733853119050 else (if b < 17 then 4604239792975124077655603 else 7071806290914694691106219))) else (if b < 21 then (if b < 19 then 5145886634946985296983568 else (if b < 20 then 7481960137537137171128105 else 5329925280877519047949055)) else (if b < 23 then (if b < 22 then 8090888686252507396567091 else 8829120563621092901671838) else (if b < 24 then 4570422682320190901897210 else 5042887409025982143361444))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6479356949241395233239846 else (if b < 27 then 5526007321309430672406816 else 5892378288348777009873254)) else (if b < 29 then 6402145677655304200211732 else (if b < 30 then 6420100798323101161973317 else 7358615346496649466360980))) else (if b < 34 then (if b < 32 then 6254801355567097770799152 else (if b < 33 then 5396126511610947408278384 else 5742473309229848702256580)) else (if b < 35 then 5281616191963404811562645 else (if b < 36 then 8042991751941048085179554 else 5538147046611295462364419)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5361067086085441889613530 else (if b < 39 then 6185122487883502937196730 else 5650562084464720679350721)) else (if b < 41 then 5877656113707851279392123 else (if b < 42 then 4705971122711997686004221 else 6664231268429172750994283))) else (if b < 46 then (if b < 44 then 8043847076080370172391283 else (if b < 45 then 8905333218983474846348505 else 6519731236438683960775329)) else (if b < 48 then (if b < 47 then 6096362326651679750319271 else 6380600606414640326410182) else (if b < 49 then 5323335993134254230640379 else 6134712669490220821650858))))))

theorem alpha_row_642 : alphaRow 642 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 642 380000000000000000000000000 alphaValues642
  · intro b
    fin_cases b
    · exact alpha_part_642_0
    · exact alpha_part_642_1
    · exact alpha_part_642_2
    · exact alpha_part_642_3
    · exact alpha_part_642_4
    · exact alpha_part_642_5
    · exact alpha_part_642_6
    · exact alpha_part_642_7
    · exact alpha_part_642_8
    · exact alpha_part_642_9
    · exact alpha_part_642_10
    · exact alpha_part_642_11
    · exact alpha_part_642_12
    · exact alpha_part_642_13
    · exact alpha_part_642_14
    · exact alpha_part_642_15
    · exact alpha_part_642_16
    · exact alpha_part_642_17
    · exact alpha_part_642_18
    · exact alpha_part_642_19
    · exact alpha_part_642_20
    · exact alpha_part_642_21
    · exact alpha_part_642_22
    · exact alpha_part_642_23
    · exact alpha_part_642_24
    · exact alpha_part_642_25
    · exact alpha_part_642_26
    · exact alpha_part_642_27
    · exact alpha_part_642_28
    · exact alpha_part_642_29
    · exact alpha_part_642_30
    · exact alpha_part_642_31
    · exact alpha_part_642_32
    · exact alpha_part_642_33
    · exact alpha_part_642_34
    · exact alpha_part_642_35
    · exact alpha_part_642_36
    · exact alpha_part_642_37
    · exact alpha_part_642_38
    · exact alpha_part_642_39
    · exact alpha_part_642_40
    · exact alpha_part_642_41
    · exact alpha_part_642_42
    · exact alpha_part_642_43
    · exact alpha_part_642_44
    · exact alpha_part_642_45
    · exact alpha_part_642_46
    · exact alpha_part_642_47
    · exact alpha_part_642_48
    · exact alpha_part_642_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
