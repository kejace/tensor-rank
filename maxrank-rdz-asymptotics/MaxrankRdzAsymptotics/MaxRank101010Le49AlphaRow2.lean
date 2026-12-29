module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized2 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177072812894686820847862632 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_2 (col : Nat) : specialized2 col = jrNat 2 col := by
  rfl

def alphaSpecial2 (b : Nat) : Nat :=
  sumNat (fun j => (specialized2 (20*b+j) - if 2 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_2 (b : Nat) : alphaPart 2 b = alphaSpecial2 b := by
  unfold alphaPart alphaSpecial2
  simp only [specialized_correct_2]

theorem alpha_part_2_0 : alphaPart 2 0 = 5875208393714792022749109 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_1 : alphaPart 2 1 = 4277727332638444151482859 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_2 : alphaPart 2 2 = 4330259948666366876603263 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_3 : alphaPart 2 3 = 5907152400532236649281983 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_4 : alphaPart 2 4 = 5693462150585080857196194 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_5 : alphaPart 2 5 = 6225878470988518024650357 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_6 : alphaPart 2 6 = 5259635889437709138856366 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_7 : alphaPart 2 7 = 5140543385811261785202265 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_8 : alphaPart 2 8 = 5158686794776722766579545 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_9 : alphaPart 2 9 = 4706226757630290264499207 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_10 : alphaPart 2 10 = 5236832931427088799593823 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_11 : alphaPart 2 11 = 4309720607017645746581921 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_12 : alphaPart 2 12 = 6196706931232999892682040 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_13 : alphaPart 2 13 = 5356598374961937779396440 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_14 : alphaPart 2 14 = 5139899987680651138204242 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_15 : alphaPart 2 15 = 5413356666804573617453479 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_16 : alphaPart 2 16 = 4558861100030929325527691 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_17 : alphaPart 2 17 = 4529187961516871083757310 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_18 : alphaPart 2 18 = 4684486219773637007779038 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_19 : alphaPart 2 19 = 4658261825204866597673569 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_20 : alphaPart 2 20 = 3128331593402078978666761 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_21 : alphaPart 2 21 = 6599281487069415898548771 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_22 : alphaPart 2 22 = 4980601791412368462819912 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_23 : alphaPart 2 23 = 4335048380332335900128606 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_24 : alphaPart 2 24 = 5374147182429714076333769 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_25 : alphaPart 2 25 = 4502211337410862186752660 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_26 : alphaPart 2 26 = 4930315646614257087636630 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_27 : alphaPart 2 27 = 6061718388991521135794988 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_28 : alphaPart 2 28 = 3917640338601534467288459 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_29 : alphaPart 2 29 = 4845924832786192593699269 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_30 : alphaPart 2 30 = 4373662830426469339028894 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_31 : alphaPart 2 31 = 3889951721075862807658982 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_32 : alphaPart 2 32 = 4809797498334910736331426 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_33 : alphaPart 2 33 = 5659324845276356953003658 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_34 : alphaPart 2 34 = 5602868052613926406660124 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_35 : alphaPart 2 35 = 3899773009139740968213757 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_36 : alphaPart 2 36 = 4911132934248820366623601 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_37 : alphaPart 2 37 = 6050981908714618202764816 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_38 : alphaPart 2 38 = 5364826504698194477859257 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_39 : alphaPart 2 39 = 4980346520575667573534048 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_40 : alphaPart 2 40 = 4392034754328279347690185 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_41 : alphaPart 2 41 = 4919020117393220018144871 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_42 : alphaPart 2 42 = 5131061121719343344160353 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_43 : alphaPart 2 43 = 4180568161666186139219345 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_44 : alphaPart 2 44 = 4776306279388282745273616 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_45 : alphaPart 2 45 = 6186866875726216430715404 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_46 : alphaPart 2 46 = 5854035133210515046228680 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_47 : alphaPart 2 47 = 4016228234039332713551854 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_48 : alphaPart 2 48 = 4005794769921855796009954 := by
  rw [alpha_special_eq_2]
  decide +kernel
theorem alpha_part_2_49 : alphaPart 2 49 = 4265777322841399999092124 := by
  rw [alpha_special_eq_2]
  decide +kernel

def alphaValues2 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5875208393714792022749109 else (if b < 2 then 4277727332638444151482859 else 4330259948666366876603263)) else (if b < 4 then 5907152400532236649281983 else (if b < 5 then 5693462150585080857196194 else 6225878470988518024650357))) else (if b < 9 then (if b < 7 then 5259635889437709138856366 else (if b < 8 then 5140543385811261785202265 else 5158686794776722766579545)) else (if b < 10 then 4706226757630290264499207 else (if b < 11 then 5236832931427088799593823 else 4309720607017645746581921)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6196706931232999892682040 else (if b < 14 then 5356598374961937779396440 else 5139899987680651138204242)) else (if b < 16 then 5413356666804573617453479 else (if b < 17 then 4558861100030929325527691 else 4529187961516871083757310))) else (if b < 21 then (if b < 19 then 4684486219773637007779038 else (if b < 20 then 4658261825204866597673569 else 3128331593402078978666761)) else (if b < 23 then (if b < 22 then 6599281487069415898548771 else 4980601791412368462819912) else (if b < 24 then 4335048380332335900128606 else 5374147182429714076333769))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4502211337410862186752660 else (if b < 27 then 4930315646614257087636630 else 6061718388991521135794988)) else (if b < 29 then 3917640338601534467288459 else (if b < 30 then 4845924832786192593699269 else 4373662830426469339028894))) else (if b < 34 then (if b < 32 then 3889951721075862807658982 else (if b < 33 then 4809797498334910736331426 else 5659324845276356953003658)) else (if b < 35 then 5602868052613926406660124 else (if b < 36 then 3899773009139740968213757 else 4911132934248820366623601)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6050981908714618202764816 else (if b < 39 then 5364826504698194477859257 else 4980346520575667573534048)) else (if b < 41 then 4392034754328279347690185 else (if b < 42 then 4919020117393220018144871 else 5131061121719343344160353))) else (if b < 46 then (if b < 44 then 4180568161666186139219345 else (if b < 45 then 4776306279388282745273616 else 6186866875726216430715404)) else (if b < 48 then (if b < 47 then 5854035133210515046228680 else 4016228234039332713551854) else (if b < 49 then 4005794769921855796009954 else 4265777322841399999092124))))))

