module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized622 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r492 col / rDen col % 65536) + 1181893122548268339229990 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r502 col / rDen col % 65536) + 969371449721322464787936 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r512 col / rDen col % 65536) + 1105718251622218858513156 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r522 col / rDen col % 65536) + 1248012529156595423085306 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r532 col / rDen col % 65536) + 1301804801462451426884176 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r542 col / rDen col % 65536) + 1062841790167637039254374 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r552 col / rDen col % 65536) + 1247690081082851737408125 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r562 col / rDen col % 65536) + 1212964746895033583606086 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r572 col / rDen col % 65536) + 1238060450765379783641056 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r582 col / rDen col % 65536) + 1200914079221858665263565 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r592 col / rDen col % 65536) + 1256181059810676320391676 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r602 col / rDen col % 65536) + 1154124574129925473779520 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r612 col / rDen col % 65536) + 1346525596975330694866466 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r622 col / rDen col % 65536) + 1181785355182035193736376 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r632 col / rDen col % 65536) + 1107933999953570308152392 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r642 col / rDen col % 65536) + 1253479721859734845304791 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r652 col / rDen col % 65536) + 1166721784487996320854994 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r662 col / rDen col % 65536) + 1108369051189941930119028 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r672 col / rDen col % 65536) + 1070835228802134870363601 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r682 col / rDen col % 65536) + 1197116304177433916353408 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r692 col / rDen col % 65536) + 1223622473443285699263855 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r702 col / rDen col % 65536) + 1162891565137167645108136 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r712 col / rDen col % 65536) + 1205791338135204082018628 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r722 col / rDen col % 65536) + 1313423445404570396483378 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r732 col / rDen col % 65536) + 1244174717248757921942242 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r742 col / rDen col % 65536) + 1124734636452302748509086 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r752 col / rDen col % 65536) + 1208724440129618715051460 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r762 col / rDen col % 65536) + 1187234012519898875499226 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r772 col / rDen col % 65536) + 1269328157349823126011334 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r782 col / rDen col % 65536) + 1219100353905243388391591 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r792 col / rDen col % 65536) + 1197026865671288743594716 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r802 col / rDen col % 65536) + 1092994999026709093333477 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r812 col / rDen col % 65536) + 1224997178270468210492220 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r822 col / rDen col % 65536) + 1128473917504549162828656 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r832 col / rDen col % 65536) + 1208332255817259261455107 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r842 col / rDen col % 65536) + 1183835772203563972186240 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r852 col / rDen col % 65536) + 1407376375255125051820624 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r862 col / rDen col % 65536) + 1308057114768550572185536 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r872 col / rDen col % 65536) + 1211416625524301321192689 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r882 col / rDen col % 65536) + 1190544715162853891225332 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r892 col / rDen col % 65536) + 1204204560933227135741995 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r902 col / rDen col % 65536) + 1188462506856089602768858 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r912 col / rDen col % 65536) + 1123189030032995174971648 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r922 col / rDen col % 65536) + 1064987082181857681869676 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r932 col / rDen col % 65536) + 1259510579869752103882048 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r942 col / rDen col % 65536) + 1208030484808567852431616 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r952 col / rDen col % 65536) + 1206518696998313520822516 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r962 col / rDen col % 65536) + 1199942615404887465240365 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r972 col / rDen col % 65536) + 1194669450770047071033336 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177506602406264528373499636 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_622 (col : Nat) : specialized622 col = jrNat 622 col := by
  rfl

