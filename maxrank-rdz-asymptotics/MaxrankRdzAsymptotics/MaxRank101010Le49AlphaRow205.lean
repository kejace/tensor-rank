module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized205 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1312144920889693514418026 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r985 col / rDen col % 65536))) + (1196455924013558113859680 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r995 col / rDen col % 65536))) + (1146683618582581307299534 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1005 col / rDen col % 65536))) + (1168615836021307629965314 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1015 col / rDen col % 65536))) + (1400748904378677666265309 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1025 col / rDen col % 65536))) + (1273097789584468121860352 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1035 col / rDen col % 65536))) + (1290377974099839829734118 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1045 col / rDen col % 65536))) + (1193898253980809596042228 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1055 col / rDen col % 65536))) + (1218761944758371980667788 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1065 col / rDen col % 65536))) + (1237499468624335642325515 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1075 col / rDen col % 65536))) + (1223740033273125138393511 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1085 col / rDen col % 65536))) + (1202535411011835699384576 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1095 col / rDen col % 65536))) + (1158987334020322641887021 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1105 col / rDen col % 65536))) + (911233663085135379869120 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1115 col / rDen col % 65536))) + (1228025057425737848782816 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1125 col / rDen col % 65536))) + (1363826955122187749995728 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1135 col / rDen col % 65536))) + (1127948356284214053105266 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1145 col / rDen col % 65536))) + (1135539395026693156801984 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1155 col / rDen col % 65536))) + (1270293108589962338783200 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1165 col / rDen col % 65536))) + (1218568819252306786628716 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1175 col / rDen col % 65536))) + (1219081607703803881434244 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1185 col / rDen col % 65536))) + (1073399520344760831572160 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1195 col / rDen col % 65536))) + (1189977413094423063642242 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1205 col / rDen col % 65536))) + (1234036146042351561423592 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1215 col / rDen col % 65536))) + (1181783579671577992960901 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1225 col / rDen col % 65536))) + (1248131021223461265026562 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1235 col / rDen col % 65536))) + (985813357012917864809610 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1245 col / rDen col % 65536))) + (1195679343727873020070226 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1255 col / rDen col % 65536))) + (1238493497521469159657506 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1265 col / rDen col % 65536))) + (1213070812201291639539120 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1275 col / rDen col % 65536))) + (1218745061006764759057516 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1285 col / rDen col % 65536))) + (1262483727060106513345954 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1295 col / rDen col % 65536))) + (1218459836744693173819008 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1305 col / rDen col % 65536))) + (1190170037274292263465124 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1315 col / rDen col % 65536))) + (1072222786219559141795776 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1325 col / rDen col % 65536))) + (1162595919671609198480304 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1335 col / rDen col % 65536))) + (1193738902570186683944800 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1345 col / rDen col % 65536))) + (1151552698086860686361097 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1355 col / rDen col % 65536))) + (1099291081357917915878887 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1365 col / rDen col % 65536))) + (1220605713578829703803008 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1375 col / rDen col % 65536))) + (1293417085825728073239616 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1385 col / rDen col % 65536))) + (1127026312902723561135088 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1395 col / rDen col % 65536))) + (1020288872644857172678965 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1405 col / rDen col % 65536))) + (1314730960326370165015043 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1415 col / rDen col % 65536))) + (1373904066352643365226074 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1425 col / rDen col % 65536))) + (1368862021313273045570554 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1435 col / rDen col % 65536))) + (1208339534899267611834347 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1445 col / rDen col % 65536))) + (1474643227910907155090440 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1455 col / rDen col % 65536))) + (1067162619154409878772376 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177704012185145307401438996 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_205 (col : Nat) : specialized205 col = jrNat 205 col := by
  rfl

def alphaSpecial205 (b : Nat) : Nat :=
  sumNat (fun j => (specialized205 (20*b+j) - if 205 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_205 (b : Nat) : alphaPart 205 b = alphaSpecial205 b := by
  unfold alphaPart alphaSpecial205
  simp only [specialized_correct_205]

theorem alpha_part_205_0 : alphaPart 205 0 = 7437185448300517744112666 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_1 : alphaPart 205 1 = 7382513845710039703027948 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_2 : alphaPart 205 2 = 8191523313915987031305806 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_3 : alphaPart 205 3 = 6034853028504800830555060 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_4 : alphaPart 205 4 = 6415149782451178617924307 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_5 : alphaPart 205 5 = 6511143267981167541912222 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_6 : alphaPart 205 6 = 5334064462968249895353002 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_7 : alphaPart 205 7 = 8395211025739364164151280 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_8 : alphaPart 205 8 = 7795366354977800789627214 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_9 : alphaPart 205 9 = 8200855313999530105317798 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_10 : alphaPart 205 10 = 6448898402640196361699973 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_11 : alphaPart 205 11 = 6782123978195137335205920 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_12 : alphaPart 205 12 = 5051164193585473775706671 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_13 : alphaPart 205 13 = 6431976012053680144865105 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_14 : alphaPart 205 14 = 6587645303242118227303717 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_15 : alphaPart 205 15 = 4495385899942235485198578 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_16 : alphaPart 205 16 = 4674121022018472240851386 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_17 : alphaPart 205 17 = 5781818342146655941124173 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_18 : alphaPart 205 18 = 5271838889813603108777838 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_19 : alphaPart 205 19 = 5058426199063802953990412 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_20 : alphaPart 205 20 = 5631287660372583939786105 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_21 : alphaPart 205 21 = 6875259100978087786172003 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_22 : alphaPart 205 22 = 6210865397989782132063970 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_23 : alphaPart 205 23 = 6303052256593662474521203 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_24 : alphaPart 205 24 = 5523475053138098161644014 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_25 : alphaPart 205 25 = 6323935205150580250725284 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_26 : alphaPart 205 26 = 7045843630490408476030161 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_27 : alphaPart 205 27 = 7494644010200238231249953 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_28 : alphaPart 205 28 = 5096586003601751034277157 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_29 : alphaPart 205 29 = 7394115964126313025484359 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_30 : alphaPart 205 30 = 4751978220832568663612041 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_31 : alphaPart 205 31 = 6032225839491729778880819 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_32 : alphaPart 205 32 = 6125007860915293517780158 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_33 : alphaPart 205 33 = 5804216020038116891698465 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_34 : alphaPart 205 34 = 6709636283758661351597528 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_35 : alphaPart 205 35 = 5621096636561189520458526 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_36 : alphaPart 205 36 = 6181883767463722850777621 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_37 : alphaPart 205 37 = 5915030779935384163742496 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_38 : alphaPart 205 38 = 5802672244892857066693411 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_39 : alphaPart 205 39 = 6119054341626138667916943 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_40 : alphaPart 205 40 = 5433273363697405903401559 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_41 : alphaPart 205 41 = 7298040120882159330722039 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_42 : alphaPart 205 42 = 6329539087403848032163571 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_43 : alphaPart 205 43 = 6164696800373028078398360 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_44 : alphaPart 205 44 = 7089181253053979319380529 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_45 : alphaPart 205 45 = 6572265822600817189716133 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_46 : alphaPart 205 46 = 8257705859261339930190014 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_47 : alphaPart 205 47 = 5393119229604083389781781 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_48 : alphaPart 205 48 = 6996746828530365070011083 := by
  rw [alpha_special_eq_205]
  decide +kernel
theorem alpha_part_205_49 : alphaPart 205 49 = 6180177900428761676367356 := by
  rw [alpha_special_eq_205]
  decide +kernel

def alphaValues205 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7437185448300517744112666 else (if b < 2 then 7382513845710039703027948 else 8191523313915987031305806)) else (if b < 4 then 6034853028504800830555060 else (if b < 5 then 6415149782451178617924307 else 6511143267981167541912222))) else (if b < 9 then (if b < 7 then 5334064462968249895353002 else (if b < 8 then 8395211025739364164151280 else 7795366354977800789627214)) else (if b < 10 then 8200855313999530105317798 else (if b < 11 then 6448898402640196361699973 else 6782123978195137335205920)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5051164193585473775706671 else (if b < 14 then 6431976012053680144865105 else 6587645303242118227303717)) else (if b < 16 then 4495385899942235485198578 else (if b < 17 then 4674121022018472240851386 else 5781818342146655941124173))) else (if b < 21 then (if b < 19 then 5271838889813603108777838 else (if b < 20 then 5058426199063802953990412 else 5631287660372583939786105)) else (if b < 23 then (if b < 22 then 6875259100978087786172003 else 6210865397989782132063970) else (if b < 24 then 6303052256593662474521203 else 5523475053138098161644014))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6323935205150580250725284 else (if b < 27 then 7045843630490408476030161 else 7494644010200238231249953)) else (if b < 29 then 5096586003601751034277157 else (if b < 30 then 7394115964126313025484359 else 4751978220832568663612041))) else (if b < 34 then (if b < 32 then 6032225839491729778880819 else (if b < 33 then 6125007860915293517780158 else 5804216020038116891698465)) else (if b < 35 then 6709636283758661351597528 else (if b < 36 then 5621096636561189520458526 else 6181883767463722850777621)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5915030779935384163742496 else (if b < 39 then 5802672244892857066693411 else 6119054341626138667916943)) else (if b < 41 then 5433273363697405903401559 else (if b < 42 then 7298040120882159330722039 else 6329539087403848032163571))) else (if b < 46 then (if b < 44 then 6164696800373028078398360 else (if b < 45 then 7089181253053979319380529 else 6572265822600817189716133)) else (if b < 48 then (if b < 47 then 8257705859261339930190014 else 5393119229604083389781781) else (if b < 49 then 6996746828530365070011083 else 6180177900428761676367356))))))

