module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized388 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177222771689192758707161155 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_388 (col : Nat) : specialized388 col = jrNat 388 col := by
  rfl

def alphaSpecial388 (b : Nat) : Nat :=
  sumNat (fun j => (specialized388 (20*b+j) - if 388 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_388 (b : Nat) : alphaPart 388 b = alphaSpecial388 b := by
  unfold alphaPart alphaSpecial388
  simp only [specialized_correct_388]

theorem alpha_part_388_0 : alphaPart 388 0 = 5759745059339855315700051 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_1 : alphaPart 388 1 = 5529084494978637568053591 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_2 : alphaPart 388 2 = 6449004958923270530298930 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_3 : alphaPart 388 3 = 5618414553164552143186001 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_4 : alphaPart 388 4 = 6682928829040588759587701 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_5 : alphaPart 388 5 = 6019451821340455390701327 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_6 : alphaPart 388 6 = 7140654070363002277592376 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_7 : alphaPart 388 7 = 4996893353180031865658963 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_8 : alphaPart 388 8 = 5135096233541022841911920 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_9 : alphaPart 388 9 = 5519542664394805982071925 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_10 : alphaPart 388 10 = 5414497752361735937526111 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_11 : alphaPart 388 11 = 7788537190189366627383613 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_12 : alphaPart 388 12 = 6552455368108355871738754 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_13 : alphaPart 388 13 = 4355071351875938393844941 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_14 : alphaPart 388 14 = 3918253912137553329384776 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_15 : alphaPart 388 15 = 5418730839027892794758455 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_16 : alphaPart 388 16 = 6385861577005486499507905 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_17 : alphaPart 388 17 = 5543110726740715767578649 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_18 : alphaPart 388 18 = 6718687274459995328201096 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_19 : alphaPart 388 19 = 5784829327301268226505441 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_20 : alphaPart 388 20 = 6333642946440318251990613 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_21 : alphaPart 388 21 = 4558791433108536004472897 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_22 : alphaPart 388 22 = 6065007049035026839897243 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_23 : alphaPart 388 23 = 4198527594894369060063760 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_24 : alphaPart 388 24 = 6564903282325790678917605 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_25 : alphaPart 388 25 = 6399828041497241173117049 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_26 : alphaPart 388 26 = 3948652039903352703465861 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_27 : alphaPart 388 27 = 7328693842059176656860188 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_28 : alphaPart 388 28 = 5834141201621811221598102 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_29 : alphaPart 388 29 = 6580969861675799079737531 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_30 : alphaPart 388 30 = 5711367383495151160869811 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_31 : alphaPart 388 31 = 5812358873037854725929175 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_32 : alphaPart 388 32 = 5830079702376880435299584 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_33 : alphaPart 388 33 = 4309306904509296588990284 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_34 : alphaPart 388 34 = 5564536706805698628093547 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_35 : alphaPart 388 35 = 5626553531432935213069704 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_36 : alphaPart 388 36 = 4738133602600463212495999 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_37 : alphaPart 388 37 = 7032961018830226789304261 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_38 : alphaPart 388 38 = 6150855561201082517868957 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_39 : alphaPart 388 39 = 7146905573074825748593827 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_40 : alphaPart 388 40 = 5248671202889259612542792 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_41 : alphaPart 388 41 = 6164930597452345011649081 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_42 : alphaPart 388 42 = 6908668950276083628978444 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_43 : alphaPart 388 43 = 5419327275793424590714627 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_44 : alphaPart 388 44 = 6902593229857661579597350 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_45 : alphaPart 388 45 = 5864414700211794956976660 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_46 : alphaPart 388 46 = 7758001388957535715097664 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_47 : alphaPart 388 47 = 6577605817840036870607438 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_48 : alphaPart 388 48 = 6163701420573539434820925 := by
  rw [alpha_special_eq_388]
  decide +kernel
theorem alpha_part_388_49 : alphaPart 388 49 = 6450271747422241781605924 := by
  rw [alpha_special_eq_388]
  decide +kernel

def alphaValues388 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5759745059339855315700051 else (if b < 2 then 5529084494978637568053591 else 6449004958923270530298930)) else (if b < 4 then 5618414553164552143186001 else (if b < 5 then 6682928829040588759587701 else 6019451821340455390701327))) else (if b < 9 then (if b < 7 then 7140654070363002277592376 else (if b < 8 then 4996893353180031865658963 else 5135096233541022841911920)) else (if b < 10 then 5519542664394805982071925 else (if b < 11 then 5414497752361735937526111 else 7788537190189366627383613)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6552455368108355871738754 else (if b < 14 then 4355071351875938393844941 else 3918253912137553329384776)) else (if b < 16 then 5418730839027892794758455 else (if b < 17 then 6385861577005486499507905 else 5543110726740715767578649))) else (if b < 21 then (if b < 19 then 6718687274459995328201096 else (if b < 20 then 5784829327301268226505441 else 6333642946440318251990613)) else (if b < 23 then (if b < 22 then 4558791433108536004472897 else 6065007049035026839897243) else (if b < 24 then 4198527594894369060063760 else 6564903282325790678917605))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6399828041497241173117049 else (if b < 27 then 3948652039903352703465861 else 7328693842059176656860188)) else (if b < 29 then 5834141201621811221598102 else (if b < 30 then 6580969861675799079737531 else 5711367383495151160869811))) else (if b < 34 then (if b < 32 then 5812358873037854725929175 else (if b < 33 then 5830079702376880435299584 else 4309306904509296588990284)) else (if b < 35 then 5564536706805698628093547 else (if b < 36 then 5626553531432935213069704 else 4738133602600463212495999)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7032961018830226789304261 else (if b < 39 then 6150855561201082517868957 else 7146905573074825748593827)) else (if b < 41 then 5248671202889259612542792 else (if b < 42 then 6164930597452345011649081 else 6908668950276083628978444))) else (if b < 46 then (if b < 44 then 5419327275793424590714627 else (if b < 45 then 6902593229857661579597350 else 5864414700211794956976660)) else (if b < 48 then (if b < 47 then 7758001388957535715097664 else 6577605817840036870607438) else (if b < 49 then 6163701420573539434820925 else 6450271747422241781605924))))))

