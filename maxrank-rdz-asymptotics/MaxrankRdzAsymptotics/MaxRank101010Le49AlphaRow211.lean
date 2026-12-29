module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized211 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (937370311951545477629560 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r981 col / rDen col % 65536))) + (1229393349142065376836316 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r991 col / rDen col % 65536))) + (1232141570090531489506885 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1001 col / rDen col % 65536))) + (1326095984655985621375367 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1011 col / rDen col % 65536))) + (907829410771181440239487 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1021 col / rDen col % 65536))) + (1233019651387280322243118 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1031 col / rDen col % 65536))) + (1250240663614484949682736 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1041 col / rDen col % 65536))) + (1280197628561690615412604 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1051 col / rDen col % 65536))) + (1431083102846841800095967 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1061 col / rDen col % 65536))) + (1181949729726229896496783 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1071 col / rDen col % 65536))) + (1197784827638669900118238 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1081 col / rDen col % 65536))) + (1191903191569421243356854 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1091 col / rDen col % 65536))) + (1096312345307177099551111 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1101 col / rDen col % 65536))) + (1203249828526325824550646 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1111 col / rDen col % 65536))) + (1202761183080888101817364 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1121 col / rDen col % 65536))) + (1200525610425063670223719 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1131 col / rDen col % 65536))) + (1130519824846123008675726 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1141 col / rDen col % 65536))) + (1177537228582939642858539 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1151 col / rDen col % 65536))) + (1203993500866338455631196 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1161 col / rDen col % 65536))) + (1250711087372888959836576 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1171 col / rDen col % 65536))) + (1216291133745882062014382 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1181 col / rDen col % 65536))) + (1300243545702153655844448 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1191 col / rDen col % 65536))) + (1111621121458868698868116 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1201 col / rDen col % 65536))) + (1176381837897694842596656 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1211 col / rDen col % 65536))) + (1072324816813951448130481 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1221 col / rDen col % 65536))) + (1089380912889305111068581 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1231 col / rDen col % 65536))) + (1231677562166554518825520 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1241 col / rDen col % 65536))) + (1213856542191002010495877 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1251 col / rDen col % 65536))) + (1210197707326064862058995 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1261 col / rDen col % 65536))) + (1202052744046745685193376 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1271 col / rDen col % 65536))) + (1224683175224166673384766 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1281 col / rDen col % 65536))) + (1184246827793759785095622 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1291 col / rDen col % 65536))) + (1386840728587576106960413 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1301 col / rDen col % 65536))) + (1240401549623391346114851 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1311 col / rDen col % 65536))) + (1266956054818443785739112 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1321 col / rDen col % 65536))) + (1204516533295681787666440 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1331 col / rDen col % 65536))) + (1320645059333446323880292 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1341 col / rDen col % 65536))) + (1205737880097228709113544 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1351 col / rDen col % 65536))) + (1206168925990167676184986 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1361 col / rDen col % 65536))) + (1216808271379863016781884 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1371 col / rDen col % 65536))) + (1248438817229868412564231 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1381 col / rDen col % 65536))) + (1262234453550884844135250 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1391 col / rDen col % 65536))) + (1287232779267360589845225 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1401 col / rDen col % 65536))) + (1149552326189653590651426 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1411 col / rDen col % 65536))) + (1011776535936319358092549 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1421 col / rDen col % 65536))) + (1179308229194425341136654 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1431 col / rDen col % 65536))) + (1207179047830747118619509 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1441 col / rDen col % 65536))) + (1199518952579203223199860 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1451 col / rDen col % 65536))) + (1199059611601415593971372 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176885070074030382737396694 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_211 (col : Nat) : specialized211 col = jrNat 211 col := by
  rfl

def alphaSpecial211 (b : Nat) : Nat :=
  sumNat (fun j => (specialized211 (20*b+j) - if 211 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_211 (b : Nat) : alphaPart 211 b = alphaSpecial211 b := by
  unfold alphaPart alphaSpecial211
  simp only [specialized_correct_211]

theorem alpha_part_211_0 : alphaPart 211 0 = 5063622918485192460791612 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_1 : alphaPart 211 1 = 4569792623538136768810479 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_2 : alphaPart 211 2 = 7006346137142923402865099 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_3 : alphaPart 211 3 = 4965969464439052604016167 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_4 : alphaPart 211 4 = 4985603947833404798711338 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_5 : alphaPart 211 5 = 7095450958749451917178373 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_6 : alphaPart 211 6 = 6794869642165331969693836 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_7 : alphaPart 211 7 = 8714242599875178911909424 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_8 : alphaPart 211 8 = 6347367864603262919450315 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_9 : alphaPart 211 9 = 5964384148243765135463830 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_10 : alphaPart 211 10 = 7324758326958673094396805 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_11 : alphaPart 211 11 = 5018891495011068166885038 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_12 : alphaPart 211 12 = 4542989966088328360881989 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_13 : alphaPart 211 13 = 3761192587091821311275015 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_14 : alphaPart 211 14 = 5345656696830438781192957 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_15 : alphaPart 211 15 = 4157110860105846710203828 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_16 : alphaPart 211 16 = 5144665937515178319765025 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_17 : alphaPart 211 17 = 4337558527873242515996402 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_18 : alphaPart 211 18 = 6849639927957695999846543 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_19 : alphaPart 211 19 = 6172353533618661144181031 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_20 : alphaPart 211 20 = 4970647301787431643689391 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_21 : alphaPart 211 21 = 5390903591092823517107466 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_22 : alphaPart 211 22 = 5126955697220000196762468 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_23 : alphaPart 211 23 = 5495636249442263910695119 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_24 : alphaPart 211 24 = 4171100501955628941215877 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_25 : alphaPart 211 25 = 5828391400666448743522951 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_26 : alphaPart 211 26 = 6149774866817629233803161 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_27 : alphaPart 211 27 = 7704505363847815953688644 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_28 : alphaPart 211 28 = 5855600444700145542377229 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_29 : alphaPart 211 29 = 8040048933442026564204122 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_30 : alphaPart 211 30 = 5677116696133019740526109 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_31 : alphaPart 211 31 = 5974938841517016800769376 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_32 : alphaPart 211 32 = 4459612958619146465520950 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_33 : alphaPart 211 33 = 5463616378751690066721532 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_34 : alphaPart 211 34 = 4514850236590495671969201 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_35 : alphaPart 211 35 = 6257835633420852167403501 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_36 : alphaPart 211 36 = 4532066978821681534329466 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_37 : alphaPart 211 37 = 5990525307478080548018862 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_38 : alphaPart 211 38 = 6258434341616814801417216 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_39 : alphaPart 211 39 = 7816546921738346956675227 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_40 : alphaPart 211 40 = 4423593483880561942552333 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_41 : alphaPart 211 41 = 7098609090657078623296675 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_42 : alphaPart 211 42 = 5104867266488423175999526 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_43 : alphaPart 211 43 = 4947526038954513540528187 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_44 : alphaPart 211 44 = 4932676499924428013197541 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_45 : alphaPart 211 45 = 5112840845768410977982980 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_46 : alphaPart 211 46 = 4545912041590114507073483 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_47 : alphaPart 211 47 = 4970102962171756719419579 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_48 : alphaPart 211 48 = 7761748893003719577184645 := by
  rw [alpha_special_eq_211]
  decide +kernel
theorem alpha_part_211_49 : alphaPart 211 49 = 6895299070100374141311631 := by
  rw [alpha_special_eq_211]
  decide +kernel

def alphaValues211 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5063622918485192460791612 else (if b < 2 then 4569792623538136768810479 else 7006346137142923402865099)) else (if b < 4 then 4965969464439052604016167 else (if b < 5 then 4985603947833404798711338 else 7095450958749451917178373))) else (if b < 9 then (if b < 7 then 6794869642165331969693836 else (if b < 8 then 8714242599875178911909424 else 6347367864603262919450315)) else (if b < 10 then 5964384148243765135463830 else (if b < 11 then 7324758326958673094396805 else 5018891495011068166885038)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4542989966088328360881989 else (if b < 14 then 3761192587091821311275015 else 5345656696830438781192957)) else (if b < 16 then 4157110860105846710203828 else (if b < 17 then 5144665937515178319765025 else 4337558527873242515996402))) else (if b < 21 then (if b < 19 then 6849639927957695999846543 else (if b < 20 then 6172353533618661144181031 else 4970647301787431643689391)) else (if b < 23 then (if b < 22 then 5390903591092823517107466 else 5126955697220000196762468) else (if b < 24 then 5495636249442263910695119 else 4171100501955628941215877))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5828391400666448743522951 else (if b < 27 then 6149774866817629233803161 else 7704505363847815953688644)) else (if b < 29 then 5855600444700145542377229 else (if b < 30 then 8040048933442026564204122 else 5677116696133019740526109))) else (if b < 34 then (if b < 32 then 5974938841517016800769376 else (if b < 33 then 4459612958619146465520950 else 5463616378751690066721532)) else (if b < 35 then 4514850236590495671969201 else (if b < 36 then 6257835633420852167403501 else 4532066978821681534329466)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5990525307478080548018862 else (if b < 39 then 6258434341616814801417216 else 7816546921738346956675227)) else (if b < 41 then 4423593483880561942552333 else (if b < 42 then 7098609090657078623296675 else 5104867266488423175999526))) else (if b < 46 then (if b < 44 then 4947526038954513540528187 else (if b < 45 then 4932676499924428013197541 else 5112840845768410977982980)) else (if b < 48 then (if b < 47 then 4545912041590114507073483 else 4970102962171756719419579) else (if b < 49 then 7761748893003719577184645 else 6895299070100374141311631))))))

