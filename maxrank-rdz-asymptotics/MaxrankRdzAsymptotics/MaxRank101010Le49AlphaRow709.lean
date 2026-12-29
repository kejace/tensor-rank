module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized709 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r7 col / rDen col % 65536) + 1105147265411668397766190 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r17 col / rDen col % 65536) + 1153841344363252048523916 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r27 col / rDen col % 65536) + 1241008883756609164846916 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r37 col / rDen col % 65536) + 1091222846808382814409204 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r47 col / rDen col % 65536) + 1144231929146409133896383 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r57 col / rDen col % 65536) + 1082640141778868005839331 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r67 col / rDen col % 65536) + 1238544953308236228404254 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r77 col / rDen col % 65536) + 1222372833371485009899070 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r87 col / rDen col % 65536) + 1037826180273109141963904 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r97 col / rDen col % 65536) + 1207813038863237381051836 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r107 col / rDen col % 65536) + 1210390372200106527483874 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r117 col / rDen col % 65536) + 1214556817500335230117386 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r127 col / rDen col % 65536) + 1210297230877833670630908 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r137 col / rDen col % 65536) + 1189868598705875364130123 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r147 col / rDen col % 65536) + 1473605342727829031328301 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r157 col / rDen col % 65536) + 1205033048050818866540384 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r167 col / rDen col % 65536) + 1129024859810501440483350 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r177 col / rDen col % 65536) + 1203190924878785176183872 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r187 col / rDen col % 65536) + 1202364964395305719981321 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r197 col / rDen col % 65536) + 1431174582240571341793120 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r207 col / rDen col % 65536) + 1206438284592944541735877 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r217 col / rDen col % 65536) + 1241122433605754259856044 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r227 col / rDen col % 65536) + 1014617289575537290827856 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r237 col / rDen col % 65536) + 877018497535489317787958 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r247 col / rDen col % 65536) + 1356636129759979351480159 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r257 col / rDen col % 65536) + 1217321999559053176312720 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r267 col / rDen col % 65536) + 1230613602538812234280477 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r277 col / rDen col % 65536) + 1253400218393535305425767 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r287 col / rDen col % 65536) + 1203267828710464702517497 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r297 col / rDen col % 65536) + 1222284076066548429371392 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r307 col / rDen col % 65536) + 1423669330486535432385416 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r317 col / rDen col % 65536) + 1056916200139375989248980 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r327 col / rDen col % 65536) + 1307041296164017787965570 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r337 col / rDen col % 65536) + 1079668428507076524998503 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r347 col / rDen col % 65536) + 1283094872945820239847568 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r357 col / rDen col % 65536) + 1275243001650382868766064 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r367 col / rDen col % 65536) + 1239484424611183803964016 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r377 col / rDen col % 65536) + 1204658701796204156171848 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r387 col / rDen col % 65536) + 1334318353954253317646800 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r397 col / rDen col % 65536) + 1161290583374876177747304 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r407 col / rDen col % 65536) + 1186333127423907590839360 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r417 col / rDen col % 65536) + 931824001645827306236975 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r427 col / rDen col % 65536) + 1204524169930990840016551 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r437 col / rDen col % 65536) + 1173350963121381809712979 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r447 col / rDen col % 65536) + 1105439567710245339957472 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r457 col / rDen col % 65536) + 1206359605583489437555532 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r467 col / rDen col % 65536) + 1215707969642593906132944 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r477 col / rDen col % 65536) + 1175875329646131984685451 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r487 col / rDen col % 65536) + 1215859573411694298742108 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177229614894506252111985485 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_709 (col : Nat) : specialized709 col = jrNat 709 col := by
  rfl