theorem alpha_row_388 : alphaRow 388 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 388 380000000000000000000000000 alphaValues388
  · intro b
    fin_cases b
    · exact alpha_part_388_0
    · exact alpha_part_388_1
    · exact alpha_part_388_2
    · exact alpha_part_388_3
    · exact alpha_part_388_4
    · exact alpha_part_388_5
    · exact alpha_part_388_6
    · exact alpha_part_388_7
    · exact alpha_part_388_8
    · exact alpha_part_388_9
    · exact alpha_part_388_10
    · exact alpha_part_388_11
    · exact alpha_part_388_12
    · exact alpha_part_388_13
    · exact alpha_part_388_14
    · exact alpha_part_388_15
    · exact alpha_part_388_16
    · exact alpha_part_388_17
    · exact alpha_part_388_18
    · exact alpha_part_388_19
    · exact alpha_part_388_20
    · exact alpha_part_388_21
    · exact alpha_part_388_22
    · exact alpha_part_388_23
    · exact alpha_part_388_24
    · exact alpha_part_388_25
    · exact alpha_part_388_26
    · exact alpha_part_388_27
    · exact alpha_part_388_28
    · exact alpha_part_388_29
    · exact alpha_part_388_30
    · exact alpha_part_388_31
    · exact alpha_part_388_32
    · exact alpha_part_388_33
    · exact alpha_part_388_34
    · exact alpha_part_388_35
    · exact alpha_part_388_36
    · exact alpha_part_388_37
    · exact alpha_part_388_38
    · exact alpha_part_388_39
    · exact alpha_part_388_40
    · exact alpha_part_388_41
    · exact alpha_part_388_42
    · exact alpha_part_388_43
    · exact alpha_part_388_44
    · exact alpha_part_388_45
    · exact alpha_part_388_46
    · exact alpha_part_388_47
    · exact alpha_part_388_48
    · exact alpha_part_388_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
