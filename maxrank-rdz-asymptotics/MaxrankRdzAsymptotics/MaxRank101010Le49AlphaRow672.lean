module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized672 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r497 col / rDen col % 65536) + 1131196921582271590012054 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r507 col / rDen col % 65536) + 1288566087941143123600392 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r517 col / rDen col % 65536) + 1315796249141615524176355 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r527 col / rDen col % 65536) + 972956096395654145079930 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r537 col / rDen col % 65536) + 1505200361603064725563216 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r547 col / rDen col % 65536) + 1275446482865553633078254 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r557 col / rDen col % 65536) + 1223432036592778199495330 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r567 col / rDen col % 65536) + 1210289138866278209000128 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r577 col / rDen col % 65536) + 1271495992684670791117916 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r587 col / rDen col % 65536) + 1237361758673044755891654 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r597 col / rDen col % 65536) + 1194099955339026052252926 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r607 col / rDen col % 65536) + 1337326170728272691515376 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r617 col / rDen col % 65536) + 1434276117476182585229466 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r627 col / rDen col % 65536) + 1130942441031038594990963 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r637 col / rDen col % 65536) + 1125498973094124286366323 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r647 col / rDen col % 65536) + 1169024530284906107389716 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r657 col / rDen col % 65536) + 1128827215292925737213374 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r667 col / rDen col % 65536) + 945408514056290989128112 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r677 col / rDen col % 65536) + 1284431411565746096113501 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r687 col / rDen col % 65536) + 1216283209775526004767392 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r697 col / rDen col % 65536) + 1249114411263564185120155 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r707 col / rDen col % 65536) + 1201462634265607393812572 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r717 col / rDen col % 65536) + 1207240207119596439221164 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r727 col / rDen col % 65536) + 1268448088628502999818861 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r737 col / rDen col % 65536) + 1239664509749907931222894 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r747 col / rDen col % 65536) + 1205078698342794099609346 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r757 col / rDen col % 65536) + 1206361073539159671615673 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r767 col / rDen col % 65536) + 1216825389637276176942276 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r777 col / rDen col % 65536) + 1199573387625006445759555 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r787 col / rDen col % 65536) + 1089195929378707280394949 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r797 col / rDen col % 65536) + 1222896113513615680706736 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r807 col / rDen col % 65536) + 1287774262476190053119968 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r817 col / rDen col % 65536) + 1213816832587302428141844 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r827 col / rDen col % 65536) + 851353954610656543675696 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r837 col / rDen col % 65536) + 1099034647163724372579265 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r847 col / rDen col % 65536) + 1222503279606594594661120 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r857 col / rDen col % 65536) + 1106260335340980566147065 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r867 col / rDen col % 65536) + 1113465887085307345426696 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r877 col / rDen col % 65536) + 1236729500284227014489386 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r887 col / rDen col % 65536) + 1227092559783560490934660 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r897 col / rDen col % 65536) + 1202683456927401351249379 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r907 col / rDen col % 65536) + 1217153748921026958537268 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r917 col / rDen col % 65536) + 1173980094891962359074940 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r927 col / rDen col % 65536) + 1342696050153055750284076 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r937 col / rDen col % 65536) + 1473097651055026886159056 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r947 col / rDen col % 65536) + 1221058612630504923373011 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r957 col / rDen col % 65536) + 1186519048585872411976276 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r967 col / rDen col % 65536) + 1275004056313879481279208 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r977 col / rDen col % 65536) + 1241015019685444981805790 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 179978586411387480713898497 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_672 (col : Nat) : specialized672 col = jrNat 672 col := by
  rfl