def alphaSpecial709 (b : Nat) : Nat :=
  sumNat (fun j => (specialized709 (20*b+j) - if 709 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_709 (b : Nat) : alphaPart 709 b = alphaSpecial709 b := by
  unfold alphaPart alphaSpecial709
  simp only [specialized_correct_709]

theorem alpha_part_709_0 : alphaPart 709 0 = 6457064434125559793606500 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_1 : alphaPart 709 1 = 4441787189715184867083940 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_2 : alphaPart 709 2 = 4642134425872320543806561 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_3 : alphaPart 709 3 = 5315039697387839931388960 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_4 : alphaPart 709 4 = 5093882708255051383311615 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_5 : alphaPart 709 5 = 6312559528890479242360800 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_6 : alphaPart 709 6 = 8038301390021109049293907 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_7 : alphaPart 709 7 = 5712054800015471108798956 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_8 : alphaPart 709 8 = 3899759361512259873408357 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_9 : alphaPart 709 9 = 6126395775379459118081803 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_10 : alphaPart 709 10 = 3750898200894566709003722 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_11 : alphaPart 709 11 = 5138792579939362428570575 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_12 : alphaPart 709 12 = 4909621998559627202031682 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_13 : alphaPart 709 13 = 5326339284384473967771896 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_14 : alphaPart 709 14 = 6611790112860772834012351 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_15 : alphaPart 709 15 = 5238244122050173274578976 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_16 : alphaPart 709 16 = 7042986543592157972819486 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_17 : alphaPart 709 17 = 6663960520412812423373809 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_18 : alphaPart 709 18 = 5138639224908096705631272 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_19 : alphaPart 709 19 = 6858204169066125518297899 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_20 : alphaPart 709 20 = 5886355867744047414252999 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_21 : alphaPart 709 21 = 6977052606975352559916347 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_22 : alphaPart 709 22 = 6681971280734051147372227 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_23 : alphaPart 709 23 = 4993059209478860597928970 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_24 : alphaPart 709 24 = 6045239612966763942282312 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_25 : alphaPart 709 25 = 5285330519779866512329671 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_26 : alphaPart 709 26 = 5861596278908082416062056 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_27 : alphaPart 709 27 = 5692070326631417076346488 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_28 : alphaPart 709 28 = 4908703779272437215370630 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_29 : alphaPart 709 29 = 4727455328478702672563745 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_30 : alphaPart 709 30 = 5259705243245480172650846 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_31 : alphaPart 709 31 = 5989669196444004666899437 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_32 : alphaPart 709 32 = 6321999721465837772815243 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_33 : alphaPart 709 33 = 5806195057328282109999144 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_34 : alphaPart 709 34 = 6355267825627749855439287 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_35 : alphaPart 709 35 = 4438177554619928389476745 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_36 : alphaPart 709 36 = 6172718920918518712034964 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_37 : alphaPart 709 37 = 5587212552627423424603870 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_38 : alphaPart 709 38 = 4666829721873628513320409 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_39 : alphaPart 709 39 = 6063392343139261127991587 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_40 : alphaPart 709 40 = 5316868867822759649345045 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_41 : alphaPart 709 41 = 6778179768614621181907883 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_42 : alphaPart 709 42 = 5656326777901080662705121 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_43 : alphaPart 709 43 = 6175894051712946711307234 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_44 : alphaPart 709 44 = 6112736509518856293965976 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_45 : alphaPart 709 45 = 4335069350367648760789283 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_46 : alphaPart 709 46 = 3586783771945200472742535 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_47 : alphaPart 709 47 = 5177840514586502773927004 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_48 : alphaPart 709 48 = 5093715123150308898033109 := by
  rw [alpha_special_eq_709]
  decide +kernel
theorem alpha_part_709_49 : alphaPart 709 49 = 4833858147313537290144382 := by
  rw [alpha_special_eq_709]
  decide +kernel

def alphaValues709 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6457064434125559793606500 else (if b < 2 then 4441787189715184867083940 else 4642134425872320543806561)) else (if b < 4 then 5315039697387839931388960 else (if b < 5 then 5093882708255051383311615 else 6312559528890479242360800))) else (if b < 9 then (if b < 7 then 8038301390021109049293907 else (if b < 8 then 5712054800015471108798956 else 3899759361512259873408357)) else (if b < 10 then 6126395775379459118081803 else (if b < 11 then 3750898200894566709003722 else 5138792579939362428570575)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4909621998559627202031682 else (if b < 14 then 5326339284384473967771896 else 6611790112860772834012351)) else (if b < 16 then 5238244122050173274578976 else (if b < 17 then 7042986543592157972819486 else 6663960520412812423373809))) else (if b < 21 then (if b < 19 then 5138639224908096705631272 else (if b < 20 then 6858204169066125518297899 else 5886355867744047414252999)) else (if b < 23 then (if b < 22 then 6977052606975352559916347 else 6681971280734051147372227) else (if b < 24 then 4993059209478860597928970 else 6045239612966763942282312))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5285330519779866512329671 else (if b < 27 then 5861596278908082416062056 else 5692070326631417076346488)) else (if b < 29 then 4908703779272437215370630 else (if b < 30 then 4727455328478702672563745 else 5259705243245480172650846))) else (if b < 34 then (if b < 32 then 5989669196444004666899437 else (if b < 33 then 6321999721465837772815243 else 5806195057328282109999144)) else (if b < 35 then 6355267825627749855439287 else (if b < 36 then 4438177554619928389476745 else 6172718920918518712034964)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5587212552627423424603870 else (if b < 39 then 4666829721873628513320409 else 6063392343139261127991587)) else (if b < 41 then 5316868867822759649345045 else (if b < 42 then 6778179768614621181907883 else 5656326777901080662705121))) else (if b < 46 then (if b < 44 then 6175894051712946711307234 else (if b < 45 then 6112736509518856293965976 else 4335069350367648760789283)) else (if b < 48 then (if b < 47 then 3586783771945200472742535 else 5177840514586502773927004) else (if b < 49 then 5093715123150308898033109 else 4833858147313537290144382))))))

