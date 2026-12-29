module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized402 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 179933398046606194456159326 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_402 (col : Nat) : specialized402 col = jrNat 402 col := by
  rfl

def alphaSpecial402 (b : Nat) : Nat :=
  sumNat (fun j => (specialized402 (20*b+j) - if 402 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_402 (b : Nat) : alphaPart 402 b = alphaSpecial402 b := by
  unfold alphaPart alphaSpecial402
  simp only [specialized_correct_402]

theorem alpha_part_402_0 : alphaPart 402 0 = 6180069126905861914769912 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_1 : alphaPart 402 1 = 5118918605127553547104801 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_2 : alphaPart 402 2 = 5144877896263386653959120 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_3 : alphaPart 402 3 = 4716337741091376530048829 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_4 : alphaPart 402 4 = 5332189939838513323355210 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_5 : alphaPart 402 5 = 7037463254442515819005596 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_6 : alphaPart 402 6 = 6322017098085587635417545 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_7 : alphaPart 402 7 = 4168685048286427733310493 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_8 : alphaPart 402 8 = 4315733115839175506480732 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_9 : alphaPart 402 9 = 6082503597995687611329408 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_10 : alphaPart 402 10 = 7525873411309805590526320 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_11 : alphaPart 402 11 = 6489510614473400017299102 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_12 : alphaPart 402 12 = 5747263358415467101843741 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_13 : alphaPart 402 13 = 4938032636513458819766327 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_14 : alphaPart 402 14 = 4448675819960417436720847 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_15 : alphaPart 402 15 = 5510045480284683642331818 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_16 : alphaPart 402 16 = 4783668951499450982920635 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_17 : alphaPart 402 17 = 4734714478100385228901412 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_18 : alphaPart 402 18 = 4182768315652248507489981 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_19 : alphaPart 402 19 = 5098747150494401878449179 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_20 : alphaPart 402 20 = 4857793396901913913120659 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_21 : alphaPart 402 21 = 5883672816005709108948965 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_22 : alphaPart 402 22 = 5389076587905094286218321 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_23 : alphaPart 402 23 = 6200056781717722859092586 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_24 : alphaPart 402 24 = 4692465078999946584605287 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_25 : alphaPart 402 25 = 6811060107756779110713039 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_26 : alphaPart 402 26 = 4486446667800836730180163 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_27 : alphaPart 402 27 = 5176796906467267982400044 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_28 : alphaPart 402 28 = 4034022698739120660384017 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_29 : alphaPart 402 29 = 5217726140814086560740369 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_30 : alphaPart 402 30 = 6975719203686775704681124 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_31 : alphaPart 402 31 = 6089103826821501611228806 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_32 : alphaPart 402 32 = 4763593952145449542981151 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_33 : alphaPart 402 33 = 4938078844698626842484489 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_34 : alphaPart 402 34 = 3953879675814217873036373 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_35 : alphaPart 402 35 = 5562178004177417451778128 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_36 : alphaPart 402 36 = 5612304923964198177719661 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_37 : alphaPart 402 37 = 4867651226492890421467689 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_38 : alphaPart 402 38 = 4791350689976354369340577 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_39 : alphaPart 402 39 = 6169420854213126654467534 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_40 : alphaPart 402 40 = 5603007455665984948495024 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_41 : alphaPart 402 41 = 4999042782533137680721287 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_42 : alphaPart 402 42 = 4573233722455503575908669 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_43 : alphaPart 402 43 = 5798401212456578360742955 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_44 : alphaPart 402 44 = 6525182325099014914046248 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_45 : alphaPart 402 45 = 5203185430695403573600842 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_46 : alphaPart 402 46 = 4411748414135724898508688 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_47 : alphaPart 402 47 = 5779297810848257268292170 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_48 : alphaPart 402 48 = 3409721999980643667832697 := by
  rw [alpha_special_eq_402]
  decide +kernel
theorem alpha_part_402_49 : alphaPart 402 49 = 5767130762229244240097174 := by
  rw [alpha_special_eq_402]
  decide +kernel

def alphaValues402 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6180069126905861914769912 else (if b < 2 then 5118918605127553547104801 else 5144877896263386653959120)) else (if b < 4 then 4716337741091376530048829 else (if b < 5 then 5332189939838513323355210 else 7037463254442515819005596))) else (if b < 9 then (if b < 7 then 6322017098085587635417545 else (if b < 8 then 4168685048286427733310493 else 4315733115839175506480732)) else (if b < 10 then 6082503597995687611329408 else (if b < 11 then 7525873411309805590526320 else 6489510614473400017299102)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5747263358415467101843741 else (if b < 14 then 4938032636513458819766327 else 4448675819960417436720847)) else (if b < 16 then 5510045480284683642331818 else (if b < 17 then 4783668951499450982920635 else 4734714478100385228901412))) else (if b < 21 then (if b < 19 then 4182768315652248507489981 else (if b < 20 then 5098747150494401878449179 else 4857793396901913913120659)) else (if b < 23 then (if b < 22 then 5883672816005709108948965 else 5389076587905094286218321) else (if b < 24 then 6200056781717722859092586 else 4692465078999946584605287))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6811060107756779110713039 else (if b < 27 then 4486446667800836730180163 else 5176796906467267982400044)) else (if b < 29 then 4034022698739120660384017 else (if b < 30 then 5217726140814086560740369 else 6975719203686775704681124))) else (if b < 34 then (if b < 32 then 6089103826821501611228806 else (if b < 33 then 4763593952145449542981151 else 4938078844698626842484489)) else (if b < 35 then 3953879675814217873036373 else (if b < 36 then 5562178004177417451778128 else 5612304923964198177719661)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4867651226492890421467689 else (if b < 39 then 4791350689976354369340577 else 6169420854213126654467534)) else (if b < 41 then 5603007455665984948495024 else (if b < 42 then 4999042782533137680721287 else 4573233722455503575908669))) else (if b < 46 then (if b < 44 then 5798401212456578360742955 else (if b < 45 then 6525182325099014914046248 else 5203185430695403573600842)) else (if b < 48 then (if b < 47 then 4411748414135724898508688 else 5779297810848257268292170) else (if b < 49 then 3409721999980643667832697 else 5767130762229244240097174))))))