theorem alpha_row_205 : alphaRow 205 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 205 380000000000000000000000000 alphaValues205
  · intro b
    fin_cases b
    · exact alpha_part_205_0
    · exact alpha_part_205_1
    · exact alpha_part_205_2
    · exact alpha_part_205_3
    · exact alpha_part_205_4
    · exact alpha_part_205_5
    · exact alpha_part_205_6
    · exact alpha_part_205_7
    · exact alpha_part_205_8
    · exact alpha_part_205_9
    · exact alpha_part_205_10
    · exact alpha_part_205_11
    · exact alpha_part_205_12
    · exact alpha_part_205_13
    · exact alpha_part_205_14
    · exact alpha_part_205_15
    · exact alpha_part_205_16
    · exact alpha_part_205_17
    · exact alpha_part_205_18
    · exact alpha_part_205_19
    · exact alpha_part_205_20
    · exact alpha_part_205_21
    · exact alpha_part_205_22
    · exact alpha_part_205_23
    · exact alpha_part_205_24
    · exact alpha_part_205_25
    · exact alpha_part_205_26
    · exact alpha_part_205_27
    · exact alpha_part_205_28
    · exact alpha_part_205_29
    · exact alpha_part_205_30
    · exact alpha_part_205_31
    · exact alpha_part_205_32
    · exact alpha_part_205_33
    · exact alpha_part_205_34
    · exact alpha_part_205_35
    · exact alpha_part_205_36
    · exact alpha_part_205_37
    · exact alpha_part_205_38
    · exact alpha_part_205_39
    · exact alpha_part_205_40
    · exact alpha_part_205_41
    · exact alpha_part_205_42
    · exact alpha_part_205_43
    · exact alpha_part_205_44
    · exact alpha_part_205_45
    · exact alpha_part_205_46
    · exact alpha_part_205_47
    · exact alpha_part_205_48
    · exact alpha_part_205_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