theorem alpha_row_2 : alphaRow 2 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 2 380000000000000000000000000 alphaValues2
  · intro b
    fin_cases b
    · exact alpha_part_2_0
    · exact alpha_part_2_1
    · exact alpha_part_2_2
    · exact alpha_part_2_3
    · exact alpha_part_2_4
    · exact alpha_part_2_5
    · exact alpha_part_2_6
    · exact alpha_part_2_7
    · exact alpha_part_2_8
    · exact alpha_part_2_9
    · exact alpha_part_2_10
    · exact alpha_part_2_11
    · exact alpha_part_2_12
    · exact alpha_part_2_13
    · exact alpha_part_2_14
    · exact alpha_part_2_15
    · exact alpha_part_2_16
    · exact alpha_part_2_17
    · exact alpha_part_2_18
    · exact alpha_part_2_19
    · exact alpha_part_2_20
    · exact alpha_part_2_21
    · exact alpha_part_2_22
    · exact alpha_part_2_23
    · exact alpha_part_2_24
    · exact alpha_part_2_25
    · exact alpha_part_2_26
    · exact alpha_part_2_27
    · exact alpha_part_2_28
    · exact alpha_part_2_29
    · exact alpha_part_2_30
    · exact alpha_part_2_31
    · exact alpha_part_2_32
    · exact alpha_part_2_33
    · exact alpha_part_2_34
    · exact alpha_part_2_35
    · exact alpha_part_2_36
    · exact alpha_part_2_37
    · exact alpha_part_2_38
    · exact alpha_part_2_39
    · exact alpha_part_2_40
    · exact alpha_part_2_41
    · exact alpha_part_2_42
    · exact alpha_part_2_43
    · exact alpha_part_2_44
    · exact alpha_part_2_45
    · exact alpha_part_2_46
    · exact alpha_part_2_47
    · exact alpha_part_2_48
    · exact alpha_part_2_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
