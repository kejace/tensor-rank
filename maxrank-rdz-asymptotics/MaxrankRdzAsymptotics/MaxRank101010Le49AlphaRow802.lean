module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized802 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178675754494139160227448852 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_802 (col : Nat) : specialized802 col = jrNat 802 col := by
  rfl

def alphaSpecial802 (b : Nat) : Nat :=
  sumNat (fun j => (specialized802 (20*b+j) - if 802 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_802 (b : Nat) : alphaPart 802 b = alphaSpecial802 b := by
  unfold alphaPart alphaSpecial802
  simp only [specialized_correct_802]

theorem alpha_part_802_0 : alphaPart 802 0 = 5486463289228571106237263 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_1 : alphaPart 802 1 = 5296569537480491159608031 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_2 : alphaPart 802 2 = 4850217634483199752111943 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_3 : alphaPart 802 3 = 3415536830720620258906834 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_4 : alphaPart 802 4 = 5128998252094868604504269 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_5 : alphaPart 802 5 = 4220113576235732769421711 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_6 : alphaPart 802 6 = 5144351600085459553127736 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_7 : alphaPart 802 7 = 4588946351753719780151436 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_8 : alphaPart 802 8 = 4768695342856652423528441 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_9 : alphaPart 802 9 = 4868319810792366077953490 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_10 : alphaPart 802 10 = 4475526446288613049145601 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_11 : alphaPart 802 11 = 4902916354551228315117100 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_12 : alphaPart 802 12 = 5912558703900995285707404 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_13 : alphaPart 802 13 = 5677257185252904683712740 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_14 : alphaPart 802 14 = 3889535355982274116263597 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_15 : alphaPart 802 15 = 4748849226110967062206388 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_16 : alphaPart 802 16 = 4939433546142540755761620 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_17 : alphaPart 802 17 = 3966989782012718556423127 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_18 : alphaPart 802 18 = 3979345073221669802309621 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_19 : alphaPart 802 19 = 6607711508284554489467367 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_20 : alphaPart 802 20 = 4883610965068606487659555 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_21 : alphaPart 802 21 = 5358537977255073677225854 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_22 : alphaPart 802 22 = 4853266671754453611105794 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_23 : alphaPart 802 23 = 5525319795275346344879873 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_24 : alphaPart 802 24 = 3190616465710100512069208 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_25 : alphaPart 802 25 = 4777953490455289537679877 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_26 : alphaPart 802 26 = 4739487006916154959483130 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_27 : alphaPart 802 27 = 4119141818223834918499609 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_28 : alphaPart 802 28 = 4785569755866133733822824 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_29 : alphaPart 802 29 = 4216664298054689842167982 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_30 : alphaPart 802 30 = 5872596984894287065081552 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_31 : alphaPart 802 31 = 6418915120534037852021381 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_32 : alphaPart 802 32 = 3008644682253387081229616 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_33 : alphaPart 802 33 = 3867188224657743464105143 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_34 : alphaPart 802 34 = 4267542478121306301902910 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_35 : alphaPart 802 35 = 6394763892117772762151726 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_36 : alphaPart 802 36 = 4190351458899355969871352 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_37 : alphaPart 802 37 = 4312895577190806669875439 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_38 : alphaPart 802 38 = 4427699676524283080893673 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_39 : alphaPart 802 39 = 4446510690398264046611691 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_40 : alphaPart 802 40 = 5438813011891728000393160 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_41 : alphaPart 802 41 = 3817973443426689871792789 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_42 : alphaPart 802 42 = 5212649612578588745317490 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_43 : alphaPart 802 43 = 4349312353397801245854487 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_44 : alphaPart 802 44 = 4600682237299280102662781 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_45 : alphaPart 802 45 = 4766919712847696627489192 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_46 : alphaPart 802 46 = 5945126512498177052299167 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_47 : alphaPart 802 47 = 3278179484909257352295426 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_48 : alphaPart 802 48 = 4599932770484985388552609 := by
  rw [alpha_special_eq_802]
  decide +kernel
theorem alpha_part_802_49 : alphaPart 802 49 = 3991342478520128886206564 := by
  rw [alpha_special_eq_802]
  decide +kernel

def alphaValues802 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5486463289228571106237263 else (if b < 2 then 5296569537480491159608031 else 4850217634483199752111943)) else (if b < 4 then 3415536830720620258906834 else (if b < 5 then 5128998252094868604504269 else 4220113576235732769421711))) else (if b < 9 then (if b < 7 then 5144351600085459553127736 else (if b < 8 then 4588946351753719780151436 else 4768695342856652423528441)) else (if b < 10 then 4868319810792366077953490 else (if b < 11 then 4475526446288613049145601 else 4902916354551228315117100)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5912558703900995285707404 else (if b < 14 then 5677257185252904683712740 else 3889535355982274116263597)) else (if b < 16 then 4748849226110967062206388 else (if b < 17 then 4939433546142540755761620 else 3966989782012718556423127))) else (if b < 21 then (if b < 19 then 3979345073221669802309621 else (if b < 20 then 6607711508284554489467367 else 4883610965068606487659555)) else (if b < 23 then (if b < 22 then 5358537977255073677225854 else 4853266671754453611105794) else (if b < 24 then 5525319795275346344879873 else 3190616465710100512069208))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4777953490455289537679877 else (if b < 27 then 4739487006916154959483130 else 4119141818223834918499609)) else (if b < 29 then 4785569755866133733822824 else (if b < 30 then 4216664298054689842167982 else 5872596984894287065081552))) else (if b < 34 then (if b < 32 then 6418915120534037852021381 else (if b < 33 then 3008644682253387081229616 else 3867188224657743464105143)) else (if b < 35 then 4267542478121306301902910 else (if b < 36 then 6394763892117772762151726 else 4190351458899355969871352)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4312895577190806669875439 else (if b < 39 then 4427699676524283080893673 else 4446510690398264046611691)) else (if b < 41 then 5438813011891728000393160 else (if b < 42 then 3817973443426689871792789 else 5212649612578588745317490))) else (if b < 46 then (if b < 44 then 4349312353397801245854487 else (if b < 45 then 4600682237299280102662781 else 4766919712847696627489192)) else (if b < 48 then (if b < 47 then 5945126512498177052299167 else 3278179484909257352295426) else (if b < 49 then 4599932770484985388552609 else 3991342478520128886206564))))))