theorem alpha_row_402 : alphaRow 402 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 402 380000000000000000000000000 alphaValues402
  · intro b
    fin_cases b
    · exact alpha_part_402_0
    · exact alpha_part_402_1
    · exact alpha_part_402_2
    · exact alpha_part_402_3
    · exact alpha_part_402_4
    · exact alpha_part_402_5
    · exact alpha_part_402_6
    · exact alpha_part_402_7
    · exact alpha_part_402_8
    · exact alpha_part_402_9
    · exact alpha_part_402_10
    · exact alpha_part_402_11
    · exact alpha_part_402_12
    · exact alpha_part_402_13
    · exact alpha_part_402_14
    · exact alpha_part_402_15
    · exact alpha_part_402_16
    · exact alpha_part_402_17
    · exact alpha_part_402_18
    · exact alpha_part_402_19
    · exact alpha_part_402_20
    · exact alpha_part_402_21
    · exact alpha_part_402_22
    · exact alpha_part_402_23
    · exact alpha_part_402_24
    · exact alpha_part_402_25
    · exact alpha_part_402_26
    · exact alpha_part_402_27
    · exact alpha_part_402_28
    · exact alpha_part_402_29
    · exact alpha_part_402_30
    · exact alpha_part_402_31
    · exact alpha_part_402_32
    · exact alpha_part_402_33
    · exact alpha_part_402_34
    · exact alpha_part_402_35
    · exact alpha_part_402_36
    · exact alpha_part_402_37
    · exact alpha_part_402_38
    · exact alpha_part_402_39
    · exact alpha_part_402_40
    · exact alpha_part_402_41
    · exact alpha_part_402_42
    · exact alpha_part_402_43
    · exact alpha_part_402_44
    · exact alpha_part_402_45
    · exact alpha_part_402_46
    · exact alpha_part_402_47
    · exact alpha_part_402_48
    · exact alpha_part_402_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
