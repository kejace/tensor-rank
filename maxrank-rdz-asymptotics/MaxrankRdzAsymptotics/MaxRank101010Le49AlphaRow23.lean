module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized23 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204317052759232404908550 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r983 col / rDen col % 65536))) + (1229024946494573238873556 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r993 col / rDen col % 65536))) + (1438268458707802269175216 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1003 col / rDen col % 65536))) + (1192531567960901997796841 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1013 col / rDen col % 65536))) + (1201563536299953976173676 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1023 col / rDen col % 65536))) + (997518297123758846634433 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1033 col / rDen col % 65536))) + (1283721021469023117421389 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1043 col / rDen col % 65536))) + (1277839049897332159122001 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1053 col / rDen col % 65536))) + (1211806857684571901589664 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1063 col / rDen col % 65536))) + (1196303318712667026271138 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1073 col / rDen col % 65536))) + (1120804430782091067753826 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1083 col / rDen col % 65536))) + (1181072305071963961465744 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1093 col / rDen col % 65536))) + (1351993321163978358425106 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1103 col / rDen col % 65536))) + (1248908005021026564870576 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1113 col / rDen col % 65536))) + (1130303100750258922823560 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1123 col / rDen col % 65536))) + (1376265480827642438748334 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1133 col / rDen col % 65536))) + (1221344608264775963330200 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1143 col / rDen col % 65536))) + (1287645283615499843159654 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1153 col / rDen col % 65536))) + (1178518291466579099499187 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1163 col / rDen col % 65536))) + (1234053751915386979154572 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1173 col / rDen col % 65536))) + (1229516930953765917383747 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1183 col / rDen col % 65536))) + (1275895973793061265278756 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1193 col / rDen col % 65536))) + (1244200062846244253291742 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1203 col / rDen col % 65536))) + (1109193141171405161245132 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1213 col / rDen col % 65536))) + (1294839338996032245980205 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1223 col / rDen col % 65536))) + (1005497888542391316418995 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1233 col / rDen col % 65536))) + (1206613227663325630861916 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1243 col / rDen col % 65536))) + (1045264429390298647314163 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1253 col / rDen col % 65536))) + (1065907211361103807048084 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1263 col / rDen col % 65536))) + (1219789335993403224102591 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1273 col / rDen col % 65536))) + (1235064219957169876590368 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1283 col / rDen col % 65536))) + (1010282215305015215584508 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1293 col / rDen col % 65536))) + (1183301276093058387532519 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1303 col / rDen col % 65536))) + (1225522160635602418490232 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1313 col / rDen col % 65536))) + (1209092977575888885263188 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1323 col / rDen col % 65536))) + (1282504309702443537311866 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1333 col / rDen col % 65536))) + (1184015212936172025777312 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1343 col / rDen col % 65536))) + (1236509382765487479923344 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1353 col / rDen col % 65536))) + (1210996775775964179606712 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1363 col / rDen col % 65536))) + (1226632142849692061674706 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1373 col / rDen col % 65536))) + (1259617518343598979826614 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1383 col / rDen col % 65536))) + (1168764252025260505072120 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1393 col / rDen col % 65536))) + (1236043982108009002484992 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1403 col / rDen col % 65536))) + (1021681941958064070453401 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1413 col / rDen col % 65536))) + (1204322615524040574550048 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1423 col / rDen col % 65536))) + (1204897380560396069353984 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1433 col / rDen col % 65536))) + (1212948377248778607220973 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1443 col / rDen col % 65536))) + (1219783380571972735772786 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1453 col / rDen col % 65536))) + (1122479178406203751176836 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177643951362387592199373756 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_23 (col : Nat) : specialized23 col = jrNat 23 col := by
  rfl

def alphaSpecial23 (b : Nat) : Nat :=
  sumNat (fun j => (specialized23 (20*b+j) - if 23 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_23 (b : Nat) : alphaPart 23 b = alphaSpecial23 b := by
  unfold alphaPart alphaSpecial23
  simp only [specialized_correct_23]

theorem alpha_part_23_0 : alphaPart 23 0 = 5815873906659447045067122 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_1 : alphaPart 23 1 = 6174808652736317325116693 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_2 : alphaPart 23 2 = 5290895659182156260240045 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_3 : alphaPart 23 3 = 4759258615952526782598129 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_4 : alphaPart 23 4 = 6734490396136159733529453 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_5 : alphaPart 23 5 = 5116606700595669503305513 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_6 : alphaPart 23 6 = 4978040282790451371127008 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_7 : alphaPart 23 7 = 5421640054132508869590714 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_8 : alphaPart 23 8 = 6724964125420632640971540 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_9 : alphaPart 23 9 = 7496322427613339295087707 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_10 : alphaPart 23 10 = 5215786396765641539176051 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_11 : alphaPart 23 11 = 5316918729091787909503068 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_12 : alphaPart 23 12 = 4232440971794775874101210 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_13 : alphaPart 23 13 = 3338353125707616172365652 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_14 : alphaPart 23 14 = 3787284765163901863211902 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_15 : alphaPart 23 15 = 6408714714039332909407133 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_16 : alphaPart 23 16 = 4015969017471855243210663 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_17 : alphaPart 23 17 = 5089084911901056436903562 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_18 : alphaPart 23 18 = 5536756035305940298255151 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_19 : alphaPart 23 19 = 4310599689430562753844480 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_20 : alphaPart 23 20 = 5674316214066122496735982 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_21 : alphaPart 23 21 = 6569215580179337195929434 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_22 : alphaPart 23 22 = 6922991816764923395137705 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_23 : alphaPart 23 23 = 4913085019043737438876156 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_24 : alphaPart 23 24 = 7892521333240629271039247 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_25 : alphaPart 23 25 = 3054975569439465396454990 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_26 : alphaPart 23 26 = 4999860447122722031513093 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_27 : alphaPart 23 27 = 5481764477667434828221838 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_28 : alphaPart 23 28 = 5199461967391586673025308 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_29 : alphaPart 23 29 = 4200829986254506375453996 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_30 : alphaPart 23 30 = 2388139580039874021299589 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_31 : alphaPart 23 31 = 5256567032354851000878282 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_32 : alphaPart 23 32 = 4920455142561772632866456 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_33 : alphaPart 23 33 = 4156710105631732711616993 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_34 : alphaPart 23 34 = 4747301014080990346864585 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_35 : alphaPart 23 35 = 5907727130895376050089429 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_36 : alphaPart 23 36 = 5571288724076623783270923 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_37 : alphaPart 23 37 = 6219930359242805865321888 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_38 : alphaPart 23 38 = 3952433215909387699554444 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_39 : alphaPart 23 39 = 5037267159870686966020111 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_40 : alphaPart 23 40 = 4480061833244432698384876 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_41 : alphaPart 23 41 = 4737261601909883279474473 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_42 : alphaPart 23 42 = 4049455719329546734689567 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_43 : alphaPart 23 43 = 4080510191700192082148643 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_44 : alphaPart 23 44 = 6633319374777295741204863 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_45 : alphaPart 23 45 = 4459807253189095574231547 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_46 : alphaPart 23 46 = 4491515741035806691227666 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_47 : alphaPart 23 47 = 6862486958795799844463211 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_48 : alphaPart 23 48 = 5614158680796910645333695 := by
  rw [alpha_special_eq_23]
  decide +kernel
theorem alpha_part_23_49 : alphaPart 23 49 = 5961468526484532219806960 := by
  rw [alpha_special_eq_23]
  decide +kernel

def alphaValues23 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5815873906659447045067122 else (if b < 2 then 6174808652736317325116693 else 5290895659182156260240045)) else (if b < 4 then 4759258615952526782598129 else (if b < 5 then 6734490396136159733529453 else 5116606700595669503305513))) else (if b < 9 then (if b < 7 then 4978040282790451371127008 else (if b < 8 then 5421640054132508869590714 else 6724964125420632640971540)) else (if b < 10 then 7496322427613339295087707 else (if b < 11 then 5215786396765641539176051 else 5316918729091787909503068)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4232440971794775874101210 else (if b < 14 then 3338353125707616172365652 else 3787284765163901863211902)) else (if b < 16 then 6408714714039332909407133 else (if b < 17 then 4015969017471855243210663 else 5089084911901056436903562))) else (if b < 21 then (if b < 19 then 5536756035305940298255151 else (if b < 20 then 4310599689430562753844480 else 5674316214066122496735982)) else (if b < 23 then (if b < 22 then 6569215580179337195929434 else 6922991816764923395137705) else (if b < 24 then 4913085019043737438876156 else 7892521333240629271039247))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3054975569439465396454990 else (if b < 27 then 4999860447122722031513093 else 5481764477667434828221838)) else (if b < 29 then 5199461967391586673025308 else (if b < 30 then 4200829986254506375453996 else 2388139580039874021299589))) else (if b < 34 then (if b < 32 then 5256567032354851000878282 else (if b < 33 then 4920455142561772632866456 else 4156710105631732711616993)) else (if b < 35 then 4747301014080990346864585 else (if b < 36 then 5907727130895376050089429 else 5571288724076623783270923)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6219930359242805865321888 else (if b < 39 then 3952433215909387699554444 else 5037267159870686966020111)) else (if b < 41 then 4480061833244432698384876 else (if b < 42 then 4737261601909883279474473 else 4049455719329546734689567))) else (if b < 46 then (if b < 44 then 4080510191700192082148643 else (if b < 45 then 6633319374777295741204863 else 4459807253189095574231547)) else (if b < 48 then (if b < 47 then 4491515741035806691227666 else 6862486958795799844463211) else (if b < 49 then 5614158680796910645333695 else 5961468526484532219806960))))))

