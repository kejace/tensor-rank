module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized109 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 176916876799445529757541854 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_109 (col : Nat) : specialized109 col = jrNat 109 col := by
  rfl

def alphaSpecial109 (b : Nat) : Nat :=
  sumNat (fun j => (specialized109 (20*b+j) - if 109 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_109 (b : Nat) : alphaPart 109 b = alphaSpecial109 b := by
  unfold alphaPart alphaSpecial109
  simp only [specialized_correct_109]

theorem alpha_part_109_0 : alphaPart 109 0 = 6341856547294160232517015 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_1 : alphaPart 109 1 = 5502943817334520296143840 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_2 : alphaPart 109 2 = 4747708215876180584920467 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_3 : alphaPart 109 3 = 5843327023289568247607075 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_4 : alphaPart 109 4 = 6168910354806076308984701 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_5 : alphaPart 109 5 = 6320371888413001645193914 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_6 : alphaPart 109 6 = 4766877326427960753999429 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_7 : alphaPart 109 7 = 4736440081272728671884328 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_8 : alphaPart 109 8 = 6529859034256106048769605 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_9 : alphaPart 109 9 = 5981327036766184440207620 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_10 : alphaPart 109 10 = 5321999685304517711304594 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_11 : alphaPart 109 11 = 4643518679086712890703963 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_12 : alphaPart 109 12 = 8058389355890668023780184 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_13 : alphaPart 109 13 = 4743994070890991925507314 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_14 : alphaPart 109 14 = 6651113628569082676699822 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_15 : alphaPart 109 15 = 7177491061778608656044006 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_16 : alphaPart 109 16 = 4307572708831247832609570 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_17 : alphaPart 109 17 = 5231474835737179124439560 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_18 : alphaPart 109 18 = 4005198041520624561236446 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_19 : alphaPart 109 19 = 4694578295727243687331067 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_20 : alphaPart 109 20 = 6615151530052978028510491 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_21 : alphaPart 109 21 = 7121436477424468254370187 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_22 : alphaPart 109 22 = 5048165364647980844601096 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_23 : alphaPart 109 23 = 5290483576476150164705802 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_24 : alphaPart 109 24 = 6394703123974128939615059 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_25 : alphaPart 109 25 = 5788303383356774695974530 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_26 : alphaPart 109 26 = 7921080537634178579731248 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_27 : alphaPart 109 27 = 3988149266202755000787605 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_28 : alphaPart 109 28 = 6478109500000916625086618 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_29 : alphaPart 109 29 = 5194986981632706872347395 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_30 : alphaPart 109 30 = 8440834413517640520409526 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_31 : alphaPart 109 31 = 4809085963129622445111518 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_32 : alphaPart 109 32 = 5259832405762727248678180 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_33 : alphaPart 109 33 = 8410483655298203814159829 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_34 : alphaPart 109 34 = 5878778062948223769208088 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_35 : alphaPart 109 35 = 6319035560253076831227958 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_36 : alphaPart 109 36 = 8793360475803884800606766 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_37 : alphaPart 109 37 = 5321988292182640062753419 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_38 : alphaPart 109 38 = 5575966932398612240173018 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_39 : alphaPart 109 39 = 6663857649997091703461083 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_40 : alphaPart 109 40 = 7028216671388767198388454 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_41 : alphaPart 109 41 = 5413058008634713456245345 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_42 : alphaPart 109 42 = 5054215293553217735412372 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_43 : alphaPart 109 43 = 3843697307472810162353863 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_44 : alphaPart 109 44 = 7792768545963578894656438 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_45 : alphaPart 109 45 = 5973764144957814624260442 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_46 : alphaPart 109 46 = 5280196559855442746113807 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_47 : alphaPart 109 47 = 4915575142544716944963562 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_48 : alphaPart 109 48 = 5346077849309335456070881 := by
  rw [alpha_special_eq_109]
  decide +kernel
theorem alpha_part_109_49 : alphaPart 109 49 = 6039919014461634920803488 := by
  rw [alpha_special_eq_109]
  decide +kernel

def alphaValues109 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6341856547294160232517015 else (if b < 2 then 5502943817334520296143840 else 4747708215876180584920467)) else (if b < 4 then 5843327023289568247607075 else (if b < 5 then 6168910354806076308984701 else 6320371888413001645193914))) else (if b < 9 then (if b < 7 then 4766877326427960753999429 else (if b < 8 then 4736440081272728671884328 else 6529859034256106048769605)) else (if b < 10 then 5981327036766184440207620 else (if b < 11 then 5321999685304517711304594 else 4643518679086712890703963)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8058389355890668023780184 else (if b < 14 then 4743994070890991925507314 else 6651113628569082676699822)) else (if b < 16 then 7177491061778608656044006 else (if b < 17 then 4307572708831247832609570 else 5231474835737179124439560))) else (if b < 21 then (if b < 19 then 4005198041520624561236446 else (if b < 20 then 4694578295727243687331067 else 6615151530052978028510491)) else (if b < 23 then (if b < 22 then 7121436477424468254370187 else 5048165364647980844601096) else (if b < 24 then 5290483576476150164705802 else 6394703123974128939615059))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5788303383356774695974530 else (if b < 27 then 7921080537634178579731248 else 3988149266202755000787605)) else (if b < 29 then 6478109500000916625086618 else (if b < 30 then 5194986981632706872347395 else 8440834413517640520409526))) else (if b < 34 then (if b < 32 then 4809085963129622445111518 else (if b < 33 then 5259832405762727248678180 else 8410483655298203814159829)) else (if b < 35 then 5878778062948223769208088 else (if b < 36 then 6319035560253076831227958 else 8793360475803884800606766)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5321988292182640062753419 else (if b < 39 then 5575966932398612240173018 else 6663857649997091703461083)) else (if b < 41 then 7028216671388767198388454 else (if b < 42 then 5413058008634713456245345 else 5054215293553217735412372))) else (if b < 46 then (if b < 44 then 3843697307472810162353863 else (if b < 45 then 7792768545963578894656438 else 5973764144957814624260442)) else (if b < 48 then (if b < 47 then 5280196559855442746113807 else 4915575142544716944963562) else (if b < 49 then 5346077849309335456070881 else 6039919014461634920803488))))))

