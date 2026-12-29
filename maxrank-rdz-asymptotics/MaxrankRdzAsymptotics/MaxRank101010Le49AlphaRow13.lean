module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized13 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178545559809174235477895550 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_13 (col : Nat) : specialized13 col = jrNat 13 col := by
  rfl

def alphaSpecial13 (b : Nat) : Nat :=
  sumNat (fun j => (specialized13 (20*b+j) - if 13 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_13 (b : Nat) : alphaPart 13 b = alphaSpecial13 b := by
  unfold alphaPart alphaSpecial13
  simp only [specialized_correct_13]

theorem alpha_part_13_0 : alphaPart 13 0 = 5352197527777450792477891 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_1 : alphaPart 13 1 = 5461560922466479632849453 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_2 : alphaPart 13 2 = 5464152056088774600305505 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_3 : alphaPart 13 3 = 6459526061940052517564683 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_4 : alphaPart 13 4 = 6336950752138080906448260 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_5 : alphaPart 13 5 = 5544383468381650599695189 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_6 : alphaPart 13 6 = 6179871254546585251542209 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_7 : alphaPart 13 7 = 5184086832470469111665529 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_8 : alphaPart 13 8 = 6657816426639747362695539 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_9 : alphaPart 13 9 = 5298215239929052590900767 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_10 : alphaPart 13 10 = 6280107637315765665327519 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_11 : alphaPart 13 11 = 4921199471890026048757381 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_12 : alphaPart 13 12 = 5856386370964280137440410 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_13 : alphaPart 13 13 = 5628090530218229894561911 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_14 : alphaPart 13 14 = 4553531253706819305269548 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_15 : alphaPart 13 15 = 5780687207698784675945698 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_16 : alphaPart 13 16 = 5504308215798565697666975 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_17 : alphaPart 13 17 = 4691779544966996063932826 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_18 : alphaPart 13 18 = 4188342788209584209180329 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_19 : alphaPart 13 19 = 5173271970851112482431073 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_20 : alphaPart 13 20 = 4610826495384856913293907 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_21 : alphaPart 13 21 = 5825211211429694125293014 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_22 : alphaPart 13 22 = 4836512452047754060242924 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_23 : alphaPart 13 23 = 4677083511961424488544411 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_24 : alphaPart 13 24 = 5358015450037266847638415 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_25 : alphaPart 13 25 = 4194061762984828425884469 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_26 : alphaPart 13 26 = 4135673187160481208301449 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_27 : alphaPart 13 27 = 4830774381566567487498842 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_28 : alphaPart 13 28 = 5502501394884548956263873 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_29 : alphaPart 13 29 = 4029626593271305573336977 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_30 : alphaPart 13 30 = 6126054003358647185504480 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_31 : alphaPart 13 31 = 6253947223954693378036880 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_32 : alphaPart 13 32 = 6729893329359189368695452 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_33 : alphaPart 13 33 = 4475136664500423279000102 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_34 : alphaPart 13 34 = 4082422249889586959484431 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_35 : alphaPart 13 35 = 3679562725739850401161670 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_36 : alphaPart 13 36 = 5669242659798628670645685 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_37 : alphaPart 13 37 = 6162058056600625619782366 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_38 : alphaPart 13 38 = 6685795311857677707988954 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_39 : alphaPart 13 39 = 4560158927612842549344552 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_40 : alphaPart 13 40 = 6936089013277601086474254 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_41 : alphaPart 13 41 = 3591168763898352540048730 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_42 : alphaPart 13 42 = 5671193924629635369365017 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_43 : alphaPart 13 43 = 4994337375473188751050587 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_44 : alphaPart 13 44 = 7243721291138153975431304 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_45 : alphaPart 13 45 = 3593134663891587624983550 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_46 : alphaPart 13 46 = 6490688980839997780961663 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_47 : alphaPart 13 47 = 6523234024726303037647641 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_48 : alphaPart 13 48 = 4646652839896166785949117 := by
  rw [alpha_special_eq_13]
  decide +kernel
theorem alpha_part_13_49 : alphaPart 13 49 = 5776814328321363348487709 := by
  rw [alpha_special_eq_13]
  decide +kernel

def alphaValues13 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5352197527777450792477891 else (if b < 2 then 5461560922466479632849453 else 5464152056088774600305505)) else (if b < 4 then 6459526061940052517564683 else (if b < 5 then 6336950752138080906448260 else 5544383468381650599695189))) else (if b < 9 then (if b < 7 then 6179871254546585251542209 else (if b < 8 then 5184086832470469111665529 else 6657816426639747362695539)) else (if b < 10 then 5298215239929052590900767 else (if b < 11 then 6280107637315765665327519 else 4921199471890026048757381)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5856386370964280137440410 else (if b < 14 then 5628090530218229894561911 else 4553531253706819305269548)) else (if b < 16 then 5780687207698784675945698 else (if b < 17 then 5504308215798565697666975 else 4691779544966996063932826))) else (if b < 21 then (if b < 19 then 4188342788209584209180329 else (if b < 20 then 5173271970851112482431073 else 4610826495384856913293907)) else (if b < 23 then (if b < 22 then 5825211211429694125293014 else 4836512452047754060242924) else (if b < 24 then 4677083511961424488544411 else 5358015450037266847638415))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4194061762984828425884469 else (if b < 27 then 4135673187160481208301449 else 4830774381566567487498842)) else (if b < 29 then 5502501394884548956263873 else (if b < 30 then 4029626593271305573336977 else 6126054003358647185504480))) else (if b < 34 then (if b < 32 then 6253947223954693378036880 else (if b < 33 then 6729893329359189368695452 else 4475136664500423279000102)) else (if b < 35 then 4082422249889586959484431 else (if b < 36 then 3679562725739850401161670 else 5669242659798628670645685)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6162058056600625619782366 else (if b < 39 then 6685795311857677707988954 else 4560158927612842549344552)) else (if b < 41 then 6936089013277601086474254 else (if b < 42 then 3591168763898352540048730 else 5671193924629635369365017))) else (if b < 46 then (if b < 44 then 4994337375473188751050587 else (if b < 45 then 7243721291138153975431304 else 3593134663891587624983550)) else (if b < 48 then (if b < 47 then 6490688980839997780961663 else 6523234024726303037647641) else (if b < 49 then 4646652839896166785949117 else 5776814328321363348487709))))))

