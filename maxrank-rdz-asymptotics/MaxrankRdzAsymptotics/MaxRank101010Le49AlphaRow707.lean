module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized707 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r7 col / rDen col % 65536) + 1292439078789121959141064 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r17 col / rDen col % 65536) + 1194751977319509703874028 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r27 col / rDen col % 65536) + 1130191453979620930364996 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r37 col / rDen col % 65536) + 1213541093951849617609424 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r47 col / rDen col % 65536) + 1135550484594492850086380 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r57 col / rDen col % 65536) + 1159191287117446967569516 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r67 col / rDen col % 65536) + 1026280952735723048860651 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r77 col / rDen col % 65536) + 1239997225975091858573646 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r87 col / rDen col % 65536) + 1242189076130440199938736 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r97 col / rDen col % 65536) + 1209126526366715578138834 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r107 col / rDen col % 65536) + 1215267227397329429760385 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r117 col / rDen col % 65536) + 1240450781630751160061678 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r127 col / rDen col % 65536) + 1207213095549207447518584 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r137 col / rDen col % 65536) + 1183527277784534643078258 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r147 col / rDen col % 65536) + 1659328488218396247939281 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r157 col / rDen col % 65536) + 1201365439846407767474370 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r167 col / rDen col % 65536) + 1157053821554918487259232 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r177 col / rDen col % 65536) + 1214280284422212001869244 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r187 col / rDen col % 65536) + 1442205270055540227179902 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r197 col / rDen col % 65536) + 1058817586521273482434192 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r207 col / rDen col % 65536) + 1202786473871180836525172 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r217 col / rDen col % 65536) + 1121276342235415342738928 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r227 col / rDen col % 65536) + 1181816236243188220619616 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r237 col / rDen col % 65536) + 755326342155719871957067 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r247 col / rDen col % 65536) + 1375328270926524551453933 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r257 col / rDen col % 65536) + 1218804559614748205576344 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r267 col / rDen col % 65536) + 1218502342786432054535680 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r277 col / rDen col % 65536) + 1178356118604950046586309 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r287 col / rDen col % 65536) + 1210429577626214106894937 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r297 col / rDen col % 65536) + 1257525697648304931911680 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r307 col / rDen col % 65536) + 1148946894545419356960816 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r317 col / rDen col % 65536) + 1214565420294518278352818 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r327 col / rDen col % 65536) + 1144893621147814580974601 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r337 col / rDen col % 65536) + 1258015384908026198833558 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r347 col / rDen col % 65536) + 1212545144458053204715440 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r357 col / rDen col % 65536) + 1175605025164145254075008 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r367 col / rDen col % 65536) + 1277399076055400650661946 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r377 col / rDen col % 65536) + 1375243676460499223035444 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r387 col / rDen col % 65536) + 1150501538950229304083576 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r397 col / rDen col % 65536) + 1246277980453982860680790 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r407 col / rDen col % 65536) + 1281010050840165480728704 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r417 col / rDen col % 65536) + 1086742823656437052731851 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r427 col / rDen col % 65536) + 1262463727342494001281124 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r437 col / rDen col % 65536) + 1243673949796978641832485 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r447 col / rDen col % 65536) + 1115403065804931984631759 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r457 col / rDen col % 65536) + 1206672988506423979154946 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r467 col / rDen col % 65536) + 1224388731832334307456314 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r477 col / rDen col % 65536) + 1269795008144292057080522 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r487 col / rDen col % 65536) + 1301935978468684282297036 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 179465020420850037554499140 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_707 (col : Nat) : specialized707 col = jrNat 707 col := by
  rfl

