module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized612 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177113997564230215030476395 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_612 (col : Nat) : specialized612 col = jrNat 612 col := by
  rfl

def alphaSpecial612 (b : Nat) : Nat :=
  sumNat (fun j => (specialized612 (20*b+j) - if 612 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_612 (b : Nat) : alphaPart 612 b = alphaSpecial612 b := by
  unfold alphaPart alphaSpecial612
  simp only [specialized_correct_612]

theorem alpha_part_612_0 : alphaPart 612 0 = 6454273990800798538659943 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_1 : alphaPart 612 1 = 6612051149547468602299104 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_2 : alphaPart 612 2 = 5542024297494223137782328 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_3 : alphaPart 612 3 = 4992676467651478532698055 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_4 : alphaPart 612 4 = 4827151174593542065046928 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_5 : alphaPart 612 5 = 8282489918450345507989950 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_6 : alphaPart 612 6 = 5697748413956423235575008 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_7 : alphaPart 612 7 = 6987608183393976284863741 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_8 : alphaPart 612 8 = 5795563816416296439145212 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_9 : alphaPart 612 9 = 6087300908110082245586280 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_10 : alphaPart 612 10 = 5250905277884267313633539 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_11 : alphaPart 612 11 = 4614766093469356228222510 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_12 : alphaPart 612 12 = 7415162061682020813729611 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_13 : alphaPart 612 13 = 6074450770817530036200505 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_14 : alphaPart 612 14 = 6166295261190326023285534 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_15 : alphaPart 612 15 = 4917170486152389049793222 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_16 : alphaPart 612 16 = 5510752039466665167257406 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_17 : alphaPart 612 17 = 6400365453120423276424901 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_18 : alphaPart 612 18 = 6976917969036166734579135 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_19 : alphaPart 612 19 = 6971666294172335254533167 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_20 : alphaPart 612 20 = 7265523292074660827440047 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_21 : alphaPart 612 21 = 5402006238668377293994832 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_22 : alphaPart 612 22 = 5554265914749312871262684 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_23 : alphaPart 612 23 = 5901124188891335558271670 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_24 : alphaPart 612 24 = 6097731867712767089705294 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_25 : alphaPart 612 25 = 7888921250551784456845345 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_26 : alphaPart 612 26 = 4564191684881488685133786 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_27 : alphaPart 612 27 = 4888455350263466261660911 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_28 : alphaPart 612 28 = 6708737317570220232766284 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_29 : alphaPart 612 29 = 5022499521805340305435826 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_30 : alphaPart 612 30 = 4117861119756374363992984 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_31 : alphaPart 612 31 = 6108882100939923043697759 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_32 : alphaPart 612 32 = 5680923644090708421523090 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_33 : alphaPart 612 33 = 6954019274904418212416071 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_34 : alphaPart 612 34 = 7186843227292059332191927 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_35 : alphaPart 612 35 = 5117213805927399389400932 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_36 : alphaPart 612 36 = 5423711552732290105008032 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_37 : alphaPart 612 37 = 5653287447050307140647592 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_38 : alphaPart 612 38 = 5416689082226671330814555 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_39 : alphaPart 612 39 = 4797773924081885475765703 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_40 : alphaPart 612 40 = 7204805350787678088122077 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_41 : alphaPart 612 41 = 5155509482804392830853136 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_42 : alphaPart 612 42 = 5908529128051820239718376 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_43 : alphaPart 612 43 = 6024722429432615818491787 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_44 : alphaPart 612 44 = 7207648093964244801864697 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_45 : alphaPart 612 45 = 4857660119922415001835492 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_46 : alphaPart 612 46 = 6778956136828684808642202 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_47 : alphaPart 612 47 = 6954615401003269582101826 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_48 : alphaPart 612 48 = 4777009620360294220596721 := by
  rw [alpha_special_eq_612]
  decide +kernel
theorem alpha_part_612_49 : alphaPart 612 49 = 6374241417677373548861017 := by
  rw [alpha_special_eq_612]
  decide +kernel

def alphaValues612 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6454273990800798538659943 else (if b < 2 then 6612051149547468602299104 else 5542024297494223137782328)) else (if b < 4 then 4992676467651478532698055 else (if b < 5 then 4827151174593542065046928 else 8282489918450345507989950))) else (if b < 9 then (if b < 7 then 5697748413956423235575008 else (if b < 8 then 6987608183393976284863741 else 5795563816416296439145212)) else (if b < 10 then 6087300908110082245586280 else (if b < 11 then 5250905277884267313633539 else 4614766093469356228222510)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7415162061682020813729611 else (if b < 14 then 6074450770817530036200505 else 6166295261190326023285534)) else (if b < 16 then 4917170486152389049793222 else (if b < 17 then 5510752039466665167257406 else 6400365453120423276424901))) else (if b < 21 then (if b < 19 then 6976917969036166734579135 else (if b < 20 then 6971666294172335254533167 else 7265523292074660827440047)) else (if b < 23 then (if b < 22 then 5402006238668377293994832 else 5554265914749312871262684) else (if b < 24 then 5901124188891335558271670 else 6097731867712767089705294))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7888921250551784456845345 else (if b < 27 then 4564191684881488685133786 else 4888455350263466261660911)) else (if b < 29 then 6708737317570220232766284 else (if b < 30 then 5022499521805340305435826 else 4117861119756374363992984))) else (if b < 34 then (if b < 32 then 6108882100939923043697759 else (if b < 33 then 5680923644090708421523090 else 6954019274904418212416071)) else (if b < 35 then 7186843227292059332191927 else (if b < 36 then 5117213805927399389400932 else 5423711552732290105008032)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5653287447050307140647592 else (if b < 39 then 5416689082226671330814555 else 4797773924081885475765703)) else (if b < 41 then 7204805350787678088122077 else (if b < 42 then 5155509482804392830853136 else 5908529128051820239718376))) else (if b < 46 then (if b < 44 then 6024722429432615818491787 else (if b < 45 then 7207648093964244801864697 else 4857660119922415001835492)) else (if b < 48 then (if b < 47 then 6778956136828684808642202 else 6954615401003269582101826) else (if b < 49 then 4777009620360294220596721 else 6374241417677373548861017))))))

