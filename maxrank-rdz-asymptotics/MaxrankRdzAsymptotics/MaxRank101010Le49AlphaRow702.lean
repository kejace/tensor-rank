module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized702 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r7 col / rDen col % 65536) + 1289742754490434434092230 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r17 col / rDen col % 65536) + 1150172004214148253514446 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r27 col / rDen col % 65536) + 1115311881797341111722068 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r37 col / rDen col % 65536) + 1219203403252092196534104 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r47 col / rDen col % 65536) + 1317151975578572611113934 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r57 col / rDen col % 65536) + 1104560122335359331244956 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r67 col / rDen col % 65536) + 1297995081366691513035862 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r77 col / rDen col % 65536) + 1180851931204857656837504 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r87 col / rDen col % 65536) + 1297745978239633921067552 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r97 col / rDen col % 65536) + 1202771075185853894256514 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r107 col / rDen col % 65536) + 1218883865525931071410024 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r117 col / rDen col % 65536) + 1223265143710520152563250 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r127 col / rDen col % 65536) + 1207088094004305347024750 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r137 col / rDen col % 65536) + 1254746659326409153609052 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r147 col / rDen col % 65536) + 830027549963049832850556 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r157 col / rDen col % 65536) + 1214786116930901086979390 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r167 col / rDen col % 65536) + 1189099051073383496089409 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r177 col / rDen col % 65536) + 1220559565544277614152304 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r187 col / rDen col % 65536) + 1276478887209676341564811 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r197 col / rDen col % 65536) + 1288590456474231682492816 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r207 col / rDen col % 65536) + 1226152479444828290876194 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r217 col / rDen col % 65536) + 1218335033815668859870748 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r227 col / rDen col % 65536) + 1317749570786784722634576 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r237 col / rDen col % 65536) + 1551963882621256228930250 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r247 col / rDen col % 65536) + 1315620265914089822009173 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r257 col / rDen col % 65536) + 1151228284690478022785272 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r267 col / rDen col % 65536) + 1225965334875650762858421 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r277 col / rDen col % 65536) + 1229191270826600846433675 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r287 col / rDen col % 65536) + 1195242410263704065005765 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r297 col / rDen col % 65536) + 1299562154325511600129024 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r307 col / rDen col % 65536) + 1309882245208813352147776 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r317 col / rDen col % 65536) + 1071085184479543043621185 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r327 col / rDen col % 65536) + 988766233315292575075027 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r337 col / rDen col % 65536) + 1247729285448509669618476 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r347 col / rDen col % 65536) + 1161469200632765969412608 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r357 col / rDen col % 65536) + 1260947083846627825633296 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r367 col / rDen col % 65536) + 1252061928426583054549446 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r377 col / rDen col % 65536) + 1281742270772351339223220 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r387 col / rDen col % 65536) + 1199007301987622396402376 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r397 col / rDen col % 65536) + 1216194921215789897132118 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r407 col / rDen col % 65536) + 1041064562682591052940320 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r417 col / rDen col % 65536) + 1529200463244767504619532 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r427 col / rDen col % 65536) + 1195119168363606246403783 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r437 col / rDen col % 65536) + 1222637733841706353796324 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r447 col / rDen col % 65536) + 1418866174696863363172990 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r457 col / rDen col % 65536) + 1205225947637716180825346 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r467 col / rDen col % 65536) + 1155723210244183472530176 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r477 col / rDen col % 65536) + 1216193324345312642047652 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r487 col / rDen col % 65536) + 1169935482891900881079724 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 179821797655823725543587349 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_702 (col : Nat) : specialized702 col = jrNat 702 col := by
  rfl

