module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized201 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177284208352996254564363756 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_201 (col : Nat) : specialized201 col = jrNat 201 col := by
  rfl

def alphaSpecial201 (b : Nat) : Nat :=
  sumNat (fun j => (specialized201 (20*b+j) - if 201 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_201 (b : Nat) : alphaPart 201 b = alphaSpecial201 b := by
  unfold alphaPart alphaSpecial201
  simp only [specialized_correct_201]

theorem alpha_part_201_0 : alphaPart 201 0 = 6423150822082740932691930 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_1 : alphaPart 201 1 = 5009491730220498220801433 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_2 : alphaPart 201 2 = 4318627071853976817429387 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_3 : alphaPart 201 3 = 5709289137734324880044757 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_4 : alphaPart 201 4 = 4588304612167518698863503 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_5 : alphaPart 201 5 = 5243183249496315670839789 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_6 : alphaPart 201 6 = 6528356350133881476584683 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_7 : alphaPart 201 7 = 5635110781186778760745744 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_8 : alphaPart 201 8 = 5665817408058329171238334 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_9 : alphaPart 201 9 = 6611585818296752712431980 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_10 : alphaPart 201 10 = 7280375171997280919062629 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_11 : alphaPart 201 11 = 4985772982679668104345981 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_12 : alphaPart 201 12 = 6798792577407276196720474 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_13 : alphaPart 201 13 = 5510316178457110054777244 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_14 : alphaPart 201 14 = 4442852645626163873462349 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_15 : alphaPart 201 15 = 6178144366151905448203949 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_16 : alphaPart 201 16 = 5836170091274857629806270 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_17 : alphaPart 201 17 = 4156775182663439247136587 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_18 : alphaPart 201 18 = 4882302128585571258353514 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_19 : alphaPart 201 19 = 5243395082178716605370805 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_20 : alphaPart 201 20 = 5656412239062733154832219 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_21 : alphaPart 201 21 = 4559144615209747141735145 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_22 : alphaPart 201 22 = 5389583908368938119720786 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_23 : alphaPart 201 23 = 6844103519719412833469289 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_24 : alphaPart 201 24 = 5241212726326011916800444 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_25 : alphaPart 201 25 = 6436123689663558122898715 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_26 : alphaPart 201 26 = 7062841558227665152434159 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_27 : alphaPart 201 27 = 4054287488207538418718310 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_28 : alphaPart 201 28 = 4530421754264958014873570 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_29 : alphaPart 201 29 = 5037636647333129696524396 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_30 : alphaPart 201 30 = 6082606749404735600447235 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_31 : alphaPart 201 31 = 5116824936269482461831196 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_32 : alphaPart 201 32 = 6320007870614964769140757 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_33 : alphaPart 201 33 = 5263198492981963358328196 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_34 : alphaPart 201 34 = 5315582260145141946345504 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_35 : alphaPart 201 35 = 5533093829943551724959010 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_36 : alphaPart 201 36 = 6046345933335706718846713 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_37 : alphaPart 201 37 = 6225387596289796759763081 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_38 : alphaPart 201 38 = 4682179302144251840179801 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_39 : alphaPart 201 39 = 4963998790642727315030193 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_40 : alphaPart 201 40 = 5793893313564970430742420 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_41 : alphaPart 201 41 = 5152618073768000193024206 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_42 : alphaPart 201 42 = 6355391643267043375459716 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_43 : alphaPart 201 43 = 7787330986394285816675237 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_44 : alphaPart 201 44 = 4812553505151048482152544 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_45 : alphaPart 201 45 = 7045057808102567988280774 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_46 : alphaPart 201 46 = 4118312151770403750652688 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_47 : alphaPart 201 47 = 5177349611387885325349153 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_48 : alphaPart 201 48 = 4890998214172950854911402 := by
  rw [alpha_special_eq_201]
  decide +kernel
theorem alpha_part_201_49 : alphaPart 201 49 = 5568491370575944065471551 := by
  rw [alpha_special_eq_201]
  decide +kernel

def alphaValues201 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6423150822082740932691930 else (if b < 2 then 5009491730220498220801433 else 4318627071853976817429387)) else (if b < 4 then 5709289137734324880044757 else (if b < 5 then 4588304612167518698863503 else 5243183249496315670839789))) else (if b < 9 then (if b < 7 then 6528356350133881476584683 else (if b < 8 then 5635110781186778760745744 else 5665817408058329171238334)) else (if b < 10 then 6611585818296752712431980 else (if b < 11 then 7280375171997280919062629 else 4985772982679668104345981)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6798792577407276196720474 else (if b < 14 then 5510316178457110054777244 else 4442852645626163873462349)) else (if b < 16 then 6178144366151905448203949 else (if b < 17 then 5836170091274857629806270 else 4156775182663439247136587))) else (if b < 21 then (if b < 19 then 4882302128585571258353514 else (if b < 20 then 5243395082178716605370805 else 5656412239062733154832219)) else (if b < 23 then (if b < 22 then 4559144615209747141735145 else 5389583908368938119720786) else (if b < 24 then 6844103519719412833469289 else 5241212726326011916800444))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6436123689663558122898715 else (if b < 27 then 7062841558227665152434159 else 4054287488207538418718310)) else (if b < 29 then 4530421754264958014873570 else (if b < 30 then 5037636647333129696524396 else 6082606749404735600447235))) else (if b < 34 then (if b < 32 then 5116824936269482461831196 else (if b < 33 then 6320007870614964769140757 else 5263198492981963358328196)) else (if b < 35 then 5315582260145141946345504 else (if b < 36 then 5533093829943551724959010 else 6046345933335706718846713)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6225387596289796759763081 else (if b < 39 then 4682179302144251840179801 else 4963998790642727315030193)) else (if b < 41 then 5793893313564970430742420 else (if b < 42 then 5152618073768000193024206 else 6355391643267043375459716))) else (if b < 46 then (if b < 44 then 7787330986394285816675237 else (if b < 45 then 4812553505151048482152544 else 7045057808102567988280774)) else (if b < 48 then (if b < 47 then 4118312151770403750652688 else 5177349611387885325349153) else (if b < 49 then 4890998214172950854911402 else 5568491370575944065471551))))))