theorem alpha_row_709 : alphaRow 709 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 709 380000000000000000000000000 alphaValues709
  · intro b
    fin_cases b
    · exact alpha_part_709_0
    · exact alpha_part_709_1
    · exact alpha_part_709_2
    · exact alpha_part_709_3
    · exact alpha_part_709_4
    · exact alpha_part_709_5
    · exact alpha_part_709_6
    · exact alpha_part_709_7
    · exact alpha_part_709_8
    · exact alpha_part_709_9
    · exact alpha_part_709_10
    · exact alpha_part_709_11
    · exact alpha_part_709_12
    · exact alpha_part_709_13
    · exact alpha_part_709_14
    · exact alpha_part_709_15
    · exact alpha_part_709_16
    · exact alpha_part_709_17
    · exact alpha_part_709_18
    · exact alpha_part_709_19
    · exact alpha_part_709_20
    · exact alpha_part_709_21
    · exact alpha_part_709_22
    · exact alpha_part_709_23
    · exact alpha_part_709_24
    · exact alpha_part_709_25
    · exact alpha_part_709_26
    · exact alpha_part_709_27
    · exact alpha_part_709_28
    · exact alpha_part_709_29
    · exact alpha_part_709_30
    · exact alpha_part_709_31
    · exact alpha_part_709_32
    · exact alpha_part_709_33
    · exact alpha_part_709_34
    · exact alpha_part_709_35
    · exact alpha_part_709_36
    · exact alpha_part_709_37
    · exact alpha_part_709_38
    · exact alpha_part_709_39
    · exact alpha_part_709_40
    · exact alpha_part_709_41
    · exact alpha_part_709_42
    · exact alpha_part_709_43
    · exact alpha_part_709_44
    · exact alpha_part_709_45
    · exact alpha_part_709_46
    · exact alpha_part_709_47
    · exact alpha_part_709_48
    · exact alpha_part_709_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
