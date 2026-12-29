module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized586 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178487268364724562430258552 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_586 (col : Nat) : specialized586 col = jrNat 586 col := by
  rfl

def alphaSpecial586 (b : Nat) : Nat :=
  sumNat (fun j => (specialized586 (20*b+j) - if 586 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_586 (b : Nat) : alphaPart 586 b = alphaSpecial586 b := by
  unfold alphaPart alphaSpecial586
  simp only [specialized_correct_586]

theorem alpha_part_586_0 : alphaPart 586 0 = 5983944388863663823610267 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_1 : alphaPart 586 1 = 5214068058480407860347119 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_2 : alphaPart 586 2 = 6457251780687648545723165 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_3 : alphaPart 586 3 = 5913984324324815873278129 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_4 : alphaPart 586 4 = 5898432661693531190076114 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_5 : alphaPart 586 5 = 5645405069380513770062660 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_6 : alphaPart 586 6 = 5426613960661477237487781 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_7 : alphaPart 586 7 = 6622112698544324402988827 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_8 : alphaPart 586 8 = 5377420307980403942942296 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_9 : alphaPart 586 9 = 6683309444521832090412982 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_10 : alphaPart 586 10 = 6053741255874236078534069 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_11 : alphaPart 586 11 = 5327271289706586398144445 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_12 : alphaPart 586 12 = 5714768866278988901139575 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_13 : alphaPart 586 13 = 6664656361954638308856787 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_14 : alphaPart 586 14 = 5123312844984975890866361 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_15 : alphaPart 586 15 = 6058768835011784654249034 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_16 : alphaPart 586 16 = 6282710459415170891158461 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_17 : alphaPart 586 17 = 7587647450663310489860163 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_18 : alphaPart 586 18 = 5740596589281188300716769 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_19 : alphaPart 586 19 = 5595711836370669003135952 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_20 : alphaPart 586 20 = 6327051287178913060730656 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_21 : alphaPart 586 21 = 4249194867193478827270321 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_22 : alphaPart 586 22 = 5956188794965683474145655 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_23 : alphaPart 586 23 = 5511986203482845478398926 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_24 : alphaPart 586 24 = 4932859859396623866739329 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_25 : alphaPart 586 25 = 6376794725268649768039508 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_26 : alphaPart 586 26 = 5674131516587923534914917 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_27 : alphaPart 586 27 = 6022936772949370055124812 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_28 : alphaPart 586 28 = 6579530729262277898316922 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_29 : alphaPart 586 29 = 7295640651226868967728354 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_30 : alphaPart 586 30 = 5106505909551089755379364 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_31 : alphaPart 586 31 = 5505484901882330906190428 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_32 : alphaPart 586 32 = 5897441448521628904691204 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_33 : alphaPart 586 33 = 6192765191708339985665028 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_34 : alphaPart 586 34 = 6258289195489698596979383 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_35 : alphaPart 586 35 = 5574373934403337237101293 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_36 : alphaPart 586 36 = 6251724625742102855074661 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_37 : alphaPart 586 37 = 5316959655143569752476949 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_38 : alphaPart 586 38 = 5670401019679741520834298 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_39 : alphaPart 586 39 = 5598529153183144389344290 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_40 : alphaPart 586 40 = 5170865779914637251682352 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_41 : alphaPart 586 41 = 5746540076693840193146580 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_42 : alphaPart 586 42 = 7055877241601511733301981 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_43 : alphaPart 586 43 = 4258134942592224680796579 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_44 : alphaPart 586 44 = 5312331460968987260081191 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_45 : alphaPart 586 45 = 5093864203677770015506695 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_46 : alphaPart 586 46 = 4918361701919851823507474 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_47 : alphaPart 586 47 = 6808934258303826802262239 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_48 : alphaPart 586 48 = 5589886098590141494524291 := by
  rw [alpha_special_eq_586]
  decide +kernel
theorem alpha_part_586_49 : alphaPart 586 49 = 4879419563659710178166226 := by
  rw [alpha_special_eq_586]
  decide +kernel

def alphaValues586 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5983944388863663823610267 else (if b < 2 then 5214068058480407860347119 else 6457251780687648545723165)) else (if b < 4 then 5913984324324815873278129 else (if b < 5 then 5898432661693531190076114 else 5645405069380513770062660))) else (if b < 9 then (if b < 7 then 5426613960661477237487781 else (if b < 8 then 6622112698544324402988827 else 5377420307980403942942296)) else (if b < 10 then 6683309444521832090412982 else (if b < 11 then 6053741255874236078534069 else 5327271289706586398144445)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5714768866278988901139575 else (if b < 14 then 6664656361954638308856787 else 5123312844984975890866361)) else (if b < 16 then 6058768835011784654249034 else (if b < 17 then 6282710459415170891158461 else 7587647450663310489860163))) else (if b < 21 then (if b < 19 then 5740596589281188300716769 else (if b < 20 then 5595711836370669003135952 else 6327051287178913060730656)) else (if b < 23 then (if b < 22 then 4249194867193478827270321 else 5956188794965683474145655) else (if b < 24 then 5511986203482845478398926 else 4932859859396623866739329))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6376794725268649768039508 else (if b < 27 then 5674131516587923534914917 else 6022936772949370055124812)) else (if b < 29 then 6579530729262277898316922 else (if b < 30 then 7295640651226868967728354 else 5106505909551089755379364))) else (if b < 34 then (if b < 32 then 5505484901882330906190428 else (if b < 33 then 5897441448521628904691204 else 6192765191708339985665028)) else (if b < 35 then 6258289195489698596979383 else (if b < 36 then 5574373934403337237101293 else 6251724625742102855074661)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5316959655143569752476949 else (if b < 39 then 5670401019679741520834298 else 5598529153183144389344290)) else (if b < 41 then 5170865779914637251682352 else (if b < 42 then 5746540076693840193146580 else 7055877241601511733301981))) else (if b < 46 then (if b < 44 then 4258134942592224680796579 else (if b < 45 then 5312331460968987260081191 else 5093864203677770015506695)) else (if b < 48 then (if b < 47 then 4918361701919851823507474 else 6808934258303826802262239) else (if b < 49 then 5589886098590141494524291 else 4879419563659710178166226))))))

