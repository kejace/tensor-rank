module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized584 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178687425856420096582854907 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_584 (col : Nat) : specialized584 col = jrNat 584 col := by
  rfl

def alphaSpecial584 (b : Nat) : Nat :=
  sumNat (fun j => (specialized584 (20*b+j) - if 584 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_584 (b : Nat) : alphaPart 584 b = alphaSpecial584 b := by
  unfold alphaPart alphaSpecial584
  simp only [specialized_correct_584]

theorem alpha_part_584_0 : alphaPart 584 0 = 5531647795887299631423295 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_1 : alphaPart 584 1 = 5857517492066328620800472 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_2 : alphaPart 584 2 = 4536224093219658332053746 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_3 : alphaPart 584 3 = 4314075474079602343925331 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_4 : alphaPart 584 4 = 5857350903451162573331651 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_5 : alphaPart 584 5 = 4744684009122854394731584 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_6 : alphaPart 584 6 = 6958558836745426159015762 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_7 : alphaPart 584 7 = 6018615135600030202250532 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_8 : alphaPart 584 8 = 4934092546494986207513732 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_9 : alphaPart 584 9 = 5305998113665434041244922 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_10 : alphaPart 584 10 = 5318532899386929823236627 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_11 : alphaPart 584 11 = 5085679885597701665198683 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_12 : alphaPart 584 12 = 5446991068763691644474852 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_13 : alphaPart 584 13 = 5182797566894732212626612 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_14 : alphaPart 584 14 = 4964762420811610165242752 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_15 : alphaPart 584 15 = 6902341458246688370030399 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_16 : alphaPart 584 16 = 4177275600088872958399774 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_17 : alphaPart 584 17 = 6197315205567086041858725 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_18 : alphaPart 584 18 = 5209175798954430413814664 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_19 : alphaPart 584 19 = 4182764939957541301908395 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_20 : alphaPart 584 20 = 4862942344457224176452633 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_21 : alphaPart 584 21 = 4551865895240192715985625 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_22 : alphaPart 584 22 = 3716504629203768104458784 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_23 : alphaPart 584 23 = 5159967864095114510428196 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_24 : alphaPart 584 24 = 4923169372128923588155189 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_25 : alphaPart 584 25 = 4575000624724250686318473 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_26 : alphaPart 584 26 = 4634573865582569997664486 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_27 : alphaPart 584 27 = 6141864730061272197438334 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_28 : alphaPart 584 28 = 5703269703535894664852060 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_29 : alphaPart 584 29 = 3843910104347945633626408 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_30 : alphaPart 584 30 = 4800722798219722355683273 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_31 : alphaPart 584 31 = 5361659733990580521091804 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_32 : alphaPart 584 32 = 4837786358815557725636413 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_33 : alphaPart 584 33 = 5509510299332740798945581 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_34 : alphaPart 584 34 = 4632954111054901324476665 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_35 : alphaPart 584 35 = 4782370187825346111588587 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_36 : alphaPart 584 36 = 3789406730541217548242703 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_37 : alphaPart 584 37 = 4670579917376556456297980 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_38 : alphaPart 584 38 = 4769515742658602099746273 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_39 : alphaPart 584 39 = 5230697274791634719008883 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_40 : alphaPart 584 40 = 5045866848733918748451863 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_41 : alphaPart 584 41 = 4101439177002039669199560 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_42 : alphaPart 584 42 = 5641615673037994969974694 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_43 : alphaPart 584 43 = 6723931448532918307637191 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_44 : alphaPart 584 44 = 6712342274982447799292954 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_45 : alphaPart 584 45 = 4420033964715174011158641 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_46 : alphaPart 584 46 = 4346767376556176598955437 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_47 : alphaPart 584 47 = 3847358618812509298906466 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_48 : alphaPart 584 48 = 3102340661579911422185808 := by
  rw [alpha_special_eq_584]
  decide +kernel
theorem alpha_part_584_49 : alphaPart 584 49 = 3448721492309112016899577 := by
  rw [alpha_special_eq_584]
  decide +kernel

def alphaValues584 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5531647795887299631423295 else (if b < 2 then 5857517492066328620800472 else 4536224093219658332053746)) else (if b < 4 then 4314075474079602343925331 else (if b < 5 then 5857350903451162573331651 else 4744684009122854394731584))) else (if b < 9 then (if b < 7 then 6958558836745426159015762 else (if b < 8 then 6018615135600030202250532 else 4934092546494986207513732)) else (if b < 10 then 5305998113665434041244922 else (if b < 11 then 5318532899386929823236627 else 5085679885597701665198683)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5446991068763691644474852 else (if b < 14 then 5182797566894732212626612 else 4964762420811610165242752)) else (if b < 16 then 6902341458246688370030399 else (if b < 17 then 4177275600088872958399774 else 6197315205567086041858725))) else (if b < 21 then (if b < 19 then 5209175798954430413814664 else (if b < 20 then 4182764939957541301908395 else 4862942344457224176452633)) else (if b < 23 then (if b < 22 then 4551865895240192715985625 else 3716504629203768104458784) else (if b < 24 then 5159967864095114510428196 else 4923169372128923588155189))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4575000624724250686318473 else (if b < 27 then 4634573865582569997664486 else 6141864730061272197438334)) else (if b < 29 then 5703269703535894664852060 else (if b < 30 then 3843910104347945633626408 else 4800722798219722355683273))) else (if b < 34 then (if b < 32 then 5361659733990580521091804 else (if b < 33 then 4837786358815557725636413 else 5509510299332740798945581)) else (if b < 35 then 4632954111054901324476665 else (if b < 36 then 4782370187825346111588587 else 3789406730541217548242703)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4670579917376556456297980 else (if b < 39 then 4769515742658602099746273 else 5230697274791634719008883)) else (if b < 41 then 5045866848733918748451863 else (if b < 42 then 4101439177002039669199560 else 5641615673037994969974694))) else (if b < 46 then (if b < 44 then 6723931448532918307637191 else (if b < 45 then 6712342274982447799292954 else 4420033964715174011158641)) else (if b < 48 then (if b < 47 then 4346767376556176598955437 else 3847358618812509298906466) else (if b < 49 then 3102340661579911422185808 else 3448721492309112016899577))))))

