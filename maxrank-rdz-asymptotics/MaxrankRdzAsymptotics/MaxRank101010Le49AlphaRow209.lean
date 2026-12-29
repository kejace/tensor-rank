module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized209 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 176101411453990949295460450 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_209 (col : Nat) : specialized209 col = jrNat 209 col := by
  rfl

def alphaSpecial209 (b : Nat) : Nat :=
  sumNat (fun j => (specialized209 (20*b+j) - if 209 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_209 (b : Nat) : alphaPart 209 b = alphaSpecial209 b := by
  unfold alphaPart alphaSpecial209
  simp only [specialized_correct_209]

theorem alpha_part_209_0 : alphaPart 209 0 = 4999142322311480021808451 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_1 : alphaPart 209 1 = 6080663898142047913547977 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_2 : alphaPart 209 2 = 4910449320303551042480403 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_3 : alphaPart 209 3 = 5586886464758952769114695 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_4 : alphaPart 209 4 = 5905379456156913260797137 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_5 : alphaPart 209 5 = 5521087326196846086216204 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_6 : alphaPart 209 6 = 3900668582691512096980887 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_7 : alphaPart 209 7 = 4888690479003621948810221 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_8 : alphaPart 209 8 = 4944370522114950655627883 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_9 : alphaPart 209 9 = 6684578521274987747324625 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_10 : alphaPart 209 10 = 4050779292767396131363400 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_11 : alphaPart 209 11 = 5832771657249426044395657 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_12 : alphaPart 209 12 = 5036158906728568375015070 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_13 : alphaPart 209 13 = 4573268322418029842592160 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_14 : alphaPart 209 14 = 4849179537487200328940625 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_15 : alphaPart 209 15 = 6277697635850045548583634 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_16 : alphaPart 209 16 = 5709750746739672705693642 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_17 : alphaPart 209 17 = 5160402951393715176555885 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_18 : alphaPart 209 18 = 6246320602022032822848020 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_19 : alphaPart 209 19 = 4726950373443191320198581 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_20 : alphaPart 209 20 = 4194405918916244352918173 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_21 : alphaPart 209 21 = 5669160864011947246126702 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_22 : alphaPart 209 22 = 4916884269237424448884960 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_23 : alphaPart 209 23 = 6420301500544238905942745 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_24 : alphaPart 209 24 = 4817133402692639410944615 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_25 : alphaPart 209 25 = 5964054415205085043641579 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_26 : alphaPart 209 26 = 7102384846769330618625042 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_27 : alphaPart 209 27 = 5154260108604783234849810 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_28 : alphaPart 209 28 = 3723910971661659139273992 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_29 : alphaPart 209 29 = 5657347968652708552855212 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_30 : alphaPart 209 30 = 6060067509083745282289863 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_31 : alphaPart 209 31 = 7431888218867131755206803 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_32 : alphaPart 209 32 = 4000582908397232340931225 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_33 : alphaPart 209 33 = 4772094925365842662382331 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_34 : alphaPart 209 34 = 5034400575413391675765048 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_35 : alphaPart 209 35 = 5665966631276174235006735 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_36 : alphaPart 209 36 = 7385033206015507593214382 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_37 : alphaPart 209 37 = 5446427062427260769914601 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_38 : alphaPart 209 38 = 5961757740220832340659628 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_39 : alphaPart 209 39 = 5862295806159087288460762 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_40 : alphaPart 209 40 = 4315337928442253507088834 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_41 : alphaPart 209 41 = 8512097384279791371230983 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_42 : alphaPart 209 42 = 6334090215543981591058339 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_43 : alphaPart 209 43 = 5839948748901890606595429 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_44 : alphaPart 209 44 = 6202003349656768840784695 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_45 : alphaPart 209 45 = 4143747071576957467623957 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_46 : alphaPart 209 46 = 5585132644333011349532441 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_47 : alphaPart 209 47 = 5106102742452217687158218 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_48 : alphaPart 209 48 = 5472873415914175325407928 := by
  rw [alpha_special_eq_209]
  decide +kernel
theorem alpha_part_209_49 : alphaPart 209 49 = 4574407815332460795421008 := by
  rw [alpha_special_eq_209]
  decide +kernel

def alphaValues209 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4999142322311480021808451 else (if b < 2 then 6080663898142047913547977 else 4910449320303551042480403)) else (if b < 4 then 5586886464758952769114695 else (if b < 5 then 5905379456156913260797137 else 5521087326196846086216204))) else (if b < 9 then (if b < 7 then 3900668582691512096980887 else (if b < 8 then 4888690479003621948810221 else 4944370522114950655627883)) else (if b < 10 then 6684578521274987747324625 else (if b < 11 then 4050779292767396131363400 else 5832771657249426044395657)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5036158906728568375015070 else (if b < 14 then 4573268322418029842592160 else 4849179537487200328940625)) else (if b < 16 then 6277697635850045548583634 else (if b < 17 then 5709750746739672705693642 else 5160402951393715176555885))) else (if b < 21 then (if b < 19 then 6246320602022032822848020 else (if b < 20 then 4726950373443191320198581 else 4194405918916244352918173)) else (if b < 23 then (if b < 22 then 5669160864011947246126702 else 4916884269237424448884960) else (if b < 24 then 6420301500544238905942745 else 4817133402692639410944615))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5964054415205085043641579 else (if b < 27 then 7102384846769330618625042 else 5154260108604783234849810)) else (if b < 29 then 3723910971661659139273992 else (if b < 30 then 5657347968652708552855212 else 6060067509083745282289863))) else (if b < 34 then (if b < 32 then 7431888218867131755206803 else (if b < 33 then 4000582908397232340931225 else 4772094925365842662382331)) else (if b < 35 then 5034400575413391675765048 else (if b < 36 then 5665966631276174235006735 else 7385033206015507593214382)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5446427062427260769914601 else (if b < 39 then 5961757740220832340659628 else 5862295806159087288460762)) else (if b < 41 then 4315337928442253507088834 else (if b < 42 then 8512097384279791371230983 else 6334090215543981591058339))) else (if b < 46 then (if b < 44 then 5839948748901890606595429 else (if b < 45 then 6202003349656768840784695 else 4143747071576957467623957)) else (if b < 48 then (if b < 47 then 5585132644333011349532441 else 5106102742452217687158218) else (if b < 49 then 5472873415914175325407928 else 4574407815332460795421008))))))

