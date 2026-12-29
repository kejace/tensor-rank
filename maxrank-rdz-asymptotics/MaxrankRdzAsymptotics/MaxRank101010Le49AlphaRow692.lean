module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized692 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r499 col / rDen col % 65536) + 1481513395679091381631714 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r509 col / rDen col % 65536) + 1109198275934841049860320 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r519 col / rDen col % 65536) + 1183113926158540764589114 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r529 col / rDen col % 65536) + 1123031300199152638136224 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r539 col / rDen col % 65536) + 1143656203954285636815436 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r549 col / rDen col % 65536) + 1231788660034926653590598 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r559 col / rDen col % 65536) + 1120142359558872127142999 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r569 col / rDen col % 65536) + 1188405104812911460203010 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r579 col / rDen col % 65536) + 1022857654018769056901986 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r589 col / rDen col % 65536) + 1236687140124362829902299 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r599 col / rDen col % 65536) + 1259322266074163846155976 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r609 col / rDen col % 65536) + 1237853926875454596940124 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r619 col / rDen col % 65536) + 1164386199159206642491646 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r629 col / rDen col % 65536) + 1491921837522808293899748 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r639 col / rDen col % 65536) + 1155492885519971267448365 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r649 col / rDen col % 65536) + 1167887301184844267600631 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r659 col / rDen col % 65536) + 1203283640765054370680752 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r669 col / rDen col % 65536) + 1247377747742457172122920 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r679 col / rDen col % 65536) + 1204166359793364735820276 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r689 col / rDen col % 65536) + 1192401716202375356856256 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r699 col / rDen col % 65536) + 1162564037028713472340639 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r709 col / rDen col % 65536) + 1211473604794206200787900 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r719 col / rDen col % 65536) + 1207808980761214299191952 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r729 col / rDen col % 65536) + 1255228075603353850935145 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r739 col / rDen col % 65536) + 1211366304938641374405628 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r749 col / rDen col % 65536) + 1396163840301560651932726 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r759 col / rDen col % 65536) + 1202227744650362405029369 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r769 col / rDen col % 65536) + 1216261418094788545449076 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r779 col / rDen col % 65536) + 1238061949720118504948839 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r789 col / rDen col % 65536) + 1232593692012953576355117 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r799 col / rDen col % 65536) + 1191140504691149324246436 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r809 col / rDen col % 65536) + 1239373750811407203614917 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r819 col / rDen col % 65536) + 1216303920551274677765680 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r829 col / rDen col % 65536) + 1097418398821207829348126 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r839 col / rDen col % 65536) + 1168365945344404137556081 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r849 col / rDen col % 65536) + 1256690446413658527299776 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r859 col / rDen col % 65536) + 1353727725269172715253728 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r869 col / rDen col % 65536) + 1183087734820766632973956 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r879 col / rDen col % 65536) + 1195059664283629870606864 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r889 col / rDen col % 65536) + 1185080424728607987016162 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r899 col / rDen col % 65536) + 1231339580756754801396628 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r909 col / rDen col % 65536) + 1206854773702686831370585 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r919 col / rDen col % 65536) + 1211104747100319402752788 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r929 col / rDen col % 65536) + 1256211732007788859922056 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r939 col / rDen col % 65536) + 1314502701054513475554612 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r949 col / rDen col % 65536) + 1230304492664836481762321 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r959 col / rDen col % 65536) + 1215753903998270832467736 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r969 col / rDen col % 65536) + 894395143021049752742847 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r979 col / rDen col % 65536) + 1224215075387684666168672 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178476345508113646623385732 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_692 (col : Nat) : specialized692 col = jrNat 692 col := by
  rfl

