module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized83 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177940599675524123824118546 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_83 (col : Nat) : specialized83 col = jrNat 83 col := by
  rfl

def alphaSpecial83 (b : Nat) : Nat :=
  sumNat (fun j => (specialized83 (20*b+j) - if 83 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_83 (b : Nat) : alphaPart 83 b = alphaSpecial83 b := by
  unfold alphaPart alphaSpecial83
  simp only [specialized_correct_83]

theorem alpha_part_83_0 : alphaPart 83 0 = 4347232531094886505643752 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_1 : alphaPart 83 1 = 5090791250047488768601617 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_2 : alphaPart 83 2 = 3846677907618713714445031 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_3 : alphaPart 83 3 = 6504853202475189747710776 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_4 : alphaPart 83 4 = 5669632940778513180545400 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_5 : alphaPart 83 5 = 5124973944810247717052745 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_6 : alphaPart 83 6 = 5833766812844784575543645 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_7 : alphaPart 83 7 = 5336177144322113488412158 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_8 : alphaPart 83 8 = 5415442669631285476971860 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_9 : alphaPart 83 9 = 6381489641970120542219044 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_10 : alphaPart 83 10 = 4106602558045352834340568 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_11 : alphaPart 83 11 = 4073700742783290950855810 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_12 : alphaPart 83 12 = 3818222359174835710808571 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_13 : alphaPart 83 13 = 4037794481889295315363480 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_14 : alphaPart 83 14 = 4922042678854451657219994 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_15 : alphaPart 83 15 = 5547430435648259667658264 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_16 : alphaPart 83 16 = 4569934118659602994979004 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_17 : alphaPart 83 17 = 6669608633039521921721264 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_18 : alphaPart 83 18 = 5229244125592260505561429 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_19 : alphaPart 83 19 = 4907053050035660222874303 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_20 : alphaPart 83 20 = 4512270707808900792390236 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_21 : alphaPart 83 21 = 6844491131271329745718143 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_22 : alphaPart 83 22 = 4774548214925825600637956 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_23 : alphaPart 83 23 = 3371491722744155102430205 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_24 : alphaPart 83 24 = 4348519179431985152960755 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_25 : alphaPart 83 25 = 6571439151140092260966466 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_26 : alphaPart 83 26 = 4353913536829673936146772 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_27 : alphaPart 83 27 = 4852654480687744975524679 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_28 : alphaPart 83 28 = 3997285821882682067342472 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_29 : alphaPart 83 29 = 4482301559225987656853538 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_30 : alphaPart 83 30 = 7421905211552199448667529 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_31 : alphaPart 83 31 = 5650110226321572739023425 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_32 : alphaPart 83 32 = 4796964771372154740471395 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_33 : alphaPart 83 33 = 5682978937610398540111069 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_34 : alphaPart 83 34 = 7077481397348990978380061 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_35 : alphaPart 83 35 = 5152076110379509600020687 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_36 : alphaPart 83 36 = 3984203330563477101538988 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_37 : alphaPart 83 37 = 4463672041236654617966356 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_38 : alphaPart 83 38 = 6916622457126543138427066 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_39 : alphaPart 83 39 = 5851498289171718306424451 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_40 : alphaPart 83 40 = 5032609630163898830999566 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_41 : alphaPart 83 41 = 4655598483014079261538072 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_42 : alphaPart 83 42 = 5976867775823625358511376 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_43 : alphaPart 83 43 = 4251153802727654713310720 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_44 : alphaPart 83 44 = 4403115903510020824240589 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_45 : alphaPart 83 45 = 4662042708931831805917352 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_46 : alphaPart 83 46 = 4772295073125474413910000 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_47 : alphaPart 83 47 = 5646803522008967988015836 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_48 : alphaPart 83 48 = 3936782666244216185326893 := by
  rw [alpha_special_eq_83]
  decide +kernel
theorem alpha_part_83_49 : alphaPart 83 49 = 6151847679490745554084244 := by
  rw [alpha_special_eq_83]
  decide +kernel

def alphaValues83 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4347232531094886505643752 else (if b < 2 then 5090791250047488768601617 else 3846677907618713714445031)) else (if b < 4 then 6504853202475189747710776 else (if b < 5 then 5669632940778513180545400 else 5124973944810247717052745))) else (if b < 9 then (if b < 7 then 5833766812844784575543645 else (if b < 8 then 5336177144322113488412158 else 5415442669631285476971860)) else (if b < 10 then 6381489641970120542219044 else (if b < 11 then 4106602558045352834340568 else 4073700742783290950855810)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3818222359174835710808571 else (if b < 14 then 4037794481889295315363480 else 4922042678854451657219994)) else (if b < 16 then 5547430435648259667658264 else (if b < 17 then 4569934118659602994979004 else 6669608633039521921721264))) else (if b < 21 then (if b < 19 then 5229244125592260505561429 else (if b < 20 then 4907053050035660222874303 else 4512270707808900792390236)) else (if b < 23 then (if b < 22 then 6844491131271329745718143 else 4774548214925825600637956) else (if b < 24 then 3371491722744155102430205 else 4348519179431985152960755))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6571439151140092260966466 else (if b < 27 then 4353913536829673936146772 else 4852654480687744975524679)) else (if b < 29 then 3997285821882682067342472 else (if b < 30 then 4482301559225987656853538 else 7421905211552199448667529))) else (if b < 34 then (if b < 32 then 5650110226321572739023425 else (if b < 33 then 4796964771372154740471395 else 5682978937610398540111069)) else (if b < 35 then 7077481397348990978380061 else (if b < 36 then 5152076110379509600020687 else 3984203330563477101538988)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4463672041236654617966356 else (if b < 39 then 6916622457126543138427066 else 5851498289171718306424451)) else (if b < 41 then 5032609630163898830999566 else (if b < 42 then 4655598483014079261538072 else 5976867775823625358511376))) else (if b < 46 then (if b < 44 then 4251153802727654713310720 else (if b < 45 then 4403115903510020824240589 else 4662042708931831805917352)) else (if b < 48 then (if b < 47 then 4772295073125474413910000 else 5646803522008967988015836) else (if b < 49 then 3936782666244216185326893 else 6151847679490745554084244))))))

