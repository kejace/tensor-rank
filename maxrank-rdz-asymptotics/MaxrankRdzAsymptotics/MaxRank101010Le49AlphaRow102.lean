module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized102 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176294858669289987294675382 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_102 (col : Nat) : specialized102 col = jrNat 102 col := by
  rfl

def alphaSpecial102 (b : Nat) : Nat :=
  sumNat (fun j => (specialized102 (20*b+j) - if 102 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_102 (b : Nat) : alphaPart 102 b = alphaSpecial102 b := by
  unfold alphaPart alphaSpecial102
  simp only [specialized_correct_102]

theorem alpha_part_102_0 : alphaPart 102 0 = 4747066365819388068434556 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_1 : alphaPart 102 1 = 5007880940025755592918678 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_2 : alphaPart 102 2 = 5045497627497273419279554 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_3 : alphaPart 102 3 = 4925964378350681169973330 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_4 : alphaPart 102 4 = 5052415685182307504450237 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_5 : alphaPart 102 5 = 5553598188941683805141382 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_6 : alphaPart 102 6 = 3705677664835262370718419 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_7 : alphaPart 102 7 = 4808267343578119401047353 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_8 : alphaPart 102 8 = 6160478765521797355089899 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_9 : alphaPart 102 9 = 6010609979445426416271975 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_10 : alphaPart 102 10 = 4560342876351767808331780 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_11 : alphaPart 102 11 = 4774408011247490410740465 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_12 : alphaPart 102 12 = 5791016305815031634532026 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_13 : alphaPart 102 13 = 6094431888838942680664625 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_14 : alphaPart 102 14 = 4291606594290669797210418 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_15 : alphaPart 102 15 = 5133143663412466441596234 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_16 : alphaPart 102 16 = 5184010519911708666838749 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_17 : alphaPart 102 17 = 5925416804700567500051798 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_18 : alphaPart 102 18 = 3117077040311360012251690 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_19 : alphaPart 102 19 = 5218194282370881271046161 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_20 : alphaPart 102 20 = 6324041389790722134587809 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_21 : alphaPart 102 21 = 5611072331614788284367579 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_22 : alphaPart 102 22 = 6279988708035527982782077 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_23 : alphaPart 102 23 = 5367811230570972870919838 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_24 : alphaPart 102 24 = 5668035413646447413587682 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_25 : alphaPart 102 25 = 6079342442869566955946434 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_26 : alphaPart 102 26 = 4608602761489547480707336 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_27 : alphaPart 102 27 = 6945427429900317119610930 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_28 : alphaPart 102 28 = 6313906964559063850289688 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_29 : alphaPart 102 29 = 4039597531752843206752209 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_30 : alphaPart 102 30 = 5003093136618135169774212 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_31 : alphaPart 102 31 = 4196615994646615007586185 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_32 : alphaPart 102 32 = 5171528717335805178644626 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_33 : alphaPart 102 33 = 3654463761040722088293284 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_34 : alphaPart 102 34 = 5608651652526110906050710 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_35 : alphaPart 102 35 = 5056878819422756115597620 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_36 : alphaPart 102 36 = 4971258133530658619153947 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_37 : alphaPart 102 37 = 3957993334229059342686049 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_38 : alphaPart 102 38 = 3611309712467712983103116 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_39 : alphaPart 102 39 = 2813217159047077932114332 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_40 : alphaPart 102 40 = 4007487558774084613459033 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_41 : alphaPart 102 41 = 3010763117553257468697379 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_42 : alphaPart 102 42 = 4355952821374859026588125 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_43 : alphaPart 102 43 = 4676017766219744752441148 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_44 : alphaPart 102 44 = 5665367563077772356202030 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_45 : alphaPart 102 45 = 4010812107160987824547619 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_46 : alphaPart 102 46 = 4978284599168203287569320 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_47 : alphaPart 102 47 = 4211400474323951399932023 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_48 : alphaPart 102 48 = 5075398629881485440252731 := by
  rw [alpha_special_eq_102]
  decide +kernel
theorem alpha_part_102_49 : alphaPart 102 49 = 6673451713236903633207678 := by
  rw [alpha_special_eq_102]
  decide +kernel

def alphaValues102 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4747066365819388068434556 else (if b < 2 then 5007880940025755592918678 else 5045497627497273419279554)) else (if b < 4 then 4925964378350681169973330 else (if b < 5 then 5052415685182307504450237 else 5553598188941683805141382))) else (if b < 9 then (if b < 7 then 3705677664835262370718419 else (if b < 8 then 4808267343578119401047353 else 6160478765521797355089899)) else (if b < 10 then 6010609979445426416271975 else (if b < 11 then 4560342876351767808331780 else 4774408011247490410740465)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5791016305815031634532026 else (if b < 14 then 6094431888838942680664625 else 4291606594290669797210418)) else (if b < 16 then 5133143663412466441596234 else (if b < 17 then 5184010519911708666838749 else 5925416804700567500051798))) else (if b < 21 then (if b < 19 then 3117077040311360012251690 else (if b < 20 then 5218194282370881271046161 else 6324041389790722134587809)) else (if b < 23 then (if b < 22 then 5611072331614788284367579 else 6279988708035527982782077) else (if b < 24 then 5367811230570972870919838 else 5668035413646447413587682))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6079342442869566955946434 else (if b < 27 then 4608602761489547480707336 else 6945427429900317119610930)) else (if b < 29 then 6313906964559063850289688 else (if b < 30 then 4039597531752843206752209 else 5003093136618135169774212))) else (if b < 34 then (if b < 32 then 4196615994646615007586185 else (if b < 33 then 5171528717335805178644626 else 3654463761040722088293284)) else (if b < 35 then 5608651652526110906050710 else (if b < 36 then 5056878819422756115597620 else 4971258133530658619153947)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3957993334229059342686049 else (if b < 39 then 3611309712467712983103116 else 2813217159047077932114332)) else (if b < 41 then 4007487558774084613459033 else (if b < 42 then 3010763117553257468697379 else 4355952821374859026588125))) else (if b < 46 then (if b < 44 then 4676017766219744752441148 else (if b < 45 then 5665367563077772356202030 else 4010812107160987824547619)) else (if b < 48 then (if b < 47 then 4978284599168203287569320 else 4211400474323951399932023) else (if b < 49 then 5075398629881485440252731 else 6673451713236903633207678))))))