def alphaSpecial692 (b : Nat) : Nat :=
  sumNat (fun j => (specialized692 (20*b+j) - if 692 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_692 (b : Nat) : alphaPart 692 b = alphaSpecial692 b := by
  unfold alphaPart alphaSpecial692
  simp only [specialized_correct_692]

theorem alpha_part_692_0 : alphaPart 692 0 = 5538229339776907125393216 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_1 : alphaPart 692 1 = 5521252804344819647975241 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_2 : alphaPart 692 2 = 5499014096867613798159728 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_3 : alphaPart 692 3 = 3962046181636522693155634 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_4 : alphaPart 692 4 = 5842664895378305170059817 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_5 : alphaPart 692 5 = 5362239989756708875016629 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_6 : alphaPart 692 6 = 4778092401265853846009454 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_7 : alphaPart 692 7 = 5960126066293365094067192 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_8 : alphaPart 692 8 = 6492717506522119577013663 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_9 : alphaPart 692 9 = 5667645250288426854291719 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_10 : alphaPart 692 10 = 4319205726006444006981282 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_11 : alphaPart 692 11 = 2713916479410196600065051 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_12 : alphaPart 692 12 = 4678780128762459050116344 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_13 : alphaPart 692 13 = 6087857271668763420124155 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_14 : alphaPart 692 14 = 4065794215500358275256777 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_15 : alphaPart 692 15 = 5366060255930961483847874 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_16 : alphaPart 692 16 = 4431499482432261815419580 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_17 : alphaPart 692 17 = 5296320210513118087610834 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_18 : alphaPart 692 18 = 5174163131758973452906355 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_19 : alphaPart 692 19 = 6590645840509366458206004 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_20 : alphaPart 692 20 = 6168555958326426561106624 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_21 : alphaPart 692 21 = 5045959153956719212844004 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_22 : alphaPart 692 22 = 5851126001658153205996488 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_23 : alphaPart 692 23 = 5022504199517921546933675 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_24 : alphaPart 692 24 = 6252099801819074261560637 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_25 : alphaPart 692 25 = 5045102577542728103902496 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_26 : alphaPart 692 26 = 3530103145155813207138090 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_27 : alphaPart 692 27 = 5003956255387390720534252 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_28 : alphaPart 692 28 = 6021175642133932445352584 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_29 : alphaPart 692 29 = 4179104301200366272313610 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_30 : alphaPart 692 30 = 5451954922032410745128224 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_31 : alphaPart 692 31 = 6863646113144429157455032 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_32 : alphaPart 692 32 = 4866760095189034015102662 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_33 : alphaPart 692 33 = 5020163433702626515216684 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_34 : alphaPart 692 34 = 5388098807294947979935650 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_35 : alphaPart 692 35 = 6116808113921010204621604 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_36 : alphaPart 692 36 = 3601424028174865482174450 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_37 : alphaPart 692 37 = 4892255007851298800017308 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_38 : alphaPart 692 38 = 6739891109854080975375246 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_39 : alphaPart 692 39 = 5372477435276535349383737 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_40 : alphaPart 692 40 = 4498698142743751322896218 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_41 : alphaPart 692 41 = 6249858515390637781921582 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_42 : alphaPart 692 42 = 5591255196993675310736282 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_43 : alphaPart 692 43 = 5663671431986349476582145 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_44 : alphaPart 692 44 = 5817044475197308460512357 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_45 : alphaPart 692 45 = 6868766337579290912521894 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_46 : alphaPart 692 46 = 6015355144359877301379163 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_47 : alphaPart 692 47 = 7598380806288019207413624 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_48 : alphaPart 692 48 = 5815271078160097976307858 := by
  rw [alpha_special_eq_692]
  decide +kernel
theorem alpha_part_692_49 : alphaPart 692 49 = 5050184730073466291925982 := by
  rw [alpha_special_eq_692]
  decide +kernel

def alphaValues692 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5538229339776907125393216 else (if b < 2 then 5521252804344819647975241 else 5499014096867613798159728)) else (if b < 4 then 3962046181636522693155634 else (if b < 5 then 5842664895378305170059817 else 5362239989756708875016629))) else (if b < 9 then (if b < 7 then 4778092401265853846009454 else (if b < 8 then 5960126066293365094067192 else 6492717506522119577013663)) else (if b < 10 then 5667645250288426854291719 else (if b < 11 then 4319205726006444006981282 else 2713916479410196600065051)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4678780128762459050116344 else (if b < 14 then 6087857271668763420124155 else 4065794215500358275256777)) else (if b < 16 then 5366060255930961483847874 else (if b < 17 then 4431499482432261815419580 else 5296320210513118087610834))) else (if b < 21 then (if b < 19 then 5174163131758973452906355 else (if b < 20 then 6590645840509366458206004 else 6168555958326426561106624)) else (if b < 23 then (if b < 22 then 5045959153956719212844004 else 5851126001658153205996488) else (if b < 24 then 5022504199517921546933675 else 6252099801819074261560637))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5045102577542728103902496 else (if b < 27 then 3530103145155813207138090 else 5003956255387390720534252)) else (if b < 29 then 6021175642133932445352584 else (if b < 30 then 4179104301200366272313610 else 5451954922032410745128224))) else (if b < 34 then (if b < 32 then 6863646113144429157455032 else (if b < 33 then 4866760095189034015102662 else 5020163433702626515216684)) else (if b < 35 then 5388098807294947979935650 else (if b < 36 then 6116808113921010204621604 else 3601424028174865482174450)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4892255007851298800017308 else (if b < 39 then 6739891109854080975375246 else 5372477435276535349383737)) else (if b < 41 then 4498698142743751322896218 else (if b < 42 then 6249858515390637781921582 else 5591255196993675310736282))) else (if b < 46 then (if b < 44 then 5663671431986349476582145 else (if b < 45 then 5817044475197308460512357 else 6868766337579290912521894)) else (if b < 48 then (if b < 47 then 6015355144359877301379163 else 7598380806288019207413624) else (if b < 49 then 5815271078160097976307858 else 5050184730073466291925982))))))

