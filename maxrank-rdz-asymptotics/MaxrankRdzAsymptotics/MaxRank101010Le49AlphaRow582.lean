module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized582 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176908329575807785583985886 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_582 (col : Nat) : specialized582 col = jrNat 582 col := by
  rfl

def alphaSpecial582 (b : Nat) : Nat :=
  sumNat (fun j => (specialized582 (20*b+j) - if 582 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_582 (b : Nat) : alphaPart 582 b = alphaSpecial582 b := by
  unfold alphaPart alphaSpecial582
  simp only [specialized_correct_582]

theorem alpha_part_582_0 : alphaPart 582 0 = 5083304805944965488313174 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_1 : alphaPart 582 1 = 4606195673159087041074790 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_2 : alphaPart 582 2 = 4683640814502280153998149 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_3 : alphaPart 582 3 = 5284290782997708096053100 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_4 : alphaPart 582 4 = 4455092198553239141226354 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_5 : alphaPart 582 5 = 5034306485045206304732190 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_6 : alphaPart 582 6 = 4772405633883970481220730 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_7 : alphaPart 582 7 = 4514803537390402947688664 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_8 : alphaPart 582 8 = 3494927814881661731118492 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_9 : alphaPart 582 9 = 5016587880595517758651469 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_10 : alphaPart 582 10 = 4875237680315565701349047 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_11 : alphaPart 582 11 = 4484516651380851274032453 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_12 : alphaPart 582 12 = 5402063263100757047225952 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_13 : alphaPart 582 13 = 5627514129975183346315596 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_14 : alphaPart 582 14 = 4648078670988692548838921 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_15 : alphaPart 582 15 = 4042449921776323678323947 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_16 : alphaPart 582 16 = 4973425886339658837665972 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_17 : alphaPart 582 17 = 4996616156385496187817934 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_18 : alphaPart 582 18 = 5275181851855257758950679 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_19 : alphaPart 582 19 = 5229118624092004128907253 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_20 : alphaPart 582 20 = 3880779456918125874040886 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_21 : alphaPart 582 21 = 4952935677353210999160432 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_22 : alphaPart 582 22 = 5136035100770754762307510 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_23 : alphaPart 582 23 = 5120304033759122950321628 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_24 : alphaPart 582 24 = 5670284464967957646490084 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_25 : alphaPart 582 25 = 3621694538163743882454060 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_26 : alphaPart 582 26 = 4310209700371345822071040 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_27 : alphaPart 582 27 = 5748267073819020987336986 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_28 : alphaPart 582 28 = 3187811585654535317095534 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_29 : alphaPart 582 29 = 4721727081637369758357256 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_30 : alphaPart 582 30 = 4660409345230479857951352 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_31 : alphaPart 582 31 = 4578449983440912129477681 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_32 : alphaPart 582 32 = 5734896050132011093868454 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_33 : alphaPart 582 33 = 5091607424493865972472595 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_34 : alphaPart 582 34 = 5190394289950467850760713 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_35 : alphaPart 582 35 = 4624282941885393248782513 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_36 : alphaPart 582 36 = 4092718703533537477946421 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_37 : alphaPart 582 37 = 6430034920504429906159875 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_38 : alphaPart 582 38 = 5921699681613678152944549 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_39 : alphaPart 582 39 = 4962680883934489812118930 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_40 : alphaPart 582 40 = 4458016319097451253029215 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_41 : alphaPart 582 41 = 6126888697055725428191495 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_42 : alphaPart 582 42 = 5286140809643191714075210 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_43 : alphaPart 582 43 = 6603451969946763940967808 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_44 : alphaPart 582 44 = 5169098990304846302539891 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_45 : alphaPart 582 45 = 4993058037659352570623958 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_46 : alphaPart 582 46 = 4005783043899669543599868 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_47 : alphaPart 582 47 = 6927729617242150274336422 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_48 : alphaPart 582 48 = 4648717883783607781387032 := by
  rw [alpha_special_eq_582]
  decide +kernel
theorem alpha_part_582_49 : alphaPart 582 49 = 3422212769642238956256530 := by
  rw [alpha_special_eq_582]
  decide +kernel

def alphaValues582 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5083304805944965488313174 else (if b < 2 then 4606195673159087041074790 else 4683640814502280153998149)) else (if b < 4 then 5284290782997708096053100 else (if b < 5 then 4455092198553239141226354 else 5034306485045206304732190))) else (if b < 9 then (if b < 7 then 4772405633883970481220730 else (if b < 8 then 4514803537390402947688664 else 3494927814881661731118492)) else (if b < 10 then 5016587880595517758651469 else (if b < 11 then 4875237680315565701349047 else 4484516651380851274032453)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5402063263100757047225952 else (if b < 14 then 5627514129975183346315596 else 4648078670988692548838921)) else (if b < 16 then 4042449921776323678323947 else (if b < 17 then 4973425886339658837665972 else 4996616156385496187817934))) else (if b < 21 then (if b < 19 then 5275181851855257758950679 else (if b < 20 then 5229118624092004128907253 else 3880779456918125874040886)) else (if b < 23 then (if b < 22 then 4952935677353210999160432 else 5136035100770754762307510) else (if b < 24 then 5120304033759122950321628 else 5670284464967957646490084))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3621694538163743882454060 else (if b < 27 then 4310209700371345822071040 else 5748267073819020987336986)) else (if b < 29 then 3187811585654535317095534 else (if b < 30 then 4721727081637369758357256 else 4660409345230479857951352))) else (if b < 34 then (if b < 32 then 4578449983440912129477681 else (if b < 33 then 5734896050132011093868454 else 5091607424493865972472595)) else (if b < 35 then 5190394289950467850760713 else (if b < 36 then 4624282941885393248782513 else 4092718703533537477946421)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6430034920504429906159875 else (if b < 39 then 5921699681613678152944549 else 4962680883934489812118930)) else (if b < 41 then 4458016319097451253029215 else (if b < 42 then 6126888697055725428191495 else 5286140809643191714075210))) else (if b < 46 then (if b < 44 then 6603451969946763940967808 else (if b < 45 then 5169098990304846302539891 else 4993058037659352570623958)) else (if b < 48 then (if b < 47 then 4005783043899669543599868 else 6927729617242150274336422) else (if b < 49 then 4648717883783607781387032 else 3422212769642238956256530))))))

