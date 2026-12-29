module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized326 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r492 col / rDen col % 65536) + 1221157195392814999490824 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r502 col / rDen col % 65536) + 1155205522885076477060936 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r512 col / rDen col % 65536) + 1127635311832335358200616 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r522 col / rDen col % 65536) + 1220622456018235263192331 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r532 col / rDen col % 65536) + 1204453707934641350272276 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r542 col / rDen col % 65536) + 1350790942311945805380501 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r552 col / rDen col % 65536) + 1105460148240311991862912 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r562 col / rDen col % 65536) + 1169543869115811823661431 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r572 col / rDen col % 65536) + 1188729972228788767986256 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r582 col / rDen col % 65536) + 1256551636466914245248422 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r592 col / rDen col % 65536) + 1343400209922597595873096 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r602 col / rDen col % 65536) + 1154858128600863096159472 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r612 col / rDen col % 65536) + 1269115555658277234246291 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r622 col / rDen col % 65536) + 1225687511663478217880376 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r632 col / rDen col % 65536) + 1284053027248996702892344 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r642 col / rDen col % 65536) + 1359099126444165284989759 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r652 col / rDen col % 65536) + 1281219156305378686144516 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r662 col / rDen col % 65536) + 1165564405404727900633821 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r672 col / rDen col % 65536) + 1288783773178283718779349 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r682 col / rDen col % 65536) + 1205117824520323793727304 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r692 col / rDen col % 65536) + 1273333892952021552200473 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r702 col / rDen col % 65536) + 1148613808578145519345366 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r712 col / rDen col % 65536) + 1216738412028575410387634 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r722 col / rDen col % 65536) + 1193159874395078114118302 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r732 col / rDen col % 65536) + 1115736198651996064837909 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r742 col / rDen col % 65536) + 1297315969305731723452504 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r752 col / rDen col % 65536) + 1215766599868455073144444 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r762 col / rDen col % 65536) + 1151368745663176021188877 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r772 col / rDen col % 65536) + 1386826850957258250476374 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r782 col / rDen col % 65536) + 1228958746282590663064196 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r792 col / rDen col % 65536) + 1195292967161046592098127 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r802 col / rDen col % 65536) + 1296856075519844338507964 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r812 col / rDen col % 65536) + 1196131965144631731834766 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r822 col / rDen col % 65536) + 1184567416737241283881752 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r832 col / rDen col % 65536) + 1209626353504535491399499 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r842 col / rDen col % 65536) + 1241098829097155134378438 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r852 col / rDen col % 65536) + 1241020226504602958516384 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r862 col / rDen col % 65536) + 1135786070151820723585936 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r872 col / rDen col % 65536) + 1204636295992372198171633 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r882 col / rDen col % 65536) + 1229913137449050133984908 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r892 col / rDen col % 65536) + 1246271341573288247356001 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r902 col / rDen col % 65536) + 1230620981606326837541414 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r912 col / rDen col % 65536) + 1189154276177041361790016 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r922 col / rDen col % 65536) + 1121501479332430678073276 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r932 col / rDen col % 65536) + 1202558764061759168334064 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r942 col / rDen col % 65536) + 1205929724868896800647424 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r952 col / rDen col % 65536) + 1224316455420841143485103 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r962 col / rDen col % 65536) + 1212416865498443452495384 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r972 col / rDen col % 65536) + 1273809542074270873624536 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178827108643167207228924710 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_326 (col : Nat) : specialized326 col = jrNat 326 col := by
  rfl