theorem alpha_row_109 : alphaRow 109 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 109 380000000000000000000000000 alphaValues109
  · intro b
    fin_cases b
    · exact alpha_part_109_0
    · exact alpha_part_109_1
    · exact alpha_part_109_2
    · exact alpha_part_109_3
    · exact alpha_part_109_4
    · exact alpha_part_109_5
    · exact alpha_part_109_6
    · exact alpha_part_109_7
    · exact alpha_part_109_8
    · exact alpha_part_109_9
    · exact alpha_part_109_10
    · exact alpha_part_109_11
    · exact alpha_part_109_12
    · exact alpha_part_109_13
    · exact alpha_part_109_14
    · exact alpha_part_109_15
    · exact alpha_part_109_16
    · exact alpha_part_109_17
    · exact alpha_part_109_18
    · exact alpha_part_109_19
    · exact alpha_part_109_20
    · exact alpha_part_109_21
    · exact alpha_part_109_22
    · exact alpha_part_109_23
    · exact alpha_part_109_24
    · exact alpha_part_109_25
    · exact alpha_part_109_26
    · exact alpha_part_109_27
    · exact alpha_part_109_28
    · exact alpha_part_109_29
    · exact alpha_part_109_30
    · exact alpha_part_109_31
    · exact alpha_part_109_32
    · exact alpha_part_109_33
    · exact alpha_part_109_34
    · exact alpha_part_109_35
    · exact alpha_part_109_36
    · exact alpha_part_109_37
    · exact alpha_part_109_38
    · exact alpha_part_109_39
    · exact alpha_part_109_40
    · exact alpha_part_109_41
    · exact alpha_part_109_42
    · exact alpha_part_109_43
    · exact alpha_part_109_44
    · exact alpha_part_109_45
    · exact alpha_part_109_46
    · exact alpha_part_109_47
    · exact alpha_part_109_48
    · exact alpha_part_109_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