def alphaSpecial702 (b : Nat) : Nat :=
  sumNat (fun j => (specialized702 (20*b+j) - if 702 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_702 (b : Nat) : alphaPart 702 b = alphaSpecial702 b := by
  unfold alphaPart alphaSpecial702
  simp only [specialized_correct_702]

theorem alpha_part_702_0 : alphaPart 702 0 = 4265742339320930033723482 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_1 : alphaPart 702 1 = 5041807349608236536607085 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_2 : alphaPart 702 2 = 4364180663605680204510296 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_3 : alphaPart 702 3 = 4794119095150148959447299 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_4 : alphaPart 702 4 = 4967756802028416878226567 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_5 : alphaPart 702 5 = 6470030724411961493686027 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_6 : alphaPart 702 6 = 6240843671005516213367556 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_7 : alphaPart 702 7 = 4994704708181067215694291 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_8 : alphaPart 702 8 = 5796899963251070439576812 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_9 : alphaPart 702 9 = 3854246858137978729347871 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_10 : alphaPart 702 10 = 4595431969770841944672348 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_11 : alphaPart 702 11 = 4894824667413563904187798 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_12 : alphaPart 702 12 = 3858304098223510382667630 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_13 : alphaPart 702 13 = 3689153096269565681084481 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_14 : alphaPart 702 14 = 6458337688673375872154061 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_15 : alphaPart 702 15 = 5045482514260206766138241 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_16 : alphaPart 702 16 = 5499295960781123171621674 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_17 : alphaPart 702 17 = 5270033163562813858017427 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_18 : alphaPart 702 18 = 4623665994719012868199985 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_19 : alphaPart 702 19 = 5716091004904400250976295 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_20 : alphaPart 702 20 = 3105600598908085503601263 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_21 : alphaPart 702 21 = 5327952672776515127554083 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_22 : alphaPart 702 22 = 4742336617350992263634766 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_23 : alphaPart 702 23 = 4019122987745607320352390 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_24 : alphaPart 702 24 = 6281592359116109348788168 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_25 : alphaPart 702 25 = 4984261922424980882461011 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_26 : alphaPart 702 26 = 4726681663735609022224155 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_27 : alphaPart 702 27 = 3615753601511693982149543 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_28 : alphaPart 702 28 = 4801025566564809618240181 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_29 : alphaPart 702 29 = 4722664159862709118084292 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_30 : alphaPart 702 30 = 5989954447551170313897510 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_31 : alphaPart 702 31 = 5631732001257695663246941 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_32 : alphaPart 702 32 = 5151527563017784641657389 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_33 : alphaPart 702 33 = 5232934362230386676681701 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_34 : alphaPart 702 34 = 5817223973675950458983772 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_35 : alphaPart 702 35 = 4749026584247712515180195 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_36 : alphaPart 702 36 = 5217072532240121762076801 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_37 : alphaPart 702 37 = 5693995505094696697734903 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_38 : alphaPart 702 38 = 4820766894227239789128204 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_39 : alphaPart 702 39 = 5537801397521456951700956 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_40 : alphaPart 702 40 = 5312858777811625938880649 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_41 : alphaPart 702 41 = 4921187690994248695217449 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_42 : alphaPart 702 42 = 4600767034215557717781827 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_43 : alphaPart 702 43 = 4641170118626371877216296 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_44 : alphaPart 702 44 = 4522882968314658719911623 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_45 : alphaPart 702 45 = 4920907049262523976590206 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_46 : alphaPart 702 46 = 5381907115017197500408150 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_47 : alphaPart 702 47 = 4923773001814401453576978 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_48 : alphaPart 702 48 = 5692113990944549006176020 := by
  rw [alpha_special_eq_702]
  decide +kernel
theorem alpha_part_702_49 : alphaPart 702 49 = 5045256013198823798417860 := by
  rw [alpha_special_eq_702]
  decide +kernel

def alphaValues702 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4265742339320930033723482 else (if b < 2 then 5041807349608236536607085 else 4364180663605680204510296)) else (if b < 4 then 4794119095150148959447299 else (if b < 5 then 4967756802028416878226567 else 6470030724411961493686027))) else (if b < 9 then (if b < 7 then 6240843671005516213367556 else (if b < 8 then 4994704708181067215694291 else 5796899963251070439576812)) else (if b < 10 then 3854246858137978729347871 else (if b < 11 then 4595431969770841944672348 else 4894824667413563904187798)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3858304098223510382667630 else (if b < 14 then 3689153096269565681084481 else 6458337688673375872154061)) else (if b < 16 then 5045482514260206766138241 else (if b < 17 then 5499295960781123171621674 else 5270033163562813858017427))) else (if b < 21 then (if b < 19 then 4623665994719012868199985 else (if b < 20 then 5716091004904400250976295 else 3105600598908085503601263)) else (if b < 23 then (if b < 22 then 5327952672776515127554083 else 4742336617350992263634766) else (if b < 24 then 4019122987745607320352390 else 6281592359116109348788168))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4984261922424980882461011 else (if b < 27 then 4726681663735609022224155 else 3615753601511693982149543)) else (if b < 29 then 4801025566564809618240181 else (if b < 30 then 4722664159862709118084292 else 5989954447551170313897510))) else (if b < 34 then (if b < 32 then 5631732001257695663246941 else (if b < 33 then 5151527563017784641657389 else 5232934362230386676681701)) else (if b < 35 then 5817223973675950458983772 else (if b < 36 then 4749026584247712515180195 else 5217072532240121762076801)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5693995505094696697734903 else (if b < 39 then 4820766894227239789128204 else 5537801397521456951700956)) else (if b < 41 then 5312858777811625938880649 else (if b < 42 then 4921187690994248695217449 else 4600767034215557717781827))) else (if b < 46 then (if b < 44 then 4641170118626371877216296 else (if b < 45 then 4522882968314658719911623 else 4920907049262523976590206)) else (if b < 48 then (if b < 47 then 5381907115017197500408150 else 4923773001814401453576978) else (if b < 49 then 5692113990944549006176020 else 5045256013198823798417860))))))