theorem alpha_row_209 : alphaRow 209 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 209 380000000000000000000000000 alphaValues209
  · intro b
    fin_cases b
    · exact alpha_part_209_0
    · exact alpha_part_209_1
    · exact alpha_part_209_2
    · exact alpha_part_209_3
    · exact alpha_part_209_4
    · exact alpha_part_209_5
    · exact alpha_part_209_6
    · exact alpha_part_209_7
    · exact alpha_part_209_8
    · exact alpha_part_209_9
    · exact alpha_part_209_10
    · exact alpha_part_209_11
    · exact alpha_part_209_12
    · exact alpha_part_209_13
    · exact alpha_part_209_14
    · exact alpha_part_209_15
    · exact alpha_part_209_16
    · exact alpha_part_209_17
    · exact alpha_part_209_18
    · exact alpha_part_209_19
    · exact alpha_part_209_20
    · exact alpha_part_209_21
    · exact alpha_part_209_22
    · exact alpha_part_209_23
    · exact alpha_part_209_24
    · exact alpha_part_209_25
    · exact alpha_part_209_26
    · exact alpha_part_209_27
    · exact alpha_part_209_28
    · exact alpha_part_209_29
    · exact alpha_part_209_30
    · exact alpha_part_209_31
    · exact alpha_part_209_32
    · exact alpha_part_209_33
    · exact alpha_part_209_34
    · exact alpha_part_209_35
    · exact alpha_part_209_36
    · exact alpha_part_209_37
    · exact alpha_part_209_38
    · exact alpha_part_209_39
    · exact alpha_part_209_40
    · exact alpha_part_209_41
    · exact alpha_part_209_42
    · exact alpha_part_209_43
    · exact alpha_part_209_44
    · exact alpha_part_209_45
    · exact alpha_part_209_46
    · exact alpha_part_209_47
    · exact alpha_part_209_48
    · exact alpha_part_209_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
