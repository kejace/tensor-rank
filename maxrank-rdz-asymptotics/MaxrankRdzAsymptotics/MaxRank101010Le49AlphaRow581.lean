module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized581 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178450993034224900262322577 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_581 (col : Nat) : specialized581 col = jrNat 581 col := by
  rfl

def alphaSpecial581 (b : Nat) : Nat :=
  sumNat (fun j => (specialized581 (20*b+j) - if 581 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_581 (b : Nat) : alphaPart 581 b = alphaSpecial581 b := by
  unfold alphaPart alphaSpecial581
  simp only [specialized_correct_581]

theorem alpha_part_581_0 : alphaPart 581 0 = 5460007684334510199358458 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_1 : alphaPart 581 1 = 4105872241455784817537170 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_2 : alphaPart 581 2 = 5263112040628650183592067 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_3 : alphaPart 581 3 = 4044960706694231411567782 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_4 : alphaPart 581 4 = 4911688600438091244665671 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_5 : alphaPart 581 5 = 6744927910205267783362384 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_6 : alphaPart 581 6 = 3395951142647014377572673 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_7 : alphaPart 581 7 = 5558563204596473677959336 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_8 : alphaPart 581 8 = 3674512070069997231618735 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_9 : alphaPart 581 9 = 6240009904352926629329771 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_10 : alphaPart 581 10 = 4245955150485924612994232 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_11 : alphaPart 581 11 = 5687103236180771855135210 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_12 : alphaPart 581 12 = 5297207980960618388641599 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_13 : alphaPart 581 13 = 5371991894940700306154233 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_14 : alphaPart 581 14 = 3355619747771058401185456 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_15 : alphaPart 581 15 = 3660912899754531553940574 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_16 : alphaPart 581 16 = 4686309099643499556235037 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_17 : alphaPart 581 17 = 5389250511673666884807283 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_18 : alphaPart 581 18 = 4432355818951270392309684 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_19 : alphaPart 581 19 = 6953997955601153762007432 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_20 : alphaPart 581 20 = 4205529345707365568166989 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_21 : alphaPart 581 21 = 5267123335026894548119389 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_22 : alphaPart 581 22 = 3960359944749623024656265 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_23 : alphaPart 581 23 = 3954795312005415314110181 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_24 : alphaPart 581 24 = 4915048832888236914094936 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_25 : alphaPart 581 25 = 5945251991357869035651295 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_26 : alphaPart 581 26 = 3513957784922393710744822 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_27 : alphaPart 581 27 = 5063803047817565714591280 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_28 : alphaPart 581 28 = 4879083530900531960678534 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_29 : alphaPart 581 29 = 4381715752054639083855084 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_30 : alphaPart 581 30 = 3613088771226204226648893 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_31 : alphaPart 581 31 = 5787378681376213228774073 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_32 : alphaPart 581 32 = 6415977950895501618390372 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_33 : alphaPart 581 33 = 6064745351248387262680220 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_34 : alphaPart 581 34 = 5278928789998142753045548 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_35 : alphaPart 581 35 = 4930484293963609265546721 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_36 : alphaPart 581 36 = 5375143723933830715420645 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_37 : alphaPart 581 37 = 5292674953215711908007078 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_38 : alphaPart 581 38 = 6013310592711982052585108 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_39 : alphaPart 581 39 = 6332274283106260264017247 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_40 : alphaPart 581 40 = 4643918093319380150017111 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_41 : alphaPart 581 41 = 7526505818721036032619104 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_42 : alphaPart 581 42 = 4754514507533878850243972 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_43 : alphaPart 581 43 = 3820275014906047880285482 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_44 : alphaPart 581 44 = 3279672664212838207766404 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_45 : alphaPart 581 45 = 4416489604962519464329327 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_46 : alphaPart 581 46 = 5413573465896724900184479 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_47 : alphaPart 581 47 = 4108855109743782036380864 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_48 : alphaPart 581 48 = 4241699907311053115359035 := by
  rw [alpha_special_eq_581]
  decide +kernel
theorem alpha_part_581_49 : alphaPart 581 49 = 3163261673762217319396472 := by
  rw [alpha_special_eq_581]
  decide +kernel

def alphaValues581 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5460007684334510199358458 else (if b < 2 then 4105872241455784817537170 else 5263112040628650183592067)) else (if b < 4 then 4044960706694231411567782 else (if b < 5 then 4911688600438091244665671 else 6744927910205267783362384))) else (if b < 9 then (if b < 7 then 3395951142647014377572673 else (if b < 8 then 5558563204596473677959336 else 3674512070069997231618735)) else (if b < 10 then 6240009904352926629329771 else (if b < 11 then 4245955150485924612994232 else 5687103236180771855135210)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5297207980960618388641599 else (if b < 14 then 5371991894940700306154233 else 3355619747771058401185456)) else (if b < 16 then 3660912899754531553940574 else (if b < 17 then 4686309099643499556235037 else 5389250511673666884807283))) else (if b < 21 then (if b < 19 then 4432355818951270392309684 else (if b < 20 then 6953997955601153762007432 else 4205529345707365568166989)) else (if b < 23 then (if b < 22 then 5267123335026894548119389 else 3960359944749623024656265) else (if b < 24 then 3954795312005415314110181 else 4915048832888236914094936))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5945251991357869035651295 else (if b < 27 then 3513957784922393710744822 else 5063803047817565714591280)) else (if b < 29 then 4879083530900531960678534 else (if b < 30 then 4381715752054639083855084 else 3613088771226204226648893))) else (if b < 34 then (if b < 32 then 5787378681376213228774073 else (if b < 33 then 6415977950895501618390372 else 6064745351248387262680220)) else (if b < 35 then 5278928789998142753045548 else (if b < 36 then 4930484293963609265546721 else 5375143723933830715420645)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5292674953215711908007078 else (if b < 39 then 6013310592711982052585108 else 6332274283106260264017247)) else (if b < 41 then 4643918093319380150017111 else (if b < 42 then 7526505818721036032619104 else 4754514507533878850243972))) else (if b < 46 then (if b < 44 then 3820275014906047880285482 else (if b < 45 then 3279672664212838207766404 else 4416489604962519464329327)) else (if b < 48 then (if b < 47 then 5413573465896724900184479 else 4108855109743782036380864) else (if b < 49 then 4241699907311053115359035 else 3163261673762217319396472))))))