theorem alpha_row_692 : alphaRow 692 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 692 380000000000000000000000000 alphaValues692
  · intro b
    fin_cases b
    · exact alpha_part_692_0
    · exact alpha_part_692_1
    · exact alpha_part_692_2
    · exact alpha_part_692_3
    · exact alpha_part_692_4
    · exact alpha_part_692_5
    · exact alpha_part_692_6
    · exact alpha_part_692_7
    · exact alpha_part_692_8
    · exact alpha_part_692_9
    · exact alpha_part_692_10
    · exact alpha_part_692_11
    · exact alpha_part_692_12
    · exact alpha_part_692_13
    · exact alpha_part_692_14
    · exact alpha_part_692_15
    · exact alpha_part_692_16
    · exact alpha_part_692_17
    · exact alpha_part_692_18
    · exact alpha_part_692_19
    · exact alpha_part_692_20
    · exact alpha_part_692_21
    · exact alpha_part_692_22
    · exact alpha_part_692_23
    · exact alpha_part_692_24
    · exact alpha_part_692_25
    · exact alpha_part_692_26
    · exact alpha_part_692_27
    · exact alpha_part_692_28
    · exact alpha_part_692_29
    · exact alpha_part_692_30
    · exact alpha_part_692_31
    · exact alpha_part_692_32
    · exact alpha_part_692_33
    · exact alpha_part_692_34
    · exact alpha_part_692_35
    · exact alpha_part_692_36
    · exact alpha_part_692_37
    · exact alpha_part_692_38
    · exact alpha_part_692_39
    · exact alpha_part_692_40
    · exact alpha_part_692_41
    · exact alpha_part_692_42
    · exact alpha_part_692_43
    · exact alpha_part_692_44
    · exact alpha_part_692_45
    · exact alpha_part_692_46
    · exact alpha_part_692_47
    · exact alpha_part_692_48
    · exact alpha_part_692_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