theorem alpha_row_23 : alphaRow 23 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 23 380000000000000000000000000 alphaValues23
  · intro b
    fin_cases b
    · exact alpha_part_23_0
    · exact alpha_part_23_1
    · exact alpha_part_23_2
    · exact alpha_part_23_3
    · exact alpha_part_23_4
    · exact alpha_part_23_5
    · exact alpha_part_23_6
    · exact alpha_part_23_7
    · exact alpha_part_23_8
    · exact alpha_part_23_9
    · exact alpha_part_23_10
    · exact alpha_part_23_11
    · exact alpha_part_23_12
    · exact alpha_part_23_13
    · exact alpha_part_23_14
    · exact alpha_part_23_15
    · exact alpha_part_23_16
    · exact alpha_part_23_17
    · exact alpha_part_23_18
    · exact alpha_part_23_19
    · exact alpha_part_23_20
    · exact alpha_part_23_21
    · exact alpha_part_23_22
    · exact alpha_part_23_23
    · exact alpha_part_23_24
    · exact alpha_part_23_25
    · exact alpha_part_23_26
    · exact alpha_part_23_27
    · exact alpha_part_23_28
    · exact alpha_part_23_29
    · exact alpha_part_23_30
    · exact alpha_part_23_31
    · exact alpha_part_23_32
    · exact alpha_part_23_33
    · exact alpha_part_23_34
    · exact alpha_part_23_35
    · exact alpha_part_23_36
    · exact alpha_part_23_37
    · exact alpha_part_23_38
    · exact alpha_part_23_39
    · exact alpha_part_23_40
    · exact alpha_part_23_41
    · exact alpha_part_23_42
    · exact alpha_part_23_43
    · exact alpha_part_23_44
    · exact alpha_part_23_45
    · exact alpha_part_23_46
    · exact alpha_part_23_47
    · exact alpha_part_23_48
    · exact alpha_part_23_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
