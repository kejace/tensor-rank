module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized386 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178233097338173426367685516 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_386 (col : Nat) : specialized386 col = jrNat 386 col := by
  rfl

def alphaSpecial386 (b : Nat) : Nat :=
  sumNat (fun j => (specialized386 (20*b+j) - if 386 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_386 (b : Nat) : alphaPart 386 b = alphaSpecial386 b := by
  unfold alphaPart alphaSpecial386
  simp only [specialized_correct_386]

theorem alpha_part_386_0 : alphaPart 386 0 = 6925006644363639528431701 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_1 : alphaPart 386 1 = 8179364817795154332610672 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_2 : alphaPart 386 2 = 6314736053901992240511941 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_3 : alphaPart 386 3 = 5647146174722113017129652 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_4 : alphaPart 386 4 = 5086555529880848574005582 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_5 : alphaPart 386 5 = 5518409706236781584697810 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_6 : alphaPart 386 6 = 6724804893198005314968563 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_7 : alphaPart 386 7 = 5611934986330017673130808 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_8 : alphaPart 386 8 = 6898828554414768716265829 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_9 : alphaPart 386 9 = 5787112375203143801118364 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_10 : alphaPart 386 10 = 5741323177413436794423622 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_11 : alphaPart 386 11 = 6636622778655123411299789 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_12 : alphaPart 386 12 = 7578235473134713769902002 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_13 : alphaPart 386 13 = 4992508920953628890455712 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_14 : alphaPart 386 14 = 6543682548194747815711728 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_15 : alphaPart 386 15 = 6319040854892107620013811 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_16 : alphaPart 386 16 = 7194701082334428651399723 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_17 : alphaPart 386 17 = 4932640340947450434255352 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_18 : alphaPart 386 18 = 6770117122842525194499491 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_19 : alphaPart 386 19 = 7241278213976337371966803 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_20 : alphaPart 386 20 = 4602715265432418239254538 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_21 : alphaPart 386 21 = 7042589888573686184482064 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_22 : alphaPart 386 22 = 6025915601338196189824984 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_23 : alphaPart 386 23 = 5004337261736704952884673 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_24 : alphaPart 386 24 = 6335626823559944943950981 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_25 : alphaPart 386 25 = 7845240494558649188780745 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_26 : alphaPart 386 26 = 5643307310346352341200636 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_27 : alphaPart 386 27 = 5822683041889190398235842 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_28 : alphaPart 386 28 = 5960920745449836256758188 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_29 : alphaPart 386 29 = 6417531306930461712780324 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_30 : alphaPart 386 30 = 6071742314608230559711439 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_31 : alphaPart 386 31 = 5356824283952418846050395 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_32 : alphaPart 386 32 = 7804677244595864908368833 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_33 : alphaPart 386 33 = 9965637328852776020966712 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_34 : alphaPart 386 34 = 6389473458694441927621323 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_35 : alphaPart 386 35 = 7747441082625325210598877 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_36 : alphaPart 386 36 = 6306064436185929660753135 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_37 : alphaPart 386 37 = 5938086421514026298129412 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_38 : alphaPart 386 38 = 6825814581320082581300204 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_39 : alphaPart 386 39 = 5737244208900737783669590 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_40 : alphaPart 386 40 = 6972999730616512404050303 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_41 : alphaPart 386 41 = 6213262094525979368492554 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_42 : alphaPart 386 42 = 5664854541181563445023832 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_43 : alphaPart 386 43 = 6409878458960993872571191 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_44 : alphaPart 386 44 = 5356352593064532944418282 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_45 : alphaPart 386 45 = 8552255064410393915696320 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_46 : alphaPart 386 46 = 5055352769192199776219960 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_47 : alphaPart 386 47 = 9355791767766399006125484 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_48 : alphaPart 386 48 = 7212262903764486817194709 := by
  rw [alpha_special_eq_386]
  decide +kernel
theorem alpha_part_386_49 : alphaPart 386 49 = 6122630794367658998237180 := by
  rw [alpha_special_eq_386]
  decide +kernel

def alphaValues386 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6925006644363639528431701 else (if b < 2 then 8179364817795154332610672 else 6314736053901992240511941)) else (if b < 4 then 5647146174722113017129652 else (if b < 5 then 5086555529880848574005582 else 5518409706236781584697810))) else (if b < 9 then (if b < 7 then 6724804893198005314968563 else (if b < 8 then 5611934986330017673130808 else 6898828554414768716265829)) else (if b < 10 then 5787112375203143801118364 else (if b < 11 then 5741323177413436794423622 else 6636622778655123411299789)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7578235473134713769902002 else (if b < 14 then 4992508920953628890455712 else 6543682548194747815711728)) else (if b < 16 then 6319040854892107620013811 else (if b < 17 then 7194701082334428651399723 else 4932640340947450434255352))) else (if b < 21 then (if b < 19 then 6770117122842525194499491 else (if b < 20 then 7241278213976337371966803 else 4602715265432418239254538)) else (if b < 23 then (if b < 22 then 7042589888573686184482064 else 6025915601338196189824984) else (if b < 24 then 5004337261736704952884673 else 6335626823559944943950981))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7845240494558649188780745 else (if b < 27 then 5643307310346352341200636 else 5822683041889190398235842)) else (if b < 29 then 5960920745449836256758188 else (if b < 30 then 6417531306930461712780324 else 6071742314608230559711439))) else (if b < 34 then (if b < 32 then 5356824283952418846050395 else (if b < 33 then 7804677244595864908368833 else 9965637328852776020966712)) else (if b < 35 then 6389473458694441927621323 else (if b < 36 then 7747441082625325210598877 else 6306064436185929660753135)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5938086421514026298129412 else (if b < 39 then 6825814581320082581300204 else 5737244208900737783669590)) else (if b < 41 then 6972999730616512404050303 else (if b < 42 then 6213262094525979368492554 else 5664854541181563445023832))) else (if b < 46 then (if b < 44 then 6409878458960993872571191 else (if b < 45 then 5356352593064532944418282 else 8552255064410393915696320)) else (if b < 48 then (if b < 47 then 5055352769192199776219960 else 9355791767766399006125484) else (if b < 49 then 7212262903764486817194709 else 6122630794367658998237180))))))