theorem alpha_row_581 : alphaRow 581 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 581 380000000000000000000000000 alphaValues581
  · intro b
    fin_cases b
    · exact alpha_part_581_0
    · exact alpha_part_581_1
    · exact alpha_part_581_2
    · exact alpha_part_581_3
    · exact alpha_part_581_4
    · exact alpha_part_581_5
    · exact alpha_part_581_6
    · exact alpha_part_581_7
    · exact alpha_part_581_8
    · exact alpha_part_581_9
    · exact alpha_part_581_10
    · exact alpha_part_581_11
    · exact alpha_part_581_12
    · exact alpha_part_581_13
    · exact alpha_part_581_14
    · exact alpha_part_581_15
    · exact alpha_part_581_16
    · exact alpha_part_581_17
    · exact alpha_part_581_18
    · exact alpha_part_581_19
    · exact alpha_part_581_20
    · exact alpha_part_581_21
    · exact alpha_part_581_22
    · exact alpha_part_581_23
    · exact alpha_part_581_24
    · exact alpha_part_581_25
    · exact alpha_part_581_26
    · exact alpha_part_581_27
    · exact alpha_part_581_28
    · exact alpha_part_581_29
    · exact alpha_part_581_30
    · exact alpha_part_581_31
    · exact alpha_part_581_32
    · exact alpha_part_581_33
    · exact alpha_part_581_34
    · exact alpha_part_581_35
    · exact alpha_part_581_36
    · exact alpha_part_581_37
    · exact alpha_part_581_38
    · exact alpha_part_581_39
    · exact alpha_part_581_40
    · exact alpha_part_581_41
    · exact alpha_part_581_42
    · exact alpha_part_581_43
    · exact alpha_part_581_44
    · exact alpha_part_581_45
    · exact alpha_part_581_46
    · exact alpha_part_581_47
    · exact alpha_part_581_48
    · exact alpha_part_581_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