def alphaSpecial622 (b : Nat) : Nat :=
  sumNat (fun j => (specialized622 (20*b+j) - if 622 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_622 (b : Nat) : alphaPart 622 b = alphaSpecial622 b := by
  unfold alphaPart alphaSpecial622
  simp only [specialized_correct_622]

theorem alpha_part_622_0 : alphaPart 622 0 = 5518937003649670202443738 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_1 : alphaPart 622 1 = 4685812348728006763430258 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_2 : alphaPart 622 2 = 3420537889323665721931612 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_3 : alphaPart 622 3 = 5574336929157119811686310 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_4 : alphaPart 622 4 = 4237685091485592005178045 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_5 : alphaPart 622 5 = 5314170355577429997341392 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_6 : alphaPart 622 6 = 5669471725739923279909044 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_7 : alphaPart 622 7 = 5457127942268188227735726 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_8 : alphaPart 622 8 = 5684188241217235596721887 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_9 : alphaPart 622 9 = 4760053154078439738310640 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_10 : alphaPart 622 10 = 3597419078301857826378652 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_11 : alphaPart 622 11 = 6449631595514069314016032 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_12 : alphaPart 622 12 = 6653476639012964794705239 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_13 : alphaPart 622 13 = 6341087924654020291092998 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_14 : alphaPart 622 14 = 5029839535888018409711212 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_15 : alphaPart 622 15 = 3700671996334839594794389 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_16 : alphaPart 622 16 = 5760836751934962667460038 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_17 : alphaPart 622 17 = 4696977787688026756805719 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_18 : alphaPart 622 18 = 6365952555849733270186921 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_19 : alphaPart 622 19 = 6220172823017652132433789 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_20 : alphaPart 622 20 = 5400693093203176504625708 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_21 : alphaPart 622 21 = 6080955128716336229481595 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_22 : alphaPart 622 22 = 5432162717286813882994707 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_23 : alphaPart 622 23 = 4754177938547576593081988 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_24 : alphaPart 622 24 = 6091990587183578563258692 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_25 : alphaPart 622 25 = 4180405973082174483294804 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_26 : alphaPart 622 26 = 4623354767209641582769450 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_27 : alphaPart 622 27 = 5089072216378963536830909 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_28 : alphaPart 622 28 = 4551642654066495662450947 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_29 : alphaPart 622 29 = 5714118276029283313016054 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_30 : alphaPart 622 30 = 6234210246563093970270324 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_31 : alphaPart 622 31 = 4848382613606997810815014 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_32 : alphaPart 622 32 = 4778696818363405619649408 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_33 : alphaPart 622 33 = 7257760124257586094812071 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_34 : alphaPart 622 34 = 4056822377757624488271591 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_35 : alphaPart 622 35 = 4973862752502255807112016 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_36 : alphaPart 622 36 = 5562777464236515616529407 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_37 : alphaPart 622 37 = 5547583043020620660541041 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_38 : alphaPart 622 38 = 3473296056168299580579442 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_39 : alphaPart 622 39 = 4773551752547400119553836 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_40 : alphaPart 622 40 = 5774141126483228990555390 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_41 : alphaPart 622 41 = 5236801971694713292936266 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_42 : alphaPart 622 42 = 5502468695668795420375757 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_43 : alphaPart 622 43 = 4312408985541744304213067 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_44 : alphaPart 622 44 = 5743659950688188907889924 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_45 : alphaPart 622 45 = 6610324400464582239020182 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_46 : alphaPart 622 46 = 5927841255719065878106203 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_47 : alphaPart 622 47 = 7116621788603146978774020 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_48 : alphaPart 622 48 = 6370558204908376025530103 := by
  rw [alpha_special_eq_622]
  decide +kernel
theorem alpha_part_622_49 : alphaPart 622 49 = 5041650257705052594418066 := by
  rw [alpha_special_eq_622]
  decide +kernel

def alphaValues622 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5518937003649670202443738 else (if b < 2 then 4685812348728006763430258 else 3420537889323665721931612)) else (if b < 4 then 5574336929157119811686310 else (if b < 5 then 4237685091485592005178045 else 5314170355577429997341392))) else (if b < 9 then (if b < 7 then 5669471725739923279909044 else (if b < 8 then 5457127942268188227735726 else 5684188241217235596721887)) else (if b < 10 then 4760053154078439738310640 else (if b < 11 then 3597419078301857826378652 else 6449631595514069314016032)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6653476639012964794705239 else (if b < 14 then 6341087924654020291092998 else 5029839535888018409711212)) else (if b < 16 then 3700671996334839594794389 else (if b < 17 then 5760836751934962667460038 else 4696977787688026756805719))) else (if b < 21 then (if b < 19 then 6365952555849733270186921 else (if b < 20 then 6220172823017652132433789 else 5400693093203176504625708)) else (if b < 23 then (if b < 22 then 6080955128716336229481595 else 5432162717286813882994707) else (if b < 24 then 4754177938547576593081988 else 6091990587183578563258692))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4180405973082174483294804 else (if b < 27 then 4623354767209641582769450 else 5089072216378963536830909)) else (if b < 29 then 4551642654066495662450947 else (if b < 30 then 5714118276029283313016054 else 6234210246563093970270324))) else (if b < 34 then (if b < 32 then 4848382613606997810815014 else (if b < 33 then 4778696818363405619649408 else 7257760124257586094812071)) else (if b < 35 then 4056822377757624488271591 else (if b < 36 then 4973862752502255807112016 else 5562777464236515616529407)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5547583043020620660541041 else (if b < 39 then 3473296056168299580579442 else 4773551752547400119553836)) else (if b < 41 then 5774141126483228990555390 else (if b < 42 then 5236801971694713292936266 else 5502468695668795420375757))) else (if b < 46 then (if b < 44 then 4312408985541744304213067 else (if b < 45 then 5743659950688188907889924 else 6610324400464582239020182)) else (if b < 48 then (if b < 47 then 5927841255719065878106203 else 7116621788603146978774020) else (if b < 49 then 6370558204908376025530103 else 5041650257705052594418066))))))

theorem alpha_row_622 : alphaRow 622 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 622 380000000000000000000000000 alphaValues622
  · intro b
    fin_cases b
    · exact alpha_part_622_0
    · exact alpha_part_622_1
    · exact alpha_part_622_2
    · exact alpha_part_622_3
    · exact alpha_part_622_4
    · exact alpha_part_622_5
    · exact alpha_part_622_6
    · exact alpha_part_622_7
    · exact alpha_part_622_8
    · exact alpha_part_622_9
    · exact alpha_part_622_10
    · exact alpha_part_622_11
    · exact alpha_part_622_12
    · exact alpha_part_622_13
    · exact alpha_part_622_14
    · exact alpha_part_622_15
    · exact alpha_part_622_16
    · exact alpha_part_622_17
    · exact alpha_part_622_18
    · exact alpha_part_622_19
    · exact alpha_part_622_20
    · exact alpha_part_622_21
    · exact alpha_part_622_22
    · exact alpha_part_622_23
    · exact alpha_part_622_24
    · exact alpha_part_622_25
    · exact alpha_part_622_26
    · exact alpha_part_622_27
    · exact alpha_part_622_28
    · exact alpha_part_622_29
    · exact alpha_part_622_30
    · exact alpha_part_622_31
    · exact alpha_part_622_32
    · exact alpha_part_622_33
    · exact alpha_part_622_34
    · exact alpha_part_622_35
    · exact alpha_part_622_36
    · exact alpha_part_622_37
    · exact alpha_part_622_38
    · exact alpha_part_622_39
    · exact alpha_part_622_40
    · exact alpha_part_622_41
    · exact alpha_part_622_42
    · exact alpha_part_622_43
    · exact alpha_part_622_44
    · exact alpha_part_622_45
    · exact alpha_part_622_46
    · exact alpha_part_622_47
    · exact alpha_part_622_48
    · exact alpha_part_622_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