theorem alpha_row_386 : alphaRow 386 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 386 380000000000000000000000000 alphaValues386
  · intro b
    fin_cases b
    · exact alpha_part_386_0
    · exact alpha_part_386_1
    · exact alpha_part_386_2
    · exact alpha_part_386_3
    · exact alpha_part_386_4
    · exact alpha_part_386_5
    · exact alpha_part_386_6
    · exact alpha_part_386_7
    · exact alpha_part_386_8
    · exact alpha_part_386_9
    · exact alpha_part_386_10
    · exact alpha_part_386_11
    · exact alpha_part_386_12
    · exact alpha_part_386_13
    · exact alpha_part_386_14
    · exact alpha_part_386_15
    · exact alpha_part_386_16
    · exact alpha_part_386_17
    · exact alpha_part_386_18
    · exact alpha_part_386_19
    · exact alpha_part_386_20
    · exact alpha_part_386_21
    · exact alpha_part_386_22
    · exact alpha_part_386_23
    · exact alpha_part_386_24
    · exact alpha_part_386_25
    · exact alpha_part_386_26
    · exact alpha_part_386_27
    · exact alpha_part_386_28
    · exact alpha_part_386_29
    · exact alpha_part_386_30
    · exact alpha_part_386_31
    · exact alpha_part_386_32
    · exact alpha_part_386_33
    · exact alpha_part_386_34
    · exact alpha_part_386_35
    · exact alpha_part_386_36
    · exact alpha_part_386_37
    · exact alpha_part_386_38
    · exact alpha_part_386_39
    · exact alpha_part_386_40
    · exact alpha_part_386_41
    · exact alpha_part_386_42
    · exact alpha_part_386_43
    · exact alpha_part_386_44
    · exact alpha_part_386_45
    · exact alpha_part_386_46
    · exact alpha_part_386_47
    · exact alpha_part_386_48
    · exact alpha_part_386_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