theorem alpha_row_13 : alphaRow 13 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 13 380000000000000000000000000 alphaValues13
  · intro b
    fin_cases b
    · exact alpha_part_13_0
    · exact alpha_part_13_1
    · exact alpha_part_13_2
    · exact alpha_part_13_3
    · exact alpha_part_13_4
    · exact alpha_part_13_5
    · exact alpha_part_13_6
    · exact alpha_part_13_7
    · exact alpha_part_13_8
    · exact alpha_part_13_9
    · exact alpha_part_13_10
    · exact alpha_part_13_11
    · exact alpha_part_13_12
    · exact alpha_part_13_13
    · exact alpha_part_13_14
    · exact alpha_part_13_15
    · exact alpha_part_13_16
    · exact alpha_part_13_17
    · exact alpha_part_13_18
    · exact alpha_part_13_19
    · exact alpha_part_13_20
    · exact alpha_part_13_21
    · exact alpha_part_13_22
    · exact alpha_part_13_23
    · exact alpha_part_13_24
    · exact alpha_part_13_25
    · exact alpha_part_13_26
    · exact alpha_part_13_27
    · exact alpha_part_13_28
    · exact alpha_part_13_29
    · exact alpha_part_13_30
    · exact alpha_part_13_31
    · exact alpha_part_13_32
    · exact alpha_part_13_33
    · exact alpha_part_13_34
    · exact alpha_part_13_35
    · exact alpha_part_13_36
    · exact alpha_part_13_37
    · exact alpha_part_13_38
    · exact alpha_part_13_39
    · exact alpha_part_13_40
    · exact alpha_part_13_41
    · exact alpha_part_13_42
    · exact alpha_part_13_43
    · exact alpha_part_13_44
    · exact alpha_part_13_45
    · exact alpha_part_13_46
    · exact alpha_part_13_47
    · exact alpha_part_13_48
    · exact alpha_part_13_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
