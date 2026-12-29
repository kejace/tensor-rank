module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized588 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178442457426318177896790812 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_588 (col : Nat) : specialized588 col = jrNat 588 col := by
  rfl

def alphaSpecial588 (b : Nat) : Nat :=
  sumNat (fun j => (specialized588 (20*b+j) - if 588 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_588 (b : Nat) : alphaPart 588 b = alphaSpecial588 b := by
  unfold alphaPart alphaSpecial588
  simp only [specialized_correct_588]

theorem alpha_part_588_0 : alphaPart 588 0 = 4370116439866741620354643 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_1 : alphaPart 588 1 = 6192255492160856170038229 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_2 : alphaPart 588 2 = 4467782510227394306270148 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_3 : alphaPart 588 3 = 5922741150101385115228049 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_4 : alphaPart 588 4 = 7033150120584166185045903 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_5 : alphaPart 588 5 = 6358452021941266883323786 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_6 : alphaPart 588 6 = 5453141195084655692954460 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_7 : alphaPart 588 7 = 5576666370606106064250456 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_8 : alphaPart 588 8 = 4987331577017670079654288 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_9 : alphaPart 588 9 = 4601595108112279715509832 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_10 : alphaPart 588 10 = 5117043341703665268428273 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_11 : alphaPart 588 11 = 6608092818434634406648274 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_12 : alphaPart 588 12 = 7470157134816948489734464 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_13 : alphaPart 588 13 = 4254957511373329012131016 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_14 : alphaPart 588 14 = 4793605911751335111852108 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_15 : alphaPart 588 15 = 6196247082208575172340173 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_16 : alphaPart 588 16 = 5338157282675256368312182 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_17 : alphaPart 588 17 = 5699838022093627422077975 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_18 : alphaPart 588 18 = 8060130421301827413883682 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_19 : alphaPart 588 19 = 5498132948679959448086442 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_20 : alphaPart 588 20 = 7772138631633172710987133 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_21 : alphaPart 588 21 = 5058991778136257080329521 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_22 : alphaPart 588 22 = 5317852940465026015269935 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_23 : alphaPart 588 23 = 6452565680027618877294471 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_24 : alphaPart 588 24 = 3902295617922479818387946 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_25 : alphaPart 588 25 = 4410049842330207300876362 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_26 : alphaPart 588 26 = 6257326562596914939338227 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_27 : alphaPart 588 27 = 5487548814744624357354924 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_28 : alphaPart 588 28 = 4391019256994173311498096 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_29 : alphaPart 588 29 = 4600257691556976641927930 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_30 : alphaPart 588 30 = 4480267759115956804502361 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_31 : alphaPart 588 31 = 4780430659758004228191949 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_32 : alphaPart 588 32 = 5781823046306964130567220 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_33 : alphaPart 588 33 = 4446596459625898560378760 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_34 : alphaPart 588 34 = 5922724467451512876135646 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_35 : alphaPart 588 35 = 5055444168180149611756053 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_36 : alphaPart 588 36 = 7118968836540126188223716 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_37 : alphaPart 588 37 = 5686890469245520853353083 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_38 : alphaPart 588 38 = 7270643114744259319643385 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_39 : alphaPart 588 39 = 5325157912120713025669880 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_40 : alphaPart 588 40 = 5795758928988641731790738 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_41 : alphaPart 588 41 = 4761693693610617501321337 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_42 : alphaPart 588 42 = 5238455561082088347486315 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_43 : alphaPart 588 43 = 5561564653032238548375845 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_44 : alphaPart 588 44 = 6274432057325170018655057 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_45 : alphaPart 588 45 = 6605260265105752308432571 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_46 : alphaPart 588 46 = 5665859206719590919954079 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_47 : alphaPart 588 47 = 5719967955171393884714876 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_48 : alphaPart 588 48 = 4423680186428830938449155 := by
  rw [alpha_special_eq_588]
  decide +kernel
theorem alpha_part_588_49 : alphaPart 588 49 = 4854868457572752954032806 := by
  rw [alpha_special_eq_588]
  decide +kernel

def alphaValues588 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4370116439866741620354643 else (if b < 2 then 6192255492160856170038229 else 4467782510227394306270148)) else (if b < 4 then 5922741150101385115228049 else (if b < 5 then 7033150120584166185045903 else 6358452021941266883323786))) else (if b < 9 then (if b < 7 then 5453141195084655692954460 else (if b < 8 then 5576666370606106064250456 else 4987331577017670079654288)) else (if b < 10 then 4601595108112279715509832 else (if b < 11 then 5117043341703665268428273 else 6608092818434634406648274)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7470157134816948489734464 else (if b < 14 then 4254957511373329012131016 else 4793605911751335111852108)) else (if b < 16 then 6196247082208575172340173 else (if b < 17 then 5338157282675256368312182 else 5699838022093627422077975))) else (if b < 21 then (if b < 19 then 8060130421301827413883682 else (if b < 20 then 5498132948679959448086442 else 7772138631633172710987133)) else (if b < 23 then (if b < 22 then 5058991778136257080329521 else 5317852940465026015269935) else (if b < 24 then 6452565680027618877294471 else 3902295617922479818387946))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4410049842330207300876362 else (if b < 27 then 6257326562596914939338227 else 5487548814744624357354924)) else (if b < 29 then 4391019256994173311498096 else (if b < 30 then 4600257691556976641927930 else 4480267759115956804502361))) else (if b < 34 then (if b < 32 then 4780430659758004228191949 else (if b < 33 then 5781823046306964130567220 else 4446596459625898560378760)) else (if b < 35 then 5922724467451512876135646 else (if b < 36 then 5055444168180149611756053 else 7118968836540126188223716)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5686890469245520853353083 else (if b < 39 then 7270643114744259319643385 else 5325157912120713025669880)) else (if b < 41 then 5795758928988641731790738 else (if b < 42 then 4761693693610617501321337 else 5238455561082088347486315))) else (if b < 46 then (if b < 44 then 5561564653032238548375845 else (if b < 45 then 6274432057325170018655057 else 6605260265105752308432571)) else (if b < 48 then (if b < 47 then 5665859206719590919954079 else 5719967955171393884714876) else (if b < 49 then 4423680186428830938449155 else 4854868457572752954032806))))))