theorem alpha_row_702 : alphaRow 702 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 702 380000000000000000000000000 alphaValues702
  · intro b
    fin_cases b
    · exact alpha_part_702_0
    · exact alpha_part_702_1
    · exact alpha_part_702_2
    · exact alpha_part_702_3
    · exact alpha_part_702_4
    · exact alpha_part_702_5
    · exact alpha_part_702_6
    · exact alpha_part_702_7
    · exact alpha_part_702_8
    · exact alpha_part_702_9
    · exact alpha_part_702_10
    · exact alpha_part_702_11
    · exact alpha_part_702_12
    · exact alpha_part_702_13
    · exact alpha_part_702_14
    · exact alpha_part_702_15
    · exact alpha_part_702_16
    · exact alpha_part_702_17
    · exact alpha_part_702_18
    · exact alpha_part_702_19
    · exact alpha_part_702_20
    · exact alpha_part_702_21
    · exact alpha_part_702_22
    · exact alpha_part_702_23
    · exact alpha_part_702_24
    · exact alpha_part_702_25
    · exact alpha_part_702_26
    · exact alpha_part_702_27
    · exact alpha_part_702_28
    · exact alpha_part_702_29
    · exact alpha_part_702_30
    · exact alpha_part_702_31
    · exact alpha_part_702_32
    · exact alpha_part_702_33
    · exact alpha_part_702_34
    · exact alpha_part_702_35
    · exact alpha_part_702_36
    · exact alpha_part_702_37
    · exact alpha_part_702_38
    · exact alpha_part_702_39
    · exact alpha_part_702_40
    · exact alpha_part_702_41
    · exact alpha_part_702_42
    · exact alpha_part_702_43
    · exact alpha_part_702_44
    · exact alpha_part_702_45
    · exact alpha_part_702_46
    · exact alpha_part_702_47
    · exact alpha_part_702_48
    · exact alpha_part_702_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