theorem alpha_row_586 : alphaRow 586 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 586 380000000000000000000000000 alphaValues586
  · intro b
    fin_cases b
    · exact alpha_part_586_0
    · exact alpha_part_586_1
    · exact alpha_part_586_2
    · exact alpha_part_586_3
    · exact alpha_part_586_4
    · exact alpha_part_586_5
    · exact alpha_part_586_6
    · exact alpha_part_586_7
    · exact alpha_part_586_8
    · exact alpha_part_586_9
    · exact alpha_part_586_10
    · exact alpha_part_586_11
    · exact alpha_part_586_12
    · exact alpha_part_586_13
    · exact alpha_part_586_14
    · exact alpha_part_586_15
    · exact alpha_part_586_16
    · exact alpha_part_586_17
    · exact alpha_part_586_18
    · exact alpha_part_586_19
    · exact alpha_part_586_20
    · exact alpha_part_586_21
    · exact alpha_part_586_22
    · exact alpha_part_586_23
    · exact alpha_part_586_24
    · exact alpha_part_586_25
    · exact alpha_part_586_26
    · exact alpha_part_586_27
    · exact alpha_part_586_28
    · exact alpha_part_586_29
    · exact alpha_part_586_30
    · exact alpha_part_586_31
    · exact alpha_part_586_32
    · exact alpha_part_586_33
    · exact alpha_part_586_34
    · exact alpha_part_586_35
    · exact alpha_part_586_36
    · exact alpha_part_586_37
    · exact alpha_part_586_38
    · exact alpha_part_586_39
    · exact alpha_part_586_40
    · exact alpha_part_586_41
    · exact alpha_part_586_42
    · exact alpha_part_586_43
    · exact alpha_part_586_44
    · exact alpha_part_586_45
    · exact alpha_part_586_46
    · exact alpha_part_586_47
    · exact alpha_part_586_48
    · exact alpha_part_586_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
