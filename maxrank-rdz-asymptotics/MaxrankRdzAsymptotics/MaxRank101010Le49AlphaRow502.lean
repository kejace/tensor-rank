module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized502 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177222557631020880746084952 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_502 (col : Nat) : specialized502 col = jrNat 502 col := by
  rfl

def alphaSpecial502 (b : Nat) : Nat :=
  sumNat (fun j => (specialized502 (20*b+j) - if 502 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_502 (b : Nat) : alphaPart 502 b = alphaSpecial502 b := by
  unfold alphaPart alphaSpecial502
  simp only [specialized_correct_502]

theorem alpha_part_502_0 : alphaPart 502 0 = 4277824051208103304860445 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_1 : alphaPart 502 1 = 5344259123265173095099019 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_2 : alphaPart 502 2 = 4517101593845403333251685 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_3 : alphaPart 502 3 = 6527981229900393475743456 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_4 : alphaPart 502 4 = 4310590956531309499446122 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_5 : alphaPart 502 5 = 3951388787239068556559770 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_6 : alphaPart 502 6 = 5107177025290726339699540 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_7 : alphaPart 502 7 = 4072727172366015393142597 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_8 : alphaPart 502 8 = 6504761485555058144462300 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_9 : alphaPart 502 9 = 5762254647119696880139038 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_10 : alphaPart 502 10 = 5794208235524470684361110 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_11 : alphaPart 502 11 = 5843472817174402562693562 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_12 : alphaPart 502 12 = 4900395181426720530065062 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_13 : alphaPart 502 13 = 5198431509639013724842518 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_14 : alphaPart 502 14 = 4636128773203567039385361 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_15 : alphaPart 502 15 = 5143052234170777966432483 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_16 : alphaPart 502 16 = 4827105738366855003426515 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_17 : alphaPart 502 17 = 5897924315228002564766595 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_18 : alphaPart 502 18 = 6514537115602582137549254 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_19 : alphaPart 502 19 = 5760509339941931459427378 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_20 : alphaPart 502 20 = 6373405505500185729311526 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_21 : alphaPart 502 21 = 4784414485521417322533061 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_22 : alphaPart 502 22 = 6399556666373609008479854 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_23 : alphaPart 502 23 = 5542818087700912148530225 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_24 : alphaPart 502 24 = 4695148312475161122169911 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_25 : alphaPart 502 25 = 4623116504344408399020568 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_26 : alphaPart 502 26 = 5384187502185844576777941 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_27 : alphaPart 502 27 = 6085620114342149298512485 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_28 : alphaPart 502 28 = 5201067787549469375135640 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_29 : alphaPart 502 29 = 5451251359779915404393177 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_30 : alphaPart 502 30 = 4676852192214940133903266 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_31 : alphaPart 502 31 = 4209269217951459951687283 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_32 : alphaPart 502 32 = 3849524830930697513764054 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_33 : alphaPart 502 33 = 5215964010974963215998944 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_34 : alphaPart 502 34 = 5930419834112202537464086 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_35 : alphaPart 502 35 = 5202995685412445558491229 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_36 : alphaPart 502 36 = 6571352563932867697894515 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_37 : alphaPart 502 37 = 3240694654961460961627271 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_38 : alphaPart 502 38 = 4513664062959195082382185 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_39 : alphaPart 502 39 = 5684474321386534930079194 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_40 : alphaPart 502 40 = 7564074175235470158546335 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_41 : alphaPart 502 41 = 5078372029691886684089958 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_42 : alphaPart 502 42 = 4672549596700233193745196 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_43 : alphaPart 502 43 = 7416632032940461576366027 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_44 : alphaPart 502 44 = 5921325983999948276532730 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_45 : alphaPart 502 45 = 4521443760548554185720853 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_46 : alphaPart 502 46 = 4657665126588480736173422 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_47 : alphaPart 502 47 = 4973765401099079437186862 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_48 : alphaPart 502 48 = 4126922813135913553564139 := by
  rw [alpha_special_eq_502]
  decide +kernel
theorem alpha_part_502_49 : alphaPart 502 49 = 5219568758575826629618399 := by
  rw [alpha_special_eq_502]
  decide +kernel

def alphaValues502 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4277824051208103304860445 else (if b < 2 then 5344259123265173095099019 else 4517101593845403333251685)) else (if b < 4 then 6527981229900393475743456 else (if b < 5 then 4310590956531309499446122 else 3951388787239068556559770))) else (if b < 9 then (if b < 7 then 5107177025290726339699540 else (if b < 8 then 4072727172366015393142597 else 6504761485555058144462300)) else (if b < 10 then 5762254647119696880139038 else (if b < 11 then 5794208235524470684361110 else 5843472817174402562693562)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4900395181426720530065062 else (if b < 14 then 5198431509639013724842518 else 4636128773203567039385361)) else (if b < 16 then 5143052234170777966432483 else (if b < 17 then 4827105738366855003426515 else 5897924315228002564766595))) else (if b < 21 then (if b < 19 then 6514537115602582137549254 else (if b < 20 then 5760509339941931459427378 else 6373405505500185729311526)) else (if b < 23 then (if b < 22 then 4784414485521417322533061 else 6399556666373609008479854) else (if b < 24 then 5542818087700912148530225 else 4695148312475161122169911))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4623116504344408399020568 else (if b < 27 then 5384187502185844576777941 else 6085620114342149298512485)) else (if b < 29 then 5201067787549469375135640 else (if b < 30 then 5451251359779915404393177 else 4676852192214940133903266))) else (if b < 34 then (if b < 32 then 4209269217951459951687283 else (if b < 33 then 3849524830930697513764054 else 5215964010974963215998944)) else (if b < 35 then 5930419834112202537464086 else (if b < 36 then 5202995685412445558491229 else 6571352563932867697894515)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3240694654961460961627271 else (if b < 39 then 4513664062959195082382185 else 5684474321386534930079194)) else (if b < 41 then 7564074175235470158546335 else (if b < 42 then 5078372029691886684089958 else 4672549596700233193745196))) else (if b < 46 then (if b < 44 then 7416632032940461576366027 else (if b < 45 then 5921325983999948276532730 else 4521443760548554185720853)) else (if b < 48 then (if b < 47 then 4657665126588480736173422 else 4973765401099079437186862) else (if b < 49 then 4126922813135913553564139 else 5219568758575826629618399))))))