theorem alpha_row_211 : alphaRow 211 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 211 380000000000000000000000000 alphaValues211
  · intro b
    fin_cases b
    · exact alpha_part_211_0
    · exact alpha_part_211_1
    · exact alpha_part_211_2
    · exact alpha_part_211_3
    · exact alpha_part_211_4
    · exact alpha_part_211_5
    · exact alpha_part_211_6
    · exact alpha_part_211_7
    · exact alpha_part_211_8
    · exact alpha_part_211_9
    · exact alpha_part_211_10
    · exact alpha_part_211_11
    · exact alpha_part_211_12
    · exact alpha_part_211_13
    · exact alpha_part_211_14
    · exact alpha_part_211_15
    · exact alpha_part_211_16
    · exact alpha_part_211_17
    · exact alpha_part_211_18
    · exact alpha_part_211_19
    · exact alpha_part_211_20
    · exact alpha_part_211_21
    · exact alpha_part_211_22
    · exact alpha_part_211_23
    · exact alpha_part_211_24
    · exact alpha_part_211_25
    · exact alpha_part_211_26
    · exact alpha_part_211_27
    · exact alpha_part_211_28
    · exact alpha_part_211_29
    · exact alpha_part_211_30
    · exact alpha_part_211_31
    · exact alpha_part_211_32
    · exact alpha_part_211_33
    · exact alpha_part_211_34
    · exact alpha_part_211_35
    · exact alpha_part_211_36
    · exact alpha_part_211_37
    · exact alpha_part_211_38
    · exact alpha_part_211_39
    · exact alpha_part_211_40
    · exact alpha_part_211_41
    · exact alpha_part_211_42
    · exact alpha_part_211_43
    · exact alpha_part_211_44
    · exact alpha_part_211_45
    · exact alpha_part_211_46
    · exact alpha_part_211_47
    · exact alpha_part_211_48
    · exact alpha_part_211_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