theorem alpha_row_201 : alphaRow 201 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 201 380000000000000000000000000 alphaValues201
  · intro b
    fin_cases b
    · exact alpha_part_201_0
    · exact alpha_part_201_1
    · exact alpha_part_201_2
    · exact alpha_part_201_3
    · exact alpha_part_201_4
    · exact alpha_part_201_5
    · exact alpha_part_201_6
    · exact alpha_part_201_7
    · exact alpha_part_201_8
    · exact alpha_part_201_9
    · exact alpha_part_201_10
    · exact alpha_part_201_11
    · exact alpha_part_201_12
    · exact alpha_part_201_13
    · exact alpha_part_201_14
    · exact alpha_part_201_15
    · exact alpha_part_201_16
    · exact alpha_part_201_17
    · exact alpha_part_201_18
    · exact alpha_part_201_19
    · exact alpha_part_201_20
    · exact alpha_part_201_21
    · exact alpha_part_201_22
    · exact alpha_part_201_23
    · exact alpha_part_201_24
    · exact alpha_part_201_25
    · exact alpha_part_201_26
    · exact alpha_part_201_27
    · exact alpha_part_201_28
    · exact alpha_part_201_29
    · exact alpha_part_201_30
    · exact alpha_part_201_31
    · exact alpha_part_201_32
    · exact alpha_part_201_33
    · exact alpha_part_201_34
    · exact alpha_part_201_35
    · exact alpha_part_201_36
    · exact alpha_part_201_37
    · exact alpha_part_201_38
    · exact alpha_part_201_39
    · exact alpha_part_201_40
    · exact alpha_part_201_41
    · exact alpha_part_201_42
    · exact alpha_part_201_43
    · exact alpha_part_201_44
    · exact alpha_part_201_45
    · exact alpha_part_201_46
    · exact alpha_part_201_47
    · exact alpha_part_201_48
    · exact alpha_part_201_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
