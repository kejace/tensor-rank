module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized786 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r7 col / rDen col % 65536) + 1216001250825503968911976 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r17 col / rDen col % 65536) + 1220489328359112116370394 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r27 col / rDen col % 65536) + 1344174696633820811189372 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r37 col / rDen col % 65536) + 1219902505513225661212952 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r47 col / rDen col % 65536) + 1258390156956400448173986 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r57 col / rDen col % 65536) + 1269796013032576149659771 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r67 col / rDen col % 65536) + 1198640122124716284828832 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r77 col / rDen col % 65536) + 1179818222600325499783588 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r87 col / rDen col % 65536) + 1245684839285069093823568 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r97 col / rDen col % 65536) + 1203145299368093260226338 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r107 col / rDen col % 65536) + 1192563513227601346159723 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r117 col / rDen col % 65536) + 1183116462878550756980372 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r127 col / rDen col % 65536) + 1208182141997672350680750 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r137 col / rDen col % 65536) + 1197962594762147735276554 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r147 col / rDen col % 65536) + 1575912867011590820259361 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r157 col / rDen col % 65536) + 1182196651906516478849028 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r167 col / rDen col % 65536) + 1147675900807813047944974 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r177 col / rDen col % 65536) + 1229648311952287726924764 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r187 col / rDen col % 65536) + 1275319671923759297570887 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r197 col / rDen col % 65536) + 1141228004817314135491900 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r207 col / rDen col % 65536) + 1227189471631077919751995 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r217 col / rDen col % 65536) + 1209213541866586366668020 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r227 col / rDen col % 65536) + 1442878231906416329655016 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r237 col / rDen col % 65536) + 907081599031941704722222 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r247 col / rDen col % 65536) + 1203282585004419024130442 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r257 col / rDen col % 65536) + 1197684755750606347538632 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r267 col / rDen col % 65536) + 1212952637989498012904449 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r277 col / rDen col % 65536) + 1226873962351223958330924 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r287 col / rDen col % 65536) + 1230225642679116960540517 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r297 col / rDen col % 65536) + 1196131566822122221745152 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r307 col / rDen col % 65536) + 1170974664544318816805536 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r317 col / rDen col % 65536) + 1237043109612492199401682 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r327 col / rDen col % 65536) + 1014902922645024246968023 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r337 col / rDen col % 65536) + 1109990180983315504935739 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r347 col / rDen col % 65536) + 1322907490209158369209472 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r357 col / rDen col % 65536) + 1214091380933615280119224 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r367 col / rDen col % 65536) + 1163839328191662295458581 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r377 col / rDen col % 65536) + 1301653290137199268469152 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r387 col / rDen col % 65536) + 1171763302158268242993912 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r397 col / rDen col % 65536) + 1221486773782338212582052 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r407 col / rDen col % 65536) + 1303223196645314843098432 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r417 col / rDen col % 65536) + 795832943093982358943249 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r427 col / rDen col % 65536) + 1206441469428762063783982 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r437 col / rDen col % 65536) + 1089836640124004981138108 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r447 col / rDen col % 65536) + 1252529166451207130138164 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r457 col / rDen col % 65536) + 1206758146606634327174622 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r467 col / rDen col % 65536) + 1145942921163870341566338 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r477 col / rDen col % 65536) + 1180096629224707117720999 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r487 col / rDen col % 65536) + 1253667964072285530207220 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176866145213896756740062004 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_786 (col : Nat) : specialized786 col = jrNat 786 col := by
  rfl