theorem alpha_row_502 : alphaRow 502 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 502 380000000000000000000000000 alphaValues502
  · intro b
    fin_cases b
    · exact alpha_part_502_0
    · exact alpha_part_502_1
    · exact alpha_part_502_2
    · exact alpha_part_502_3
    · exact alpha_part_502_4
    · exact alpha_part_502_5
    · exact alpha_part_502_6
    · exact alpha_part_502_7
    · exact alpha_part_502_8
    · exact alpha_part_502_9
    · exact alpha_part_502_10
    · exact alpha_part_502_11
    · exact alpha_part_502_12
    · exact alpha_part_502_13
    · exact alpha_part_502_14
    · exact alpha_part_502_15
    · exact alpha_part_502_16
    · exact alpha_part_502_17
    · exact alpha_part_502_18
    · exact alpha_part_502_19
    · exact alpha_part_502_20
    · exact alpha_part_502_21
    · exact alpha_part_502_22
    · exact alpha_part_502_23
    · exact alpha_part_502_24
    · exact alpha_part_502_25
    · exact alpha_part_502_26
    · exact alpha_part_502_27
    · exact alpha_part_502_28
    · exact alpha_part_502_29
    · exact alpha_part_502_30
    · exact alpha_part_502_31
    · exact alpha_part_502_32
    · exact alpha_part_502_33
    · exact alpha_part_502_34
    · exact alpha_part_502_35
    · exact alpha_part_502_36
    · exact alpha_part_502_37
    · exact alpha_part_502_38
    · exact alpha_part_502_39
    · exact alpha_part_502_40
    · exact alpha_part_502_41
    · exact alpha_part_502_42
    · exact alpha_part_502_43
    · exact alpha_part_502_44
    · exact alpha_part_502_45
    · exact alpha_part_502_46
    · exact alpha_part_502_47
    · exact alpha_part_502_48
    · exact alpha_part_502_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
