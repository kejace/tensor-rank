module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized53 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177935884240379810219554783 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_53 (col : Nat) : specialized53 col = jrNat 53 col := by
  rfl

def alphaSpecial53 (b : Nat) : Nat :=
  sumNat (fun j => (specialized53 (20*b+j) - if 53 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_53 (b : Nat) : alphaPart 53 b = alphaSpecial53 b := by
  unfold alphaPart alphaSpecial53
  simp only [specialized_correct_53]

theorem alpha_part_53_0 : alphaPart 53 0 = 5491761147014626125998322 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_1 : alphaPart 53 1 = 6221636152044268875003351 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_2 : alphaPart 53 2 = 5443429837242141558346966 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_3 : alphaPart 53 3 = 4334419768274598919124983 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_4 : alphaPart 53 4 = 5375952624025561957318934 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_5 : alphaPart 53 5 = 4022334086936740773320548 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_6 : alphaPart 53 6 = 5356887655975864353217599 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_7 : alphaPart 53 7 = 4701889036868185550027910 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_8 : alphaPart 53 8 = 4133363155547872306370278 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_9 : alphaPart 53 9 = 6156760379766987655382680 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_10 : alphaPart 53 10 = 4983498239857466165479304 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_11 : alphaPart 53 11 = 3840358853623415311270623 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_12 : alphaPart 53 12 = 5930381982477101095626072 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_13 : alphaPart 53 13 = 4412683422311781240136607 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_14 : alphaPart 53 14 = 5764963613124155079618344 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_15 : alphaPart 53 15 = 5969693043666068024183119 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_16 : alphaPart 53 16 = 4090984013760733233572995 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_17 : alphaPart 53 17 = 4667144547903688972215248 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_18 : alphaPart 53 18 = 5193114495890948104667236 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_19 : alphaPart 53 19 = 4559718606896168728976242 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_20 : alphaPart 53 20 = 6503110742089560554944166 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_21 : alphaPart 53 21 = 5381499429047542379398497 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_22 : alphaPart 53 22 = 5620296626604033923059472 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_23 : alphaPart 53 23 = 4920992600899064006441113 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_24 : alphaPart 53 24 = 6265276391626065188168185 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_25 : alphaPart 53 25 = 4678988112231130582200664 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_26 : alphaPart 53 26 = 5651285333581586811681626 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_27 : alphaPart 53 27 = 5233816906195163395968222 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_28 : alphaPart 53 28 = 4215950329004785574318305 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_29 : alphaPart 53 29 = 3715345739269163057103201 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_30 : alphaPart 53 30 = 4093637338500286864617298 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_31 : alphaPart 53 31 = 6540127887560977213768746 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_32 : alphaPart 53 32 = 5741262329090275261336469 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_33 : alphaPart 53 33 = 4974026958986305642597943 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_34 : alphaPart 53 34 = 5603983039450379820138606 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_35 : alphaPart 53 35 = 4777601517087246381929439 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_36 : alphaPart 53 36 = 5311779441291238429121703 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_37 : alphaPart 53 37 = 4876855892111414388891426 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_38 : alphaPart 53 38 = 4587340667874923073728403 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_39 : alphaPart 53 39 = 4720828547343957992736888 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_40 : alphaPart 53 40 = 5089886289752686614036162 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_41 : alphaPart 53 41 = 5930373253132448478341094 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_42 : alphaPart 53 42 = 4986902368762019706982968 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_43 : alphaPart 53 43 = 4301577433653717585047086 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_44 : alphaPart 53 44 = 3202375505659001034894701 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_45 : alphaPart 53 45 = 4704344223816236001977870 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_46 : alphaPart 53 46 = 4282894644679073676106957 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_47 : alphaPart 53 47 = 4441965460933530591440999 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_48 : alphaPart 53 48 = 6149703718252649481681566 := by
  rw [alpha_special_eq_53]
  decide +kernel
theorem alpha_part_53_49 : alphaPart 53 49 = 5276221122627370392724251 := by
  rw [alpha_special_eq_53]
  decide +kernel

def alphaValues53 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5491761147014626125998322 else (if b < 2 then 6221636152044268875003351 else 5443429837242141558346966)) else (if b < 4 then 4334419768274598919124983 else (if b < 5 then 5375952624025561957318934 else 4022334086936740773320548))) else (if b < 9 then (if b < 7 then 5356887655975864353217599 else (if b < 8 then 4701889036868185550027910 else 4133363155547872306370278)) else (if b < 10 then 6156760379766987655382680 else (if b < 11 then 4983498239857466165479304 else 3840358853623415311270623)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5930381982477101095626072 else (if b < 14 then 4412683422311781240136607 else 5764963613124155079618344)) else (if b < 16 then 5969693043666068024183119 else (if b < 17 then 4090984013760733233572995 else 4667144547903688972215248))) else (if b < 21 then (if b < 19 then 5193114495890948104667236 else (if b < 20 then 4559718606896168728976242 else 6503110742089560554944166)) else (if b < 23 then (if b < 22 then 5381499429047542379398497 else 5620296626604033923059472) else (if b < 24 then 4920992600899064006441113 else 6265276391626065188168185))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4678988112231130582200664 else (if b < 27 then 5651285333581586811681626 else 5233816906195163395968222)) else (if b < 29 then 4215950329004785574318305 else (if b < 30 then 3715345739269163057103201 else 4093637338500286864617298))) else (if b < 34 then (if b < 32 then 6540127887560977213768746 else (if b < 33 then 5741262329090275261336469 else 4974026958986305642597943)) else (if b < 35 then 5603983039450379820138606 else (if b < 36 then 4777601517087246381929439 else 5311779441291238429121703)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4876855892111414388891426 else (if b < 39 then 4587340667874923073728403 else 4720828547343957992736888)) else (if b < 41 then 5089886289752686614036162 else (if b < 42 then 5930373253132448478341094 else 4986902368762019706982968))) else (if b < 46 then (if b < 44 then 4301577433653717585047086 else (if b < 45 then 3202375505659001034894701 else 4704344223816236001977870)) else (if b < 48 then (if b < 47 then 4282894644679073676106957 else 4441965460933530591440999) else (if b < 49 then 6149703718252649481681566 else 5276221122627370392724251))))))