def alphaSpecial786 (b : Nat) : Nat :=
  sumNat (fun j => (specialized786 (20*b+j) - if 786 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_786 (b : Nat) : alphaPart 786 b = alphaSpecial786 b := by
  unfold alphaPart alphaSpecial786
  simp only [specialized_correct_786]

theorem alpha_part_786_0 : alphaPart 786 0 = 6162640455606016963058579 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_1 : alphaPart 786 1 = 5903290777576517300293346 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_2 : alphaPart 786 2 = 4703132870561584050136903 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_3 : alphaPart 786 3 = 5623234542225916231338038 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_4 : alphaPart 786 4 = 6948491237464519694541061 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_5 : alphaPart 786 5 = 6381285658643359745356933 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_6 : alphaPart 786 6 = 4159046817143159952447517 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_7 : alphaPart 786 7 = 8223953773776477011529327 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_8 : alphaPart 786 8 = 4902648517513445704666373 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_9 : alphaPart 786 9 = 6313582844535144532803697 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_10 : alphaPart 786 10 = 6974472656958973846528951 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_11 : alphaPart 786 11 = 5215423178029013336898392 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_12 : alphaPart 786 12 = 6858832416984136210685443 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_13 : alphaPart 786 13 = 5230433950721129719356116 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_14 : alphaPart 786 14 = 5632806401627281938947365 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_15 : alphaPart 786 15 = 4632484685169939691203970 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_16 : alphaPart 786 16 = 5799986104682337909812636 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_17 : alphaPart 786 17 = 6007330836514224423621774 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_18 : alphaPart 786 18 = 4885350912800845634464126 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_19 : alphaPart 786 19 = 7001750186596607399166742 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_20 : alphaPart 786 20 = 6224811743055525113266622 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_21 : alphaPart 786 21 = 6802953817214398249296602 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_22 : alphaPart 786 22 = 7595452346354806146281113 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_23 : alphaPart 786 23 = 7125496959485357145289090 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_24 : alphaPart 786 24 = 5733746443876127172575548 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_25 : alphaPart 786 25 = 6603123931236063049489831 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_26 : alphaPart 786 26 = 7127365293468443928277760 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_27 : alphaPart 786 27 = 5618638468442675784308242 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_28 : alphaPart 786 28 = 4679395349546996251805325 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_29 : alphaPart 786 29 = 5563276706929561864217669 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_30 : alphaPart 786 30 = 7516845666668904970998465 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_31 : alphaPart 786 31 = 4920320001375456684385563 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_32 : alphaPart 786 32 = 4768918500795191526446620 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_33 : alphaPart 786 33 = 5616301722501760305140779 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_34 : alphaPart 786 34 = 6404605682204121579126368 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_35 : alphaPart 786 35 = 7113266600730033173009661 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_36 : alphaPart 786 36 = 4382331978710087896225358 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_37 : alphaPart 786 37 = 5143657648726729818400249 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_38 : alphaPart 786 38 = 6019043392606473009525403 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_39 : alphaPart 786 39 = 7821552556100686866437199 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_40 : alphaPart 786 40 = 7447020172170187598416958 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_41 : alphaPart 786 41 = 6685500706623061829563404 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_42 : alphaPart 786 42 = 7409545396344698607054288 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_43 : alphaPart 786 43 = 5566732886436033635799593 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_44 : alphaPart 786 44 = 6005969922273888742743629 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_45 : alphaPart 786 45 = 6464786568861088922795122 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_46 : alphaPart 786 46 = 6261960503141442902032661 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_47 : alphaPart 786 47 = 6661074994517620545280852 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_48 : alphaPart 786 48 = 5187472519139902698104721 := by
  rw [alpha_special_eq_786]
  decide +kernel
theorem alpha_part_786_49 : alphaPart 786 49 = 5601826394618259421217213 := by
  rw [alpha_special_eq_786]
  decide +kernel

def alphaValues786 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6162640455606016963058579 else (if b < 2 then 5903290777576517300293346 else 4703132870561584050136903)) else (if b < 4 then 5623234542225916231338038 else (if b < 5 then 6948491237464519694541061 else 6381285658643359745356933))) else (if b < 9 then (if b < 7 then 4159046817143159952447517 else (if b < 8 then 8223953773776477011529327 else 4902648517513445704666373)) else (if b < 10 then 6313582844535144532803697 else (if b < 11 then 6974472656958973846528951 else 5215423178029013336898392)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6858832416984136210685443 else (if b < 14 then 5230433950721129719356116 else 5632806401627281938947365)) else (if b < 16 then 4632484685169939691203970 else (if b < 17 then 5799986104682337909812636 else 6007330836514224423621774))) else (if b < 21 then (if b < 19 then 4885350912800845634464126 else (if b < 20 then 7001750186596607399166742 else 6224811743055525113266622)) else (if b < 23 then (if b < 22 then 6802953817214398249296602 else 7595452346354806146281113) else (if b < 24 then 7125496959485357145289090 else 5733746443876127172575548))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6603123931236063049489831 else (if b < 27 then 7127365293468443928277760 else 5618638468442675784308242)) else (if b < 29 then 4679395349546996251805325 else (if b < 30 then 5563276706929561864217669 else 7516845666668904970998465))) else (if b < 34 then (if b < 32 then 4920320001375456684385563 else (if b < 33 then 4768918500795191526446620 else 5616301722501760305140779)) else (if b < 35 then 6404605682204121579126368 else (if b < 36 then 7113266600730033173009661 else 4382331978710087896225358)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5143657648726729818400249 else (if b < 39 then 6019043392606473009525403 else 7821552556100686866437199)) else (if b < 41 then 7447020172170187598416958 else (if b < 42 then 6685500706623061829563404 else 7409545396344698607054288))) else (if b < 46 then (if b < 44 then 5566732886436033635799593 else (if b < 45 then 6005969922273888742743629 else 6464786568861088922795122)) else (if b < 48 then (if b < 47 then 6261960503141442902032661 else 6661074994517620545280852) else (if b < 49 then 5187472519139902698104721 else 5601826394618259421217213))))))

theorem alpha_row_786 : alphaRow 786 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 786 380000000000000000000000000 alphaValues786
  · intro b
    fin_cases b
    · exact alpha_part_786_0
    · exact alpha_part_786_1
    · exact alpha_part_786_2
    · exact alpha_part_786_3
    · exact alpha_part_786_4
    · exact alpha_part_786_5
    · exact alpha_part_786_6
    · exact alpha_part_786_7
    · exact alpha_part_786_8
    · exact alpha_part_786_9
    · exact alpha_part_786_10
    · exact alpha_part_786_11
    · exact alpha_part_786_12
    · exact alpha_part_786_13
    · exact alpha_part_786_14
    · exact alpha_part_786_15
    · exact alpha_part_786_16
    · exact alpha_part_786_17
    · exact alpha_part_786_18
    · exact alpha_part_786_19
    · exact alpha_part_786_20
    · exact alpha_part_786_21
    · exact alpha_part_786_22
    · exact alpha_part_786_23
    · exact alpha_part_786_24
    · exact alpha_part_786_25
    · exact alpha_part_786_26
    · exact alpha_part_786_27
    · exact alpha_part_786_28
    · exact alpha_part_786_29
    · exact alpha_part_786_30
    · exact alpha_part_786_31
    · exact alpha_part_786_32
    · exact alpha_part_786_33
    · exact alpha_part_786_34
    · exact alpha_part_786_35
    · exact alpha_part_786_36
    · exact alpha_part_786_37
    · exact alpha_part_786_38
    · exact alpha_part_786_39
    · exact alpha_part_786_40
    · exact alpha_part_786_41
    · exact alpha_part_786_42
    · exact alpha_part_786_43
    · exact alpha_part_786_44
    · exact alpha_part_786_45
    · exact alpha_part_786_46
    · exact alpha_part_786_47
    · exact alpha_part_786_48
    · exact alpha_part_786_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