theorem alpha_row_802 : alphaRow 802 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 802 380000000000000000000000000 alphaValues802
  · intro b
    fin_cases b
    · exact alpha_part_802_0
    · exact alpha_part_802_1
    · exact alpha_part_802_2
    · exact alpha_part_802_3
    · exact alpha_part_802_4
    · exact alpha_part_802_5
    · exact alpha_part_802_6
    · exact alpha_part_802_7
    · exact alpha_part_802_8
    · exact alpha_part_802_9
    · exact alpha_part_802_10
    · exact alpha_part_802_11
    · exact alpha_part_802_12
    · exact alpha_part_802_13
    · exact alpha_part_802_14
    · exact alpha_part_802_15
    · exact alpha_part_802_16
    · exact alpha_part_802_17
    · exact alpha_part_802_18
    · exact alpha_part_802_19
    · exact alpha_part_802_20
    · exact alpha_part_802_21
    · exact alpha_part_802_22
    · exact alpha_part_802_23
    · exact alpha_part_802_24
    · exact alpha_part_802_25
    · exact alpha_part_802_26
    · exact alpha_part_802_27
    · exact alpha_part_802_28
    · exact alpha_part_802_29
    · exact alpha_part_802_30
    · exact alpha_part_802_31
    · exact alpha_part_802_32
    · exact alpha_part_802_33
    · exact alpha_part_802_34
    · exact alpha_part_802_35
    · exact alpha_part_802_36
    · exact alpha_part_802_37
    · exact alpha_part_802_38
    · exact alpha_part_802_39
    · exact alpha_part_802_40
    · exact alpha_part_802_41
    · exact alpha_part_802_42
    · exact alpha_part_802_43
    · exact alpha_part_802_44
    · exact alpha_part_802_45
    · exact alpha_part_802_46
    · exact alpha_part_802_47
    · exact alpha_part_802_48
    · exact alpha_part_802_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
