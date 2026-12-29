module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized662 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176661307312577189961755123 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_662 (col : Nat) : specialized662 col = jrNat 662 col := by
  rfl

def alphaSpecial662 (b : Nat) : Nat :=
  sumNat (fun j => (specialized662 (20*b+j) - if 662 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_662 (b : Nat) : alphaPart 662 b = alphaSpecial662 b := by
  unfold alphaPart alphaSpecial662
  simp only [specialized_correct_662]

theorem alpha_part_662_0 : alphaPart 662 0 = 5156742445221674687894111 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_1 : alphaPart 662 1 = 5151952419739091342941351 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_2 : alphaPart 662 2 = 5897772281140298931952867 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_3 : alphaPart 662 3 = 4834959383093762154430865 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_4 : alphaPart 662 4 = 5331469276019219566506344 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_5 : alphaPart 662 5 = 4323444846598762628792260 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_6 : alphaPart 662 6 = 4061134860300929772611868 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_7 : alphaPart 662 7 = 4996882393202146319858655 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_8 : alphaPart 662 8 = 3181614525067687442164763 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_9 : alphaPart 662 9 = 5321079090293688928700563 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_10 : alphaPart 662 10 = 5393788865362079588424122 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_11 : alphaPart 662 11 = 5104536352010387198609359 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_12 : alphaPart 662 12 = 4109017452047947976426058 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_13 : alphaPart 662 13 = 5450136009364077903671313 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_14 : alphaPart 662 14 = 4568075372268024471797824 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_15 : alphaPart 662 15 = 4190954639309426588879960 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_16 : alphaPart 662 16 = 5371359009236919361270044 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_17 : alphaPart 662 17 = 5249054769357853214964076 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_18 : alphaPart 662 18 = 4377452187661317976901161 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_19 : alphaPart 662 19 = 4301334480607796525653770 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_20 : alphaPart 662 20 = 6374363952945794343080977 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_21 : alphaPart 662 21 = 5664036395246540975623122 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_22 : alphaPart 662 22 = 4966226863192861476026184 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_23 : alphaPart 662 23 = 5953470992240162859475856 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_24 : alphaPart 662 24 = 4550048350616545879750441 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_25 : alphaPart 662 25 = 4853791375035438465026880 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_26 : alphaPart 662 26 = 5491046536984563382983767 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_27 : alphaPart 662 27 = 6241047941597241708814497 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_28 : alphaPart 662 28 = 6172715470458398492017117 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_29 : alphaPart 662 29 = 5457098645455938737349822 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_30 : alphaPart 662 30 = 3548971307575390728781203 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_31 : alphaPart 662 31 = 5291615451802997620111916 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_32 : alphaPart 662 32 = 4918744336392525410768255 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_33 : alphaPart 662 33 = 4031632551789046558435544 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_34 : alphaPart 662 34 = 4084188150076188975323617 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_35 : alphaPart 662 35 = 6304393909460258824746419 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_36 : alphaPart 662 36 = 4166910139522064568093748 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_37 : alphaPart 662 37 = 4614635093834749404380283 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_38 : alphaPart 662 38 = 3986195104751647696592606 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_39 : alphaPart 662 39 = 5544583541089232294161271 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_40 : alphaPart 662 40 = 3544274306008636417112841 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_41 : alphaPart 662 41 = 5252068070771170903321164 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_42 : alphaPart 662 42 = 4111106540116787412413987 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_43 : alphaPart 662 43 = 4491686145361946930263178 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_44 : alphaPart 662 44 = 4725488547731051574645181 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_45 : alphaPart 662 45 = 5093422597699363986096535 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_46 : alphaPart 662 46 = 5849559620563645009393023 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_47 : alphaPart 662 47 = 5637405188496997362634550 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_48 : alphaPart 662 48 = 5222655890188610999597978 := by
  rw [alpha_special_eq_662]
  decide +kernel
theorem alpha_part_662_49 : alphaPart 662 49 = 6818300297276253374758972 := by
  rw [alpha_special_eq_662]
  decide +kernel

def alphaValues662 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5156742445221674687894111 else (if b < 2 then 5151952419739091342941351 else 5897772281140298931952867)) else (if b < 4 then 4834959383093762154430865 else (if b < 5 then 5331469276019219566506344 else 4323444846598762628792260))) else (if b < 9 then (if b < 7 then 4061134860300929772611868 else (if b < 8 then 4996882393202146319858655 else 3181614525067687442164763)) else (if b < 10 then 5321079090293688928700563 else (if b < 11 then 5393788865362079588424122 else 5104536352010387198609359)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4109017452047947976426058 else (if b < 14 then 5450136009364077903671313 else 4568075372268024471797824)) else (if b < 16 then 4190954639309426588879960 else (if b < 17 then 5371359009236919361270044 else 5249054769357853214964076))) else (if b < 21 then (if b < 19 then 4377452187661317976901161 else (if b < 20 then 4301334480607796525653770 else 6374363952945794343080977)) else (if b < 23 then (if b < 22 then 5664036395246540975623122 else 4966226863192861476026184) else (if b < 24 then 5953470992240162859475856 else 4550048350616545879750441))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4853791375035438465026880 else (if b < 27 then 5491046536984563382983767 else 6241047941597241708814497)) else (if b < 29 then 6172715470458398492017117 else (if b < 30 then 5457098645455938737349822 else 3548971307575390728781203))) else (if b < 34 then (if b < 32 then 5291615451802997620111916 else (if b < 33 then 4918744336392525410768255 else 4031632551789046558435544)) else (if b < 35 then 4084188150076188975323617 else (if b < 36 then 6304393909460258824746419 else 4166910139522064568093748)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4614635093834749404380283 else (if b < 39 then 3986195104751647696592606 else 5544583541089232294161271)) else (if b < 41 then 3544274306008636417112841 else (if b < 42 then 5252068070771170903321164 else 4111106540116787412413987))) else (if b < 46 then (if b < 44 then 4491686145361946930263178 else (if b < 45 then 4725488547731051574645181 else 5093422597699363986096535)) else (if b < 48 then (if b < 47 then 5849559620563645009393023 else 5637405188496997362634550) else (if b < 49 then 5222655890188610999597978 else 6818300297276253374758972))))))