def alphaSpecial326 (b : Nat) : Nat :=
  sumNat (fun j => (specialized326 (20*b+j) - if 326 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_326 (b : Nat) : alphaPart 326 b = alphaSpecial326 b := by
  unfold alphaPart alphaSpecial326
  simp only [specialized_correct_326]

theorem alpha_part_326_0 : alphaPart 326 0 = 4945258176803941936373289 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_1 : alphaPart 326 1 = 4801503185475320453610971 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_2 : alphaPart 326 2 = 4400667169203058366575651 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_3 : alphaPart 326 3 = 6952829206568277693282149 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_4 : alphaPart 326 4 = 5889143827014511388141509 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_5 : alphaPart 326 5 = 5019954852970747947941187 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_6 : alphaPart 326 6 = 4976099138979966897529541 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_7 : alphaPart 326 7 = 6043417239898554977640664 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_8 : alphaPart 326 8 = 4952610512677850668915905 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_9 : alphaPart 326 9 = 6033316919606781696274755 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_10 : alphaPart 326 10 = 3583358760447635256251555 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_11 : alphaPart 326 11 = 6039574650201579329409388 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_12 : alphaPart 326 12 = 4888386020111915794011978 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_13 : alphaPart 326 13 = 5800165491437962239538394 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_14 : alphaPart 326 14 = 4589312333164395310473375 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_15 : alphaPart 326 15 = 6125147974646409615298703 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_16 : alphaPart 326 16 = 4806243063015389725858425 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_17 : alphaPart 326 17 = 4961007871811027464117290 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_18 : alphaPart 326 18 = 4931857468730490493619011 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_19 : alphaPart 326 19 = 4188622492111440660401568 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_20 : alphaPart 326 20 = 5526395683490185169449312 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_21 : alphaPart 326 21 = 6067220081324011072272879 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_22 : alphaPart 326 22 = 6214728238631220055250369 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_23 : alphaPart 326 23 = 5641191779241534057149066 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_24 : alphaPart 326 24 = 4058708768471285416361698 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_25 : alphaPart 326 25 = 4711807523848257211935978 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_26 : alphaPart 326 26 = 6317345637172896684710938 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_27 : alphaPart 326 27 = 5192138676276813266130137 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_28 : alphaPart 326 28 = 5088384880054336924551015 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_29 : alphaPart 326 29 = 4871864981463185773137725 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_30 : alphaPart 326 30 = 4352880536146429271461768 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_31 : alphaPart 326 31 = 4471921196643744321794742 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_32 : alphaPart 326 32 = 7064767356924566149755553 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_33 : alphaPart 326 33 = 4983732005580482976105088 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_34 : alphaPart 326 34 = 4903235304282877596184950 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_35 : alphaPart 326 35 = 5421675777915140759308220 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_36 : alphaPart 326 36 = 5026117679195020212609348 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_37 : alphaPart 326 37 = 4719903783203237545595437 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_38 : alphaPart 326 38 = 5997966630726549191918845 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_39 : alphaPart 326 39 = 4829309874410641004598830 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_40 : alphaPart 326 40 = 7179487244638643541127281 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_41 : alphaPart 326 41 = 5767613450702688886966226 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_42 : alphaPart 326 42 = 4529174679111634150387923 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_43 : alphaPart 326 43 = 6407117383376775029886204 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_44 : alphaPart 326 44 = 4485556613148754153300204 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_45 : alphaPart 326 45 = 5446620492005248392689636 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_46 : alphaPart 326 46 = 6768681576947388471782673 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_47 : alphaPart 326 47 = 6122981341675901261844727 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_48 : alphaPart 326 48 = 3206708941366653689964817 := by
  rw [alpha_special_eq_326]
  decide +kernel
theorem alpha_part_326_49 : alphaPart 326 49 = 4440425558417591812648311 := by
  rw [alpha_special_eq_326]
  decide +kernel

def alphaValues326 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4945258176803941936373289 else (if b < 2 then 4801503185475320453610971 else 4400667169203058366575651)) else (if b < 4 then 6952829206568277693282149 else (if b < 5 then 5889143827014511388141509 else 5019954852970747947941187))) else (if b < 9 then (if b < 7 then 4976099138979966897529541 else (if b < 8 then 6043417239898554977640664 else 4952610512677850668915905)) else (if b < 10 then 6033316919606781696274755 else (if b < 11 then 3583358760447635256251555 else 6039574650201579329409388)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4888386020111915794011978 else (if b < 14 then 5800165491437962239538394 else 4589312333164395310473375)) else (if b < 16 then 6125147974646409615298703 else (if b < 17 then 4806243063015389725858425 else 4961007871811027464117290))) else (if b < 21 then (if b < 19 then 4931857468730490493619011 else (if b < 20 then 4188622492111440660401568 else 5526395683490185169449312)) else (if b < 23 then (if b < 22 then 6067220081324011072272879 else 6214728238631220055250369) else (if b < 24 then 5641191779241534057149066 else 4058708768471285416361698))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4711807523848257211935978 else (if b < 27 then 6317345637172896684710938 else 5192138676276813266130137)) else (if b < 29 then 5088384880054336924551015 else (if b < 30 then 4871864981463185773137725 else 4352880536146429271461768))) else (if b < 34 then (if b < 32 then 4471921196643744321794742 else (if b < 33 then 7064767356924566149755553 else 4983732005580482976105088)) else (if b < 35 then 4903235304282877596184950 else (if b < 36 then 5421675777915140759308220 else 5026117679195020212609348)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4719903783203237545595437 else (if b < 39 then 5997966630726549191918845 else 4829309874410641004598830)) else (if b < 41 then 7179487244638643541127281 else (if b < 42 then 5767613450702688886966226 else 4529174679111634150387923))) else (if b < 46 then (if b < 44 then 6407117383376775029886204 else (if b < 45 then 4485556613148754153300204 else 5446620492005248392689636)) else (if b < 48 then (if b < 47 then 6768681576947388471782673 else 6122981341675901261844727) else (if b < 49 then 3206708941366653689964817 else 4440425558417591812648311))))))

theorem alpha_row_326 : alphaRow 326 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 326 380000000000000000000000000 alphaValues326
  · intro b
    fin_cases b
    · exact alpha_part_326_0
    · exact alpha_part_326_1
    · exact alpha_part_326_2
    · exact alpha_part_326_3
    · exact alpha_part_326_4
    · exact alpha_part_326_5
    · exact alpha_part_326_6
    · exact alpha_part_326_7
    · exact alpha_part_326_8
    · exact alpha_part_326_9
    · exact alpha_part_326_10
    · exact alpha_part_326_11
    · exact alpha_part_326_12
    · exact alpha_part_326_13
    · exact alpha_part_326_14
    · exact alpha_part_326_15
    · exact alpha_part_326_16
    · exact alpha_part_326_17
    · exact alpha_part_326_18
    · exact alpha_part_326_19
    · exact alpha_part_326_20
    · exact alpha_part_326_21
    · exact alpha_part_326_22
    · exact alpha_part_326_23
    · exact alpha_part_326_24
    · exact alpha_part_326_25
    · exact alpha_part_326_26
    · exact alpha_part_326_27
    · exact alpha_part_326_28
    · exact alpha_part_326_29
    · exact alpha_part_326_30
    · exact alpha_part_326_31
    · exact alpha_part_326_32
    · exact alpha_part_326_33
    · exact alpha_part_326_34
    · exact alpha_part_326_35
    · exact alpha_part_326_36
    · exact alpha_part_326_37
    · exact alpha_part_326_38
    · exact alpha_part_326_39
    · exact alpha_part_326_40
    · exact alpha_part_326_41
    · exact alpha_part_326_42
    · exact alpha_part_326_43
    · exact alpha_part_326_44
    · exact alpha_part_326_45
    · exact alpha_part_326_46
    · exact alpha_part_326_47
    · exact alpha_part_326_48
    · exact alpha_part_326_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