theorem alpha_row_582 : alphaRow 582 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 582 380000000000000000000000000 alphaValues582
  · intro b
    fin_cases b
    · exact alpha_part_582_0
    · exact alpha_part_582_1
    · exact alpha_part_582_2
    · exact alpha_part_582_3
    · exact alpha_part_582_4
    · exact alpha_part_582_5
    · exact alpha_part_582_6
    · exact alpha_part_582_7
    · exact alpha_part_582_8
    · exact alpha_part_582_9
    · exact alpha_part_582_10
    · exact alpha_part_582_11
    · exact alpha_part_582_12
    · exact alpha_part_582_13
    · exact alpha_part_582_14
    · exact alpha_part_582_15
    · exact alpha_part_582_16
    · exact alpha_part_582_17
    · exact alpha_part_582_18
    · exact alpha_part_582_19
    · exact alpha_part_582_20
    · exact alpha_part_582_21
    · exact alpha_part_582_22
    · exact alpha_part_582_23
    · exact alpha_part_582_24
    · exact alpha_part_582_25
    · exact alpha_part_582_26
    · exact alpha_part_582_27
    · exact alpha_part_582_28
    · exact alpha_part_582_29
    · exact alpha_part_582_30
    · exact alpha_part_582_31
    · exact alpha_part_582_32
    · exact alpha_part_582_33
    · exact alpha_part_582_34
    · exact alpha_part_582_35
    · exact alpha_part_582_36
    · exact alpha_part_582_37
    · exact alpha_part_582_38
    · exact alpha_part_582_39
    · exact alpha_part_582_40
    · exact alpha_part_582_41
    · exact alpha_part_582_42
    · exact alpha_part_582_43
    · exact alpha_part_582_44
    · exact alpha_part_582_45
    · exact alpha_part_582_46
    · exact alpha_part_582_47
    · exact alpha_part_582_48
    · exact alpha_part_582_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