theorem alpha_row_662 : alphaRow 662 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 662 380000000000000000000000000 alphaValues662
  · intro b
    fin_cases b
    · exact alpha_part_662_0
    · exact alpha_part_662_1
    · exact alpha_part_662_2
    · exact alpha_part_662_3
    · exact alpha_part_662_4
    · exact alpha_part_662_5
    · exact alpha_part_662_6
    · exact alpha_part_662_7
    · exact alpha_part_662_8
    · exact alpha_part_662_9
    · exact alpha_part_662_10
    · exact alpha_part_662_11
    · exact alpha_part_662_12
    · exact alpha_part_662_13
    · exact alpha_part_662_14
    · exact alpha_part_662_15
    · exact alpha_part_662_16
    · exact alpha_part_662_17
    · exact alpha_part_662_18
    · exact alpha_part_662_19
    · exact alpha_part_662_20
    · exact alpha_part_662_21
    · exact alpha_part_662_22
    · exact alpha_part_662_23
    · exact alpha_part_662_24
    · exact alpha_part_662_25
    · exact alpha_part_662_26
    · exact alpha_part_662_27
    · exact alpha_part_662_28
    · exact alpha_part_662_29
    · exact alpha_part_662_30
    · exact alpha_part_662_31
    · exact alpha_part_662_32
    · exact alpha_part_662_33
    · exact alpha_part_662_34
    · exact alpha_part_662_35
    · exact alpha_part_662_36
    · exact alpha_part_662_37
    · exact alpha_part_662_38
    · exact alpha_part_662_39
    · exact alpha_part_662_40
    · exact alpha_part_662_41
    · exact alpha_part_662_42
    · exact alpha_part_662_43
    · exact alpha_part_662_44
    · exact alpha_part_662_45
    · exact alpha_part_662_46
    · exact alpha_part_662_47
    · exact alpha_part_662_48
    · exact alpha_part_662_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