def alphaSpecial672 (b : Nat) : Nat :=
  sumNat (fun j => (specialized672 (20*b+j) - if 672 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_672 (b : Nat) : alphaPart 672 b = alphaSpecial672 b := by
  unfold alphaPart alphaSpecial672
  simp only [specialized_correct_672]

theorem alpha_part_672_0 : alphaPart 672 0 = 6635017254292959190573052 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_1 : alphaPart 672 1 = 7785939397239167442078899 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_2 : alphaPart 672 2 = 4605627309460133939025006 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_3 : alphaPart 672 3 = 4299623977048856093695869 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_4 : alphaPart 672 4 = 5095724000304996619924585 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_5 : alphaPart 672 5 = 4833181558355902978843174 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_6 : alphaPart 672 6 = 5967862044647239628023253 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_7 : alphaPart 672 7 = 4015957278722557015173170 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_8 : alphaPart 672 8 = 5551913002462911289738171 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_9 : alphaPart 672 9 = 6521917253450598242499456 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_10 : alphaPart 672 10 = 5133953791733471688165130 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_11 : alphaPart 672 11 = 6606038520220871123878545 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_12 : alphaPart 672 12 = 4523667330646373342867445 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_13 : alphaPart 672 13 = 5564320753170774246935344 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_14 : alphaPart 672 14 = 5110157053875604820523931 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_15 : alphaPart 672 15 = 4570401985434582147400207 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_16 : alphaPart 672 16 = 4848966898408349294096236 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_17 : alphaPart 672 17 = 4887254583960748889395262 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_18 : alphaPart 672 18 = 6198168510535931849520202 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_19 : alphaPart 672 19 = 8603001024192180252106155 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_20 : alphaPart 672 20 = 7169408007665211925129519 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_21 : alphaPart 672 21 = 5268317474246361110082389 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_22 : alphaPart 672 22 = 6100084481654017933490516 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_23 : alphaPart 672 23 = 7412676141481629048637940 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_24 : alphaPart 672 24 = 5913203794178436306001054 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_25 : alphaPart 672 25 = 6378165752381224049367501 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_26 : alphaPart 672 26 = 4995230556521205289652351 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_27 : alphaPart 672 27 = 5909570964118459919602964 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_28 : alphaPart 672 28 = 5358487522903222577086838 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_29 : alphaPart 672 29 = 6274950630545003790822863 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_30 : alphaPart 672 30 = 7277478486770125914702022 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_31 : alphaPart 672 31 = 4904651657466934996394193 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_32 : alphaPart 672 32 = 5293304266275223817447381 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_33 : alphaPart 672 33 = 7604303991255824906797919 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_34 : alphaPart 672 34 = 5452654832390924384603096 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_35 : alphaPart 672 35 = 6270790462479197917969289 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_36 : alphaPart 672 36 = 4760019180742665152507409 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_37 : alphaPart 672 37 = 7595399038542989077209322 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_38 : alphaPart 672 38 = 5971391688237357217545402 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_39 : alphaPart 672 39 = 4970711715170758788598014 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_40 : alphaPart 672 40 = 5146650665561146258101396 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_41 : alphaPart 672 41 = 6745597916848691736502307 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_42 : alphaPart 672 42 = 5498609275530102105260865 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_43 : alphaPart 672 43 = 7404328256461650604527672 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_44 : alphaPart 672 44 = 6308903617564437342874445 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_45 : alphaPart 672 45 = 5265759766612206260852143 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_46 : alphaPart 672 46 = 5120768785182851004146028 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_47 : alphaPart 672 47 = 5300860878875246305661477 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_48 : alphaPart 672 48 = 5316132580012812195349622 := by
  rw [alpha_special_eq_672]
  decide +kernel
theorem alpha_part_672_49 : alphaPart 672 49 = 5668315291233754882934485 := by
  rw [alpha_special_eq_672]
  decide +kernel

def alphaValues672 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6635017254292959190573052 else (if b < 2 then 7785939397239167442078899 else 4605627309460133939025006)) else (if b < 4 then 4299623977048856093695869 else (if b < 5 then 5095724000304996619924585 else 4833181558355902978843174))) else (if b < 9 then (if b < 7 then 5967862044647239628023253 else (if b < 8 then 4015957278722557015173170 else 5551913002462911289738171)) else (if b < 10 then 6521917253450598242499456 else (if b < 11 then 5133953791733471688165130 else 6606038520220871123878545)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4523667330646373342867445 else (if b < 14 then 5564320753170774246935344 else 5110157053875604820523931)) else (if b < 16 then 4570401985434582147400207 else (if b < 17 then 4848966898408349294096236 else 4887254583960748889395262))) else (if b < 21 then (if b < 19 then 6198168510535931849520202 else (if b < 20 then 8603001024192180252106155 else 7169408007665211925129519)) else (if b < 23 then (if b < 22 then 5268317474246361110082389 else 6100084481654017933490516) else (if b < 24 then 7412676141481629048637940 else 5913203794178436306001054))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6378165752381224049367501 else (if b < 27 then 4995230556521205289652351 else 5909570964118459919602964)) else (if b < 29 then 5358487522903222577086838 else (if b < 30 then 6274950630545003790822863 else 7277478486770125914702022))) else (if b < 34 then (if b < 32 then 4904651657466934996394193 else (if b < 33 then 5293304266275223817447381 else 7604303991255824906797919)) else (if b < 35 then 5452654832390924384603096 else (if b < 36 then 6270790462479197917969289 else 4760019180742665152507409)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7595399038542989077209322 else (if b < 39 then 5971391688237357217545402 else 4970711715170758788598014)) else (if b < 41 then 5146650665561146258101396 else (if b < 42 then 6745597916848691736502307 else 5498609275530102105260865))) else (if b < 46 then (if b < 44 then 7404328256461650604527672 else (if b < 45 then 6308903617564437342874445 else 5265759766612206260852143)) else (if b < 48 then (if b < 47 then 5120768785182851004146028 else 5300860878875246305661477) else (if b < 49 then 5316132580012812195349622 else 5668315291233754882934485))))))

