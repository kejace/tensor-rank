module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized302 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r490 col / rDen col % 65536) + 1332146429967687897530936 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r500 col / rDen col % 65536) + 1172606933250230902486360 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r510 col / rDen col % 65536) + 1180953699772421003691478 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r520 col / rDen col % 65536) + 1187108551386731399407177 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r530 col / rDen col % 65536) + 1194414746711157561194827 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r540 col / rDen col % 65536) + 1282872714644180187446976 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r550 col / rDen col % 65536) + 1302720169381351759649920 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r560 col / rDen col % 65536) + 1113918848779254395866222 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r570 col / rDen col % 65536) + 1078064075781940073461756 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r580 col / rDen col % 65536) + 1167130012897240347660418 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r590 col / rDen col % 65536) + 1133186296168081979704636 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r600 col / rDen col % 65536) + 1284597250896592461856380 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r610 col / rDen col % 65536) + 1224633231060755730436191 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r620 col / rDen col % 65536) + 1011019138063842900032499 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r630 col / rDen col % 65536) + 1173677592653774588464996 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r640 col / rDen col % 65536) + 1449481812034021914253432 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r650 col / rDen col % 65536) + 1163868471343178254163596 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r660 col / rDen col % 65536) + 1184713690096058099018416 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r670 col / rDen col % 65536) + 1180332098322808414692464 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r680 col / rDen col % 65536) + 1209523778040086496656584 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r690 col / rDen col % 65536) + 1178684649042694996566442 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r700 col / rDen col % 65536) + 1309394982268725307329160 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r710 col / rDen col % 65536) + 1210517827558653629505018 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r720 col / rDen col % 65536) + 1211708525450699204993687 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r730 col / rDen col % 65536) + 1231197566401773626154541 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r740 col / rDen col % 65536) + 1293277188158981278233232 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r750 col / rDen col % 65536) + 1349194554309328607619190 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r760 col / rDen col % 65536) + 1203100941933409543684587 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r770 col / rDen col % 65536) + 1141749769316864222675494 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r780 col / rDen col % 65536) + 1194883166492850822823008 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r790 col / rDen col % 65536) + 1213627716413696779045303 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r800 col / rDen col % 65536) + 1253383412989145606021480 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r810 col / rDen col % 65536) + 1206683681908245141664216 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r820 col / rDen col % 65536) + 1186050137096957309196082 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r830 col / rDen col % 65536) + 1105004027517389080738720 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r840 col / rDen col % 65536) + 1175276602186905090393852 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r850 col / rDen col % 65536) + 1228972283680446755640912 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r860 col / rDen col % 65536) + 1241333276466980201132211 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r870 col / rDen col % 65536) + 1075655055967176160734829 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r880 col / rDen col % 65536) + 1104065648872981662691088 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r890 col / rDen col % 65536) + 1146243242274655043505426 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r900 col / rDen col % 65536) + 1236004691691910171901764 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r910 col / rDen col % 65536) + 1243595487921509171186031 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r920 col / rDen col % 65536) + 1160476031472796097975132 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r930 col / rDen col % 65536) + 1176609991028791229460082 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r940 col / rDen col % 65536) + 1248535292542640617958734 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r950 col / rDen col % 65536) + 1183027412648901820973963 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r960 col / rDen col % 65536) + 1332442829815590190752544 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r970 col / rDen col % 65536) + 1487303420151318906870056 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176013374554398823814492900 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_302 (col : Nat) : specialized302 col = jrNat 302 col := by
  rfl