theorem alpha_row_612 : alphaRow 612 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 612 380000000000000000000000000 alphaValues612
  · intro b
    fin_cases b
    · exact alpha_part_612_0
    · exact alpha_part_612_1
    · exact alpha_part_612_2
    · exact alpha_part_612_3
    · exact alpha_part_612_4
    · exact alpha_part_612_5
    · exact alpha_part_612_6
    · exact alpha_part_612_7
    · exact alpha_part_612_8
    · exact alpha_part_612_9
    · exact alpha_part_612_10
    · exact alpha_part_612_11
    · exact alpha_part_612_12
    · exact alpha_part_612_13
    · exact alpha_part_612_14
    · exact alpha_part_612_15
    · exact alpha_part_612_16
    · exact alpha_part_612_17
    · exact alpha_part_612_18
    · exact alpha_part_612_19
    · exact alpha_part_612_20
    · exact alpha_part_612_21
    · exact alpha_part_612_22
    · exact alpha_part_612_23
    · exact alpha_part_612_24
    · exact alpha_part_612_25
    · exact alpha_part_612_26
    · exact alpha_part_612_27
    · exact alpha_part_612_28
    · exact alpha_part_612_29
    · exact alpha_part_612_30
    · exact alpha_part_612_31
    · exact alpha_part_612_32
    · exact alpha_part_612_33
    · exact alpha_part_612_34
    · exact alpha_part_612_35
    · exact alpha_part_612_36
    · exact alpha_part_612_37
    · exact alpha_part_612_38
    · exact alpha_part_612_39
    · exact alpha_part_612_40
    · exact alpha_part_612_41
    · exact alpha_part_612_42
    · exact alpha_part_612_43
    · exact alpha_part_612_44
    · exact alpha_part_612_45
    · exact alpha_part_612_46
    · exact alpha_part_612_47
    · exact alpha_part_612_48
    · exact alpha_part_612_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