theorem alpha_row_584 : alphaRow 584 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 584 380000000000000000000000000 alphaValues584
  · intro b
    fin_cases b
    · exact alpha_part_584_0
    · exact alpha_part_584_1
    · exact alpha_part_584_2
    · exact alpha_part_584_3
    · exact alpha_part_584_4
    · exact alpha_part_584_5
    · exact alpha_part_584_6
    · exact alpha_part_584_7
    · exact alpha_part_584_8
    · exact alpha_part_584_9
    · exact alpha_part_584_10
    · exact alpha_part_584_11
    · exact alpha_part_584_12
    · exact alpha_part_584_13
    · exact alpha_part_584_14
    · exact alpha_part_584_15
    · exact alpha_part_584_16
    · exact alpha_part_584_17
    · exact alpha_part_584_18
    · exact alpha_part_584_19
    · exact alpha_part_584_20
    · exact alpha_part_584_21
    · exact alpha_part_584_22
    · exact alpha_part_584_23
    · exact alpha_part_584_24
    · exact alpha_part_584_25
    · exact alpha_part_584_26
    · exact alpha_part_584_27
    · exact alpha_part_584_28
    · exact alpha_part_584_29
    · exact alpha_part_584_30
    · exact alpha_part_584_31
    · exact alpha_part_584_32
    · exact alpha_part_584_33
    · exact alpha_part_584_34
    · exact alpha_part_584_35
    · exact alpha_part_584_36
    · exact alpha_part_584_37
    · exact alpha_part_584_38
    · exact alpha_part_584_39
    · exact alpha_part_584_40
    · exact alpha_part_584_41
    · exact alpha_part_584_42
    · exact alpha_part_584_43
    · exact alpha_part_584_44
    · exact alpha_part_584_45
    · exact alpha_part_584_46
    · exact alpha_part_584_47
    · exact alpha_part_584_48
    · exact alpha_part_584_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