theorem alpha_row_672 : alphaRow 672 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 672 380000000000000000000000000 alphaValues672
  · intro b
    fin_cases b
    · exact alpha_part_672_0
    · exact alpha_part_672_1
    · exact alpha_part_672_2
    · exact alpha_part_672_3
    · exact alpha_part_672_4
    · exact alpha_part_672_5
    · exact alpha_part_672_6
    · exact alpha_part_672_7
    · exact alpha_part_672_8
    · exact alpha_part_672_9
    · exact alpha_part_672_10
    · exact alpha_part_672_11
    · exact alpha_part_672_12
    · exact alpha_part_672_13
    · exact alpha_part_672_14
    · exact alpha_part_672_15
    · exact alpha_part_672_16
    · exact alpha_part_672_17
    · exact alpha_part_672_18
    · exact alpha_part_672_19
    · exact alpha_part_672_20
    · exact alpha_part_672_21
    · exact alpha_part_672_22
    · exact alpha_part_672_23
    · exact alpha_part_672_24
    · exact alpha_part_672_25
    · exact alpha_part_672_26
    · exact alpha_part_672_27
    · exact alpha_part_672_28
    · exact alpha_part_672_29
    · exact alpha_part_672_30
    · exact alpha_part_672_31
    · exact alpha_part_672_32
    · exact alpha_part_672_33
    · exact alpha_part_672_34
    · exact alpha_part_672_35
    · exact alpha_part_672_36
    · exact alpha_part_672_37
    · exact alpha_part_672_38
    · exact alpha_part_672_39
    · exact alpha_part_672_40
    · exact alpha_part_672_41
    · exact alpha_part_672_42
    · exact alpha_part_672_43
    · exact alpha_part_672_44
    · exact alpha_part_672_45
    · exact alpha_part_672_46
    · exact alpha_part_672_47
    · exact alpha_part_672_48
    · exact alpha_part_672_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