theorem alpha_row_83 : alphaRow 83 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 83 380000000000000000000000000 alphaValues83
  · intro b
    fin_cases b
    · exact alpha_part_83_0
    · exact alpha_part_83_1
    · exact alpha_part_83_2
    · exact alpha_part_83_3
    · exact alpha_part_83_4
    · exact alpha_part_83_5
    · exact alpha_part_83_6
    · exact alpha_part_83_7
    · exact alpha_part_83_8
    · exact alpha_part_83_9
    · exact alpha_part_83_10
    · exact alpha_part_83_11
    · exact alpha_part_83_12
    · exact alpha_part_83_13
    · exact alpha_part_83_14
    · exact alpha_part_83_15
    · exact alpha_part_83_16
    · exact alpha_part_83_17
    · exact alpha_part_83_18
    · exact alpha_part_83_19
    · exact alpha_part_83_20
    · exact alpha_part_83_21
    · exact alpha_part_83_22
    · exact alpha_part_83_23
    · exact alpha_part_83_24
    · exact alpha_part_83_25
    · exact alpha_part_83_26
    · exact alpha_part_83_27
    · exact alpha_part_83_28
    · exact alpha_part_83_29
    · exact alpha_part_83_30
    · exact alpha_part_83_31
    · exact alpha_part_83_32
    · exact alpha_part_83_33
    · exact alpha_part_83_34
    · exact alpha_part_83_35
    · exact alpha_part_83_36
    · exact alpha_part_83_37
    · exact alpha_part_83_38
    · exact alpha_part_83_39
    · exact alpha_part_83_40
    · exact alpha_part_83_41
    · exact alpha_part_83_42
    · exact alpha_part_83_43
    · exact alpha_part_83_44
    · exact alpha_part_83_45
    · exact alpha_part_83_46
    · exact alpha_part_83_47
    · exact alpha_part_83_48
    · exact alpha_part_83_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
