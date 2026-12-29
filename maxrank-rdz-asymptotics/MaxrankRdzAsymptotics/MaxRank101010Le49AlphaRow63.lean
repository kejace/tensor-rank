module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized63 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178438839674412621060375913 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_63 (col : Nat) : specialized63 col = jrNat 63 col := by
  rfl

def alphaSpecial63 (b : Nat) : Nat :=
  sumNat (fun j => (specialized63 (20*b+j) - if 63 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_63 (b : Nat) : alphaPart 63 b = alphaSpecial63 b := by
  unfold alphaPart alphaSpecial63
  simp only [specialized_correct_63]

theorem alpha_part_63_0 : alphaPart 63 0 = 5195534285984693219241173 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_1 : alphaPart 63 1 = 4577892114873300055190890 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_2 : alphaPart 63 2 = 5902058808874127811028657 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_3 : alphaPart 63 3 = 5976740963151751705824399 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_4 : alphaPart 63 4 = 5435769312686930657874993 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_5 : alphaPart 63 5 = 4700511126556086313326636 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_6 : alphaPart 63 6 = 6091418454116911779248034 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_7 : alphaPart 63 7 = 4972065530286647991160027 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_8 : alphaPart 63 8 = 7134265454006955868791677 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_9 : alphaPart 63 9 = 4211600162115954825351839 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_10 : alphaPart 63 10 = 4738889803139542294145173 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_11 : alphaPart 63 11 = 4419589046651715323515349 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_12 : alphaPart 63 12 = 5802100317593162397025860 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_13 : alphaPart 63 13 = 5659072506932188558175310 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_14 : alphaPart 63 14 = 5564281162963756498542414 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_15 : alphaPart 63 15 = 4736484145983068711221945 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_16 : alphaPart 63 16 = 5161646342804615982653142 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_17 : alphaPart 63 17 = 6039748890385599639226654 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_18 : alphaPart 63 18 = 4024420388085572492432811 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_19 : alphaPart 63 19 = 4435461552811989068699886 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_20 : alphaPart 63 20 = 5755131003909434609342047 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_21 : alphaPart 63 21 = 4937418678304293427944292 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_22 : alphaPart 63 22 = 6316204748586439591675475 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_23 : alphaPart 63 23 = 5282253992547919168341080 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_24 : alphaPart 63 24 = 4567245610373669111921048 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_25 : alphaPart 63 25 = 5187888709079039928399387 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_26 : alphaPart 63 26 = 6606483329418777426950636 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_27 : alphaPart 63 27 = 4063266970964672393354767 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_28 : alphaPart 63 28 = 7212336745520328891235775 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_29 : alphaPart 63 29 = 4944010534505280732634424 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_30 : alphaPart 63 30 = 5532708597410717678766769 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_31 : alphaPart 63 31 = 3594424171478527877359138 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_32 : alphaPart 63 32 = 4518734227342790994390494 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_33 : alphaPart 63 33 = 4170815178805400843806725 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_34 : alphaPart 63 34 = 3277891310906321108026928 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_35 : alphaPart 63 35 = 5686835343960849274359778 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_36 : alphaPart 63 36 = 5982307570469825154917854 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_37 : alphaPart 63 37 = 5982174111319760106537103 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_38 : alphaPart 63 38 = 5576344112653136215266513 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_39 : alphaPart 63 39 = 5167090413918473227390122 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_40 : alphaPart 63 40 = 5847021043745089978798734 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_41 : alphaPart 63 41 = 6238839238013484094084227 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_42 : alphaPart 63 42 = 7643384157453938089295948 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_43 : alphaPart 63 43 = 5193910328751315744422192 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_44 : alphaPart 63 44 = 6239523989725015495880770 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_45 : alphaPart 63 45 = 6231975863727021550792397 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_46 : alphaPart 63 46 = 5292185076321762083021543 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_47 : alphaPart 63 47 = 5827781082573334066519802 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_48 : alphaPart 63 48 = 5350692491103808135101712 := by
  rw [alpha_special_eq_63]
  decide +kernel
theorem alpha_part_63_49 : alphaPart 63 49 = 4675494888350865304366804 := by
  rw [alpha_special_eq_63]
  decide +kernel

def alphaValues63 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5195534285984693219241173 else (if b < 2 then 4577892114873300055190890 else 5902058808874127811028657)) else (if b < 4 then 5976740963151751705824399 else (if b < 5 then 5435769312686930657874993 else 4700511126556086313326636))) else (if b < 9 then (if b < 7 then 6091418454116911779248034 else (if b < 8 then 4972065530286647991160027 else 7134265454006955868791677)) else (if b < 10 then 4211600162115954825351839 else (if b < 11 then 4738889803139542294145173 else 4419589046651715323515349)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5802100317593162397025860 else (if b < 14 then 5659072506932188558175310 else 5564281162963756498542414)) else (if b < 16 then 4736484145983068711221945 else (if b < 17 then 5161646342804615982653142 else 6039748890385599639226654))) else (if b < 21 then (if b < 19 then 4024420388085572492432811 else (if b < 20 then 4435461552811989068699886 else 5755131003909434609342047)) else (if b < 23 then (if b < 22 then 4937418678304293427944292 else 6316204748586439591675475) else (if b < 24 then 5282253992547919168341080 else 4567245610373669111921048))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5187888709079039928399387 else (if b < 27 then 6606483329418777426950636 else 4063266970964672393354767)) else (if b < 29 then 7212336745520328891235775 else (if b < 30 then 4944010534505280732634424 else 5532708597410717678766769))) else (if b < 34 then (if b < 32 then 3594424171478527877359138 else (if b < 33 then 4518734227342790994390494 else 4170815178805400843806725)) else (if b < 35 then 3277891310906321108026928 else (if b < 36 then 5686835343960849274359778 else 5982307570469825154917854)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5982174111319760106537103 else (if b < 39 then 5576344112653136215266513 else 5167090413918473227390122)) else (if b < 41 then 5847021043745089978798734 else (if b < 42 then 6238839238013484094084227 else 7643384157453938089295948))) else (if b < 46 then (if b < 44 then 5193910328751315744422192 else (if b < 45 then 6239523989725015495880770 else 6231975863727021550792397)) else (if b < 48 then (if b < 47 then 5292185076321762083021543 else 5827781082573334066519802) else (if b < 49 then 5350692491103808135101712 else 4675494888350865304366804))))))