theorem alpha_row_588 : alphaRow 588 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 588 380000000000000000000000000 alphaValues588
  · intro b
    fin_cases b
    · exact alpha_part_588_0
    · exact alpha_part_588_1
    · exact alpha_part_588_2
    · exact alpha_part_588_3
    · exact alpha_part_588_4
    · exact alpha_part_588_5
    · exact alpha_part_588_6
    · exact alpha_part_588_7
    · exact alpha_part_588_8
    · exact alpha_part_588_9
    · exact alpha_part_588_10
    · exact alpha_part_588_11
    · exact alpha_part_588_12
    · exact alpha_part_588_13
    · exact alpha_part_588_14
    · exact alpha_part_588_15
    · exact alpha_part_588_16
    · exact alpha_part_588_17
    · exact alpha_part_588_18
    · exact alpha_part_588_19
    · exact alpha_part_588_20
    · exact alpha_part_588_21
    · exact alpha_part_588_22
    · exact alpha_part_588_23
    · exact alpha_part_588_24
    · exact alpha_part_588_25
    · exact alpha_part_588_26
    · exact alpha_part_588_27
    · exact alpha_part_588_28
    · exact alpha_part_588_29
    · exact alpha_part_588_30
    · exact alpha_part_588_31
    · exact alpha_part_588_32
    · exact alpha_part_588_33
    · exact alpha_part_588_34
    · exact alpha_part_588_35
    · exact alpha_part_588_36
    · exact alpha_part_588_37
    · exact alpha_part_588_38
    · exact alpha_part_588_39
    · exact alpha_part_588_40
    · exact alpha_part_588_41
    · exact alpha_part_588_42
    · exact alpha_part_588_43
    · exact alpha_part_588_44
    · exact alpha_part_588_45
    · exact alpha_part_588_46
    · exact alpha_part_588_47
    · exact alpha_part_588_48
    · exact alpha_part_588_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