def alphaSpecial302 (b : Nat) : Nat :=
  sumNat (fun j => (specialized302 (20*b+j) - if 302 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_302 (b : Nat) : alphaPart 302 b = alphaSpecial302 b := by
  unfold alphaPart alphaSpecial302
  simp only [specialized_correct_302]

theorem alpha_part_302_0 : alphaPart 302 0 = 6340365698478311391308230 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_1 : alphaPart 302 1 = 6364795290353150666641411 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_2 : alphaPart 302 2 = 6850609237166123981844032 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_3 : alphaPart 302 3 = 4258855710668322154660135 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_4 : alphaPart 302 4 = 5066087107392754784695403 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_5 : alphaPart 302 5 = 5504482853173352051728751 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_6 : alphaPart 302 6 = 6009788926600793553231050 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_7 : alphaPart 302 7 = 5708387704387452555148356 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_8 : alphaPart 302 8 = 5668830982771925034083656 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_9 : alphaPart 302 9 = 5942171129916507201687138 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_10 : alphaPart 302 10 = 7323646103300597683389530 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_11 : alphaPart 302 11 = 5494246694243277533436466 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_12 : alphaPart 302 12 = 5343288621347086378705564 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_13 : alphaPart 302 13 = 5571906623616827419264284 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_14 : alphaPart 302 14 = 5708339431779537228006784 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_15 : alphaPart 302 15 = 5689428373397987157729644 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_16 : alphaPart 302 16 = 6247612485502190034374103 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_17 : alphaPart 302 17 = 6718775549458521880496645 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_18 : alphaPart 302 18 = 6976639251883044470864655 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_19 : alphaPart 302 19 = 5571825570081115632696579 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_20 : alphaPart 302 20 = 6731992555172541312855076 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_21 : alphaPart 302 21 = 6528011478047977937727897 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_22 : alphaPart 302 22 = 5641342248214037809126602 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_23 : alphaPart 302 23 = 7456422938065734053232681 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_24 : alphaPart 302 24 = 3504892385491637256398130 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_25 : alphaPart 302 25 = 4315061096879692750066482 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_26 : alphaPart 302 26 = 5528388963415706484594798 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_27 : alphaPart 302 27 = 6056184651703338635593531 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_28 : alphaPart 302 28 = 6741075092476749519214902 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_29 : alphaPart 302 29 = 5337529617125393439346202 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_30 : alphaPart 302 30 = 5454741277290330188966267 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_31 : alphaPart 302 31 = 5683718905636020520457551 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_32 : alphaPart 302 32 = 5385922427219426735388864 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_33 : alphaPart 302 33 = 3810221921692661757504767 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_34 : alphaPart 302 34 = 6182627340681260775417111 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_35 : alphaPart 302 35 = 5773016172913577569948149 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_36 : alphaPart 302 36 = 6183562500407517936096462 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_37 : alphaPart 302 37 = 6330191990819585710941876 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_38 : alphaPart 302 38 = 6847906068075228204739370 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_39 : alphaPart 302 39 = 4700975449381115098235954 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_40 : alphaPart 302 40 = 8271863308215287976375694 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_41 : alphaPart 302 41 = 3683456726929789705873871 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_42 : alphaPart 302 42 = 5628336851257250279212334 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_43 : alphaPart 302 43 = 5676636357874151259049983 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_44 : alphaPart 302 44 = 5978373478485968741114991 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_45 : alphaPart 302 45 = 5266505907661178890513251 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_46 : alphaPart 302 46 = 7151521275065519260422465 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_47 : alphaPart 302 47 = 5791774855733255777632639 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_48 : alphaPart 302 48 = 5236092639339474264569623 := by
  rw [alpha_special_eq_302]
  decide +kernel
theorem alpha_part_302_49 : alphaPart 302 49 = 5880693312254605632716001 := by
  rw [alpha_special_eq_302]
  decide +kernel

def alphaValues302 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6340365698478311391308230 else (if b < 2 then 6364795290353150666641411 else 6850609237166123981844032)) else (if b < 4 then 4258855710668322154660135 else (if b < 5 then 5066087107392754784695403 else 5504482853173352051728751))) else (if b < 9 then (if b < 7 then 6009788926600793553231050 else (if b < 8 then 5708387704387452555148356 else 5668830982771925034083656)) else (if b < 10 then 5942171129916507201687138 else (if b < 11 then 7323646103300597683389530 else 5494246694243277533436466)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5343288621347086378705564 else (if b < 14 then 5571906623616827419264284 else 5708339431779537228006784)) else (if b < 16 then 5689428373397987157729644 else (if b < 17 then 6247612485502190034374103 else 6718775549458521880496645))) else (if b < 21 then (if b < 19 then 6976639251883044470864655 else (if b < 20 then 5571825570081115632696579 else 6731992555172541312855076)) else (if b < 23 then (if b < 22 then 6528011478047977937727897 else 5641342248214037809126602) else (if b < 24 then 7456422938065734053232681 else 3504892385491637256398130))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4315061096879692750066482 else (if b < 27 then 5528388963415706484594798 else 6056184651703338635593531)) else (if b < 29 then 6741075092476749519214902 else (if b < 30 then 5337529617125393439346202 else 5454741277290330188966267))) else (if b < 34 then (if b < 32 then 5683718905636020520457551 else (if b < 33 then 5385922427219426735388864 else 3810221921692661757504767)) else (if b < 35 then 6182627340681260775417111 else (if b < 36 then 5773016172913577569948149 else 6183562500407517936096462)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6330191990819585710941876 else (if b < 39 then 6847906068075228204739370 else 4700975449381115098235954)) else (if b < 41 then 8271863308215287976375694 else (if b < 42 then 3683456726929789705873871 else 5628336851257250279212334))) else (if b < 46 then (if b < 44 then 5676636357874151259049983 else (if b < 45 then 5978373478485968741114991 else 5266505907661178890513251)) else (if b < 48 then (if b < 47 then 7151521275065519260422465 else 5791774855733255777632639) else (if b < 49 then 5236092639339474264569623 else 5880693312254605632716001))))))

theorem alpha_row_302 : alphaRow 302 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 302 380000000000000000000000000 alphaValues302
  · intro b
    fin_cases b
    · exact alpha_part_302_0
    · exact alpha_part_302_1
    · exact alpha_part_302_2
    · exact alpha_part_302_3
    · exact alpha_part_302_4
    · exact alpha_part_302_5
    · exact alpha_part_302_6
    · exact alpha_part_302_7
    · exact alpha_part_302_8
    · exact alpha_part_302_9
    · exact alpha_part_302_10
    · exact alpha_part_302_11
    · exact alpha_part_302_12
    · exact alpha_part_302_13
    · exact alpha_part_302_14
    · exact alpha_part_302_15
    · exact alpha_part_302_16
    · exact alpha_part_302_17
    · exact alpha_part_302_18
    · exact alpha_part_302_19
    · exact alpha_part_302_20
    · exact alpha_part_302_21
    · exact alpha_part_302_22
    · exact alpha_part_302_23
    · exact alpha_part_302_24
    · exact alpha_part_302_25
    · exact alpha_part_302_26
    · exact alpha_part_302_27
    · exact alpha_part_302_28
    · exact alpha_part_302_29
    · exact alpha_part_302_30
    · exact alpha_part_302_31
    · exact alpha_part_302_32
    · exact alpha_part_302_33
    · exact alpha_part_302_34
    · exact alpha_part_302_35
    · exact alpha_part_302_36
    · exact alpha_part_302_37
    · exact alpha_part_302_38
    · exact alpha_part_302_39
    · exact alpha_part_302_40
    · exact alpha_part_302_41
    · exact alpha_part_302_42
    · exact alpha_part_302_43
    · exact alpha_part_302_44
    · exact alpha_part_302_45
    · exact alpha_part_302_46
    · exact alpha_part_302_47
    · exact alpha_part_302_48
    · exact alpha_part_302_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