def alphaSpecial707 (b : Nat) : Nat :=
  sumNat (fun j => (specialized707 (20*b+j) - if 707 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_707 (b : Nat) : alphaPart 707 b = alphaSpecial707 b := by
  unfold alphaPart alphaSpecial707
  simp only [specialized_correct_707]

theorem alpha_part_707_0 : alphaPart 707 0 = 7720083117862475492659021 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_1 : alphaPart 707 1 = 6215814358921456005756778 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_2 : alphaPart 707 2 = 5392007820649207651472192 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_3 : alphaPart 707 3 = 5914713634272163807098744 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_4 : alphaPart 707 4 = 6736262669562303207301476 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_5 : alphaPart 707 5 = 5254946473963330322637302 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_6 : alphaPart 707 6 = 7488945716148998210424483 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_7 : alphaPart 707 7 = 4948053541912276898053255 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_8 : alphaPart 707 8 = 6653264589012001929678600 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_9 : alphaPart 707 9 = 6457073084902808130091531 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_10 : alphaPart 707 10 = 6039411696759280682865228 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_11 : alphaPart 707 11 = 5853615646020515589594741 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_12 : alphaPart 707 12 = 5419959188248599526865687 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_13 : alphaPart 707 13 = 5557868996512058351334520 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_14 : alphaPart 707 14 = 6201048743129379130136190 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_15 : alphaPart 707 15 = 4645887726422617789383305 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_16 : alphaPart 707 16 = 5894065041828059315565201 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_17 : alphaPart 707 17 = 7020613601140969369492280 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_18 : alphaPart 707 18 = 5907136172067108094725885 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_19 : alphaPart 707 19 = 5614055673537952551811544 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_20 : alphaPart 707 20 = 6071045348307028530628003 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_21 : alphaPart 707 21 = 6184472473515224554959303 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_22 : alphaPart 707 22 = 5600201655519874988756447 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_23 : alphaPart 707 23 = 7455580415402490509537564 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_24 : alphaPart 707 24 = 6117895562081731645703345 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_25 : alphaPart 707 25 = 6164979811219009285650209 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_26 : alphaPart 707 26 = 7058079578359854372352954 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_27 : alphaPart 707 27 = 7370210188393941280817706 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_28 : alphaPart 707 28 = 4797060090743945890116574 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_29 : alphaPart 707 29 = 3745159762641999834474026 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_30 : alphaPart 707 30 = 6854930455597765823248686 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_31 : alphaPart 707 31 = 4476722379215006505603432 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_32 : alphaPart 707 32 = 4758604298974581270611472 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_33 : alphaPart 707 33 = 5273402856395011056119916 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_34 : alphaPart 707 34 = 5986295332379766663283695 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_35 : alphaPart 707 35 = 4898923129647872571535762 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_36 : alphaPart 707 36 = 6753345267984156612385689 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_37 : alphaPart 707 37 = 5438291628209158495086514 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_38 : alphaPart 707 38 = 6036937289102021214618009 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_39 : alphaPart 707 39 = 6181538602010894091956630 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_40 : alphaPart 707 40 = 5904748752328163904462590 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_41 : alphaPart 707 41 = 6021876412691345664084887 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_42 : alphaPart 707 42 = 5802981501666488289823400 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_43 : alphaPart 707 43 = 5657287308084473422709374 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_44 : alphaPart 707 44 = 6025859330361667635955927 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_45 : alphaPart 707 45 = 4647591498340080579537811 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_46 : alphaPart 707 46 = 5918712003931327684042884 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_47 : alphaPart 707 47 = 6084506958765017024589120 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_48 : alphaPart 707 48 = 6556051944568904271810043 := by
  rw [alpha_special_eq_707]
  decide +kernel
theorem alpha_part_707_49 : alphaPart 707 49 = 4199043414944340457559580 := by
  rw [alpha_special_eq_707]
  decide +kernel

def alphaValues707 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7720083117862475492659021 else (if b < 2 then 6215814358921456005756778 else 5392007820649207651472192)) else (if b < 4 then 5914713634272163807098744 else (if b < 5 then 6736262669562303207301476 else 5254946473963330322637302))) else (if b < 9 then (if b < 7 then 7488945716148998210424483 else (if b < 8 then 4948053541912276898053255 else 6653264589012001929678600)) else (if b < 10 then 6457073084902808130091531 else (if b < 11 then 6039411696759280682865228 else 5853615646020515589594741)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5419959188248599526865687 else (if b < 14 then 5557868996512058351334520 else 6201048743129379130136190)) else (if b < 16 then 4645887726422617789383305 else (if b < 17 then 5894065041828059315565201 else 7020613601140969369492280))) else (if b < 21 then (if b < 19 then 5907136172067108094725885 else (if b < 20 then 5614055673537952551811544 else 6071045348307028530628003)) else (if b < 23 then (if b < 22 then 6184472473515224554959303 else 5600201655519874988756447) else (if b < 24 then 7455580415402490509537564 else 6117895562081731645703345))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6164979811219009285650209 else (if b < 27 then 7058079578359854372352954 else 7370210188393941280817706)) else (if b < 29 then 4797060090743945890116574 else (if b < 30 then 3745159762641999834474026 else 6854930455597765823248686))) else (if b < 34 then (if b < 32 then 4476722379215006505603432 else (if b < 33 then 4758604298974581270611472 else 5273402856395011056119916)) else (if b < 35 then 5986295332379766663283695 else (if b < 36 then 4898923129647872571535762 else 6753345267984156612385689)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5438291628209158495086514 else (if b < 39 then 6036937289102021214618009 else 6181538602010894091956630)) else (if b < 41 then 5904748752328163904462590 else (if b < 42 then 6021876412691345664084887 else 5802981501666488289823400))) else (if b < 46 then (if b < 44 then 5657287308084473422709374 else (if b < 45 then 6025859330361667635955927 else 4647591498340080579537811)) else (if b < 48 then (if b < 47 then 5918712003931327684042884 else 6084506958765017024589120) else (if b < 49 then 6556051944568904271810043 else 4199043414944340457559580))))))