theorem alpha_row_63 : alphaRow 63 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 63 380000000000000000000000000 alphaValues63
  · intro b
    fin_cases b
    · exact alpha_part_63_0
    · exact alpha_part_63_1
    · exact alpha_part_63_2
    · exact alpha_part_63_3
    · exact alpha_part_63_4
    · exact alpha_part_63_5
    · exact alpha_part_63_6
    · exact alpha_part_63_7
    · exact alpha_part_63_8
    · exact alpha_part_63_9
    · exact alpha_part_63_10
    · exact alpha_part_63_11
    · exact alpha_part_63_12
    · exact alpha_part_63_13
    · exact alpha_part_63_14
    · exact alpha_part_63_15
    · exact alpha_part_63_16
    · exact alpha_part_63_17
    · exact alpha_part_63_18
    · exact alpha_part_63_19
    · exact alpha_part_63_20
    · exact alpha_part_63_21
    · exact alpha_part_63_22
    · exact alpha_part_63_23
    · exact alpha_part_63_24
    · exact alpha_part_63_25
    · exact alpha_part_63_26
    · exact alpha_part_63_27
    · exact alpha_part_63_28
    · exact alpha_part_63_29
    · exact alpha_part_63_30
    · exact alpha_part_63_31
    · exact alpha_part_63_32
    · exact alpha_part_63_33
    · exact alpha_part_63_34
    · exact alpha_part_63_35
    · exact alpha_part_63_36
    · exact alpha_part_63_37
    · exact alpha_part_63_38
    · exact alpha_part_63_39
    · exact alpha_part_63_40
    · exact alpha_part_63_41
    · exact alpha_part_63_42
    · exact alpha_part_63_43
    · exact alpha_part_63_44
    · exact alpha_part_63_45
    · exact alpha_part_63_46
    · exact alpha_part_63_47
    · exact alpha_part_63_48
    · exact alpha_part_63_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