theorem alpha_row_53 : alphaRow 53 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 53 380000000000000000000000000 alphaValues53
  · intro b
    fin_cases b
    · exact alpha_part_53_0
    · exact alpha_part_53_1
    · exact alpha_part_53_2
    · exact alpha_part_53_3
    · exact alpha_part_53_4
    · exact alpha_part_53_5
    · exact alpha_part_53_6
    · exact alpha_part_53_7
    · exact alpha_part_53_8
    · exact alpha_part_53_9
    · exact alpha_part_53_10
    · exact alpha_part_53_11
    · exact alpha_part_53_12
    · exact alpha_part_53_13
    · exact alpha_part_53_14
    · exact alpha_part_53_15
    · exact alpha_part_53_16
    · exact alpha_part_53_17
    · exact alpha_part_53_18
    · exact alpha_part_53_19
    · exact alpha_part_53_20
    · exact alpha_part_53_21
    · exact alpha_part_53_22
    · exact alpha_part_53_23
    · exact alpha_part_53_24
    · exact alpha_part_53_25
    · exact alpha_part_53_26
    · exact alpha_part_53_27
    · exact alpha_part_53_28
    · exact alpha_part_53_29
    · exact alpha_part_53_30
    · exact alpha_part_53_31
    · exact alpha_part_53_32
    · exact alpha_part_53_33
    · exact alpha_part_53_34
    · exact alpha_part_53_35
    · exact alpha_part_53_36
    · exact alpha_part_53_37
    · exact alpha_part_53_38
    · exact alpha_part_53_39
    · exact alpha_part_53_40
    · exact alpha_part_53_41
    · exact alpha_part_53_42
    · exact alpha_part_53_43
    · exact alpha_part_53_44
    · exact alpha_part_53_45
    · exact alpha_part_53_46
    · exact alpha_part_53_47
    · exact alpha_part_53_48
    · exact alpha_part_53_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