theorem alpha_row_707 : alphaRow 707 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 707 380000000000000000000000000 alphaValues707
  · intro b
    fin_cases b
    · exact alpha_part_707_0
    · exact alpha_part_707_1
    · exact alpha_part_707_2
    · exact alpha_part_707_3
    · exact alpha_part_707_4
    · exact alpha_part_707_5
    · exact alpha_part_707_6
    · exact alpha_part_707_7
    · exact alpha_part_707_8
    · exact alpha_part_707_9
    · exact alpha_part_707_10
    · exact alpha_part_707_11
    · exact alpha_part_707_12
    · exact alpha_part_707_13
    · exact alpha_part_707_14
    · exact alpha_part_707_15
    · exact alpha_part_707_16
    · exact alpha_part_707_17
    · exact alpha_part_707_18
    · exact alpha_part_707_19
    · exact alpha_part_707_20
    · exact alpha_part_707_21
    · exact alpha_part_707_22
    · exact alpha_part_707_23
    · exact alpha_part_707_24
    · exact alpha_part_707_25
    · exact alpha_part_707_26
    · exact alpha_part_707_27
    · exact alpha_part_707_28
    · exact alpha_part_707_29
    · exact alpha_part_707_30
    · exact alpha_part_707_31
    · exact alpha_part_707_32
    · exact alpha_part_707_33
    · exact alpha_part_707_34
    · exact alpha_part_707_35
    · exact alpha_part_707_36
    · exact alpha_part_707_37
    · exact alpha_part_707_38
    · exact alpha_part_707_39
    · exact alpha_part_707_40
    · exact alpha_part_707_41
    · exact alpha_part_707_42
    · exact alpha_part_707_43
    · exact alpha_part_707_44
    · exact alpha_part_707_45
    · exact alpha_part_707_46
    · exact alpha_part_707_47
    · exact alpha_part_707_48
    · exact alpha_part_707_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