theorem alpha_row_102 : alphaRow 102 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 102 380000000000000000000000000 alphaValues102
  · intro b
    fin_cases b
    · exact alpha_part_102_0
    · exact alpha_part_102_1
    · exact alpha_part_102_2
    · exact alpha_part_102_3
    · exact alpha_part_102_4
    · exact alpha_part_102_5
    · exact alpha_part_102_6
    · exact alpha_part_102_7
    · exact alpha_part_102_8
    · exact alpha_part_102_9
    · exact alpha_part_102_10
    · exact alpha_part_102_11
    · exact alpha_part_102_12
    · exact alpha_part_102_13
    · exact alpha_part_102_14
    · exact alpha_part_102_15
    · exact alpha_part_102_16
    · exact alpha_part_102_17
    · exact alpha_part_102_18
    · exact alpha_part_102_19
    · exact alpha_part_102_20
    · exact alpha_part_102_21
    · exact alpha_part_102_22
    · exact alpha_part_102_23
    · exact alpha_part_102_24
    · exact alpha_part_102_25
    · exact alpha_part_102_26
    · exact alpha_part_102_27
    · exact alpha_part_102_28
    · exact alpha_part_102_29
    · exact alpha_part_102_30
    · exact alpha_part_102_31
    · exact alpha_part_102_32
    · exact alpha_part_102_33
    · exact alpha_part_102_34
    · exact alpha_part_102_35
    · exact alpha_part_102_36
    · exact alpha_part_102_37
    · exact alpha_part_102_38
    · exact alpha_part_102_39
    · exact alpha_part_102_40
    · exact alpha_part_102_41
    · exact alpha_part_102_42
    · exact alpha_part_102_43
    · exact alpha_part_102_44
    · exact alpha_part_102_45
    · exact alpha_part_102_46
    · exact alpha_part_102_47
    · exact alpha_part_102_48
    · exact alpha_part_102_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
