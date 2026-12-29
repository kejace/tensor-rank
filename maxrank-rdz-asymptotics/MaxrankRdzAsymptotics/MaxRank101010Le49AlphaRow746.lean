module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized746 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r7 col / rDen col % 65536) + 1216001250825503968911976 * (r494 col / rDen col % 65536) + 1139340393488628716377294 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r17 col / rDen col % 65536) + 1220489328359112116370394 * (r504 col / rDen col % 65536) + 1182849980422558139718066 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r27 col / rDen col % 65536) + 1344174696633820811189372 * (r514 col / rDen col % 65536) + 1030621049726675445309084 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r37 col / rDen col % 65536) + 1219902505513225661212952 * (r524 col / rDen col % 65536) + 1153338618207198712875464 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r47 col / rDen col % 65536) + 1258390156956400448173986 * (r534 col / rDen col % 65536) + 1128025525313557119786307 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r57 col / rDen col % 65536) + 1269796013032576149659771 * (r544 col / rDen col % 65536) + 1395463118492144041750521 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r67 col / rDen col % 65536) + 1198640122124716284828832 * (r554 col / rDen col % 65536) + 1302212609519599727567170 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r77 col / rDen col % 65536) + 1179818222600325499783588 * (r564 col / rDen col % 65536) + 1174151085193801737749528 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r87 col / rDen col % 65536) + 1245684839285069093823568 * (r574 col / rDen col % 65536) + 1311898816090640124543616 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r97 col / rDen col % 65536) + 1203145299368093260226338 * (r584 col / rDen col % 65536) + 1210148053984956662044528 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r107 col / rDen col % 65536) + 1192563513227601346159723 * (r594 col / rDen col % 65536) + 1204057103120240643452947 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r117 col / rDen col % 65536) + 1183116462878550756980372 * (r604 col / rDen col % 65536) + 1175811122589023056832524 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r127 col / rDen col % 65536) + 1208182141997672350680750 * (r614 col / rDen col % 65536) + 1210289850486073122990642 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r137 col / rDen col % 65536) + 1197962594762147735276554 * (r624 col / rDen col % 65536) + 1165082584810775309648302 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r147 col / rDen col % 65536) + 1575912867011590820259361 * (r634 col / rDen col % 65536) + 1049823634312250138957551 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r157 col / rDen col % 65536) + 1182196651906516478849028 * (r644 col / rDen col % 65536) + 1206631386663559359593086 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r167 col / rDen col % 65536) + 1147675900807813047944974 * (r654 col / rDen col % 65536) + 1236955635216915830200964 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r177 col / rDen col % 65536) + 1229648311952287726924764 * (r664 col / rDen col % 65536) + 1193792005388221988326884 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r187 col / rDen col % 65536) + 1275319671923759297570887 * (r674 col / rDen col % 65536) + 1312301777085734821978954 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r197 col / rDen col % 65536) + 1141228004817314135491900 * (r684 col / rDen col % 65536) + 1044487138961026523564176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r207 col / rDen col % 65536) + 1227189471631077919751995 * (r694 col / rDen col % 65536) + 1183644829126188008474086 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r217 col / rDen col % 65536) + 1209213541866586366668020 * (r704 col / rDen col % 65536) + 1255319231180516460806068 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r227 col / rDen col % 65536) + 1442878231906416329655016 * (r714 col / rDen col % 65536) + 1143436521278786791080696 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r237 col / rDen col % 65536) + 907081599031941704722222 * (r724 col / rDen col % 65536) + 1230406194966484609705139 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r247 col / rDen col % 65536) + 1203282585004419024130442 * (r734 col / rDen col % 65536) + 1156495602146694312518768 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r257 col / rDen col % 65536) + 1197684755750606347538632 * (r744 col / rDen col % 65536) + 1243734432402062421747088 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r267 col / rDen col % 65536) + 1212952637989498012904449 * (r754 col / rDen col % 65536) + 1206335984015166771995974 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r277 col / rDen col % 65536) + 1226873962351223958330924 * (r764 col / rDen col % 65536) + 1190616807192663310440885 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r287 col / rDen col % 65536) + 1230225642679116960540517 * (r774 col / rDen col % 65536) + 1212936539417675501263129 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r297 col / rDen col % 65536) + 1196131566822122221745152 * (r784 col / rDen col % 65536) + 1336667754899395183396864 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r307 col / rDen col % 65536) + 1170974664544318816805536 * (r794 col / rDen col % 65536) + 1050936896715746164634016 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r317 col / rDen col % 65536) + 1237043109612492199401682 * (r804 col / rDen col % 65536) + 1417649889076137876853222 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r327 col / rDen col % 65536) + 1014902922645024246968023 * (r814 col / rDen col % 65536) + 1076465163284253188649732 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r337 col / rDen col % 65536) + 1109990180983315504935739 * (r824 col / rDen col % 65536) + 1159212195595220488637062 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r347 col / rDen col % 65536) + 1322907490209158369209472 * (r834 col / rDen col % 65536) + 1222650529170808677762128 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r357 col / rDen col % 65536) + 1214091380933615280119224 * (r844 col / rDen col % 65536) + 1227091785092031104739432 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r367 col / rDen col % 65536) + 1163839328191662295458581 * (r854 col / rDen col % 65536) + 1237549244804006489684786 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r377 col / rDen col % 65536) + 1301653290137199268469152 * (r864 col / rDen col % 65536) + 1099876385882690620821904 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r387 col / rDen col % 65536) + 1171763302158268242993912 * (r874 col / rDen col % 65536) + 1229429591090006293791904 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r397 col / rDen col % 65536) + 1221486773782338212582052 * (r884 col / rDen col % 65536) + 1211106346801275955500474 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r407 col / rDen col % 65536) + 1303223196645314843098432 * (r894 col / rDen col % 65536) + 1168349469430156737861856 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r417 col / rDen col % 65536) + 795832943093982358943249 * (r904 col / rDen col % 65536) + 1077749420301135274150103 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r427 col / rDen col % 65536) + 1206441469428762063783982 * (r914 col / rDen col % 65536) + 1176879112262639333585014 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r437 col / rDen col % 65536) + 1089836640124004981138108 * (r924 col / rDen col % 65536) + 1114195397120670827049229 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r447 col / rDen col % 65536) + 1252529166451207130138164 * (r934 col / rDen col % 65536) + 1078202283457479387367780 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r457 col / rDen col % 65536) + 1206758146606634327174622 * (r944 col / rDen col % 65536) + 1209004251411055109421120 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r467 col / rDen col % 65536) + 1145942921163870341566338 * (r954 col / rDen col % 65536) + 1241730812919280309736148 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r477 col / rDen col % 65536) + 1180096629224707117720999 * (r964 col / rDen col % 65536) + 1231972696557765485775793 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r487 col / rDen col % 65536) + 1253667964072285530207220 * (r974 col / rDen col % 65536) + 1206904462804489488366100 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176658529566267026887631978 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_746 (col : Nat) : specialized746 col = jrNat 746 col := by
  rfl

def alphaSpecial746 (b : Nat) : Nat :=
  sumNat (fun j => (specialized746 (20*b+j) - if 746 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_746 (b : Nat) : alphaPart 746 b = alphaSpecial746 b := by
  unfold alphaPart alphaSpecial746
  simp only [specialized_correct_746]

theorem alpha_part_746_0 : alphaPart 746 0 = 4947904848603732308898738 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_1 : alphaPart 746 1 = 4982359158889447407989756 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_2 : alphaPart 746 2 = 6004550192828705710031311 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_3 : alphaPart 746 3 = 6343663458529286332797638 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_4 : alphaPart 746 4 = 5588610796743526112439629 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_5 : alphaPart 746 5 = 3887456547503215744002428 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_6 : alphaPart 746 6 = 5081866880242129014352041 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_7 : alphaPart 746 7 = 5895184089341239701937612 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_8 : alphaPart 746 8 = 4795239023364230054100356 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_9 : alphaPart 746 9 = 7018043883735954825926822 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_10 : alphaPart 746 10 = 6404843884901381928052394 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_11 : alphaPart 746 11 = 5351936254391148285498600 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_12 : alphaPart 746 12 = 5708177662611568150751421 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_13 : alphaPart 746 13 = 6293436142332056613903663 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_14 : alphaPart 746 14 = 5813305074427619316856052 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_15 : alphaPart 746 15 = 6338479537877789889402667 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_16 : alphaPart 746 16 = 5845873143274990869813665 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_17 : alphaPart 746 17 = 5888619673807081123811181 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_18 : alphaPart 746 18 = 6701588696726385063943837 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_19 : alphaPart 746 19 = 4865416767248277306271848 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_20 : alphaPart 746 20 = 5429213675238659348939927 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_21 : alphaPart 746 21 = 5754986835829558127622479 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_22 : alphaPart 746 22 = 4218424510834293923316732 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_23 : alphaPart 746 23 = 4975684020259177192552551 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_24 : alphaPart 746 24 = 7291045870389819953189067 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_25 : alphaPart 746 25 = 7019188557526595485049565 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_26 : alphaPart 746 26 = 5627856839260634222715144 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_27 : alphaPart 746 27 = 5444420202449555380006116 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_28 : alphaPart 746 28 = 6149935845590192924035997 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_29 : alphaPart 746 29 = 3956218909126418427087315 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_30 : alphaPart 746 30 = 5840276374724002595310085 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_31 : alphaPart 746 31 = 4752611243025545806985124 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_32 : alphaPart 746 32 = 6017651842344626342902323 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_33 : alphaPart 746 33 = 5555396199997273038514944 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_34 : alphaPart 746 34 = 7042830882309414442502035 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_35 : alphaPart 746 35 = 4364538460780667350106076 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_36 : alphaPart 746 36 = 5033672213144900735709468 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_37 : alphaPart 746 37 = 5115005037727793706975530 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_38 : alphaPart 746 38 = 5752864218200053261683857 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_39 : alphaPart 746 39 = 5369363146474736222745172 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_40 : alphaPart 746 40 = 5639757472750320773491915 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_41 : alphaPart 746 41 = 5342181204509680998450354 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_42 : alphaPart 746 42 = 5983405416652044925617213 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_43 : alphaPart 746 43 = 7221042619842431380803507 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_44 : alphaPart 746 44 = 5337015874141833248920595 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_45 : alphaPart 746 45 = 5673244257184262435583228 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_46 : alphaPart 746 46 = 6096735327456865662038737 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_47 : alphaPart 746 47 = 4877761470017308008055054 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_48 : alphaPart 746 48 = 5189443800580598184461940 := by
  rw [alpha_special_eq_746]
  decide +kernel
theorem alpha_part_746_49 : alphaPart 746 49 = 6020032932012088244280446 := by
  rw [alpha_special_eq_746]
  decide +kernel

def alphaValues746 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4947904848603732308898738 else (if b < 2 then 4982359158889447407989756 else 6004550192828705710031311)) else (if b < 4 then 6343663458529286332797638 else (if b < 5 then 5588610796743526112439629 else 3887456547503215744002428))) else (if b < 9 then (if b < 7 then 5081866880242129014352041 else (if b < 8 then 5895184089341239701937612 else 4795239023364230054100356)) else (if b < 10 then 7018043883735954825926822 else (if b < 11 then 6404843884901381928052394 else 5351936254391148285498600)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5708177662611568150751421 else (if b < 14 then 6293436142332056613903663 else 5813305074427619316856052)) else (if b < 16 then 6338479537877789889402667 else (if b < 17 then 5845873143274990869813665 else 5888619673807081123811181))) else (if b < 21 then (if b < 19 then 6701588696726385063943837 else (if b < 20 then 4865416767248277306271848 else 5429213675238659348939927)) else (if b < 23 then (if b < 22 then 5754986835829558127622479 else 4218424510834293923316732) else (if b < 24 then 4975684020259177192552551 else 7291045870389819953189067))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7019188557526595485049565 else (if b < 27 then 5627856839260634222715144 else 5444420202449555380006116)) else (if b < 29 then 6149935845590192924035997 else (if b < 30 then 3956218909126418427087315 else 5840276374724002595310085))) else (if b < 34 then (if b < 32 then 4752611243025545806985124 else (if b < 33 then 6017651842344626342902323 else 5555396199997273038514944)) else (if b < 35 then 7042830882309414442502035 else (if b < 36 then 4364538460780667350106076 else 5033672213144900735709468)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5115005037727793706975530 else (if b < 39 then 5752864218200053261683857 else 5369363146474736222745172)) else (if b < 41 then 5639757472750320773491915 else (if b < 42 then 5342181204509680998450354 else 5983405416652044925617213))) else (if b < 46 then (if b < 44 then 7221042619842431380803507 else (if b < 45 then 5337015874141833248920595 else 5673244257184262435583228)) else (if b < 48 then (if b < 47 then 6096735327456865662038737 else 4877761470017308008055054) else (if b < 49 then 5189443800580598184461940 else 6020032932012088244280446))))))

theorem alpha_row_746 : alphaRow 746 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 746 380000000000000000000000000 alphaValues746
  · intro b
    fin_cases b
    · exact alpha_part_746_0
    · exact alpha_part_746_1
    · exact alpha_part_746_2
    · exact alpha_part_746_3
    · exact alpha_part_746_4
    · exact alpha_part_746_5
    · exact alpha_part_746_6
    · exact alpha_part_746_7
    · exact alpha_part_746_8
    · exact alpha_part_746_9
    · exact alpha_part_746_10
    · exact alpha_part_746_11
    · exact alpha_part_746_12
    · exact alpha_part_746_13
    · exact alpha_part_746_14
    · exact alpha_part_746_15
    · exact alpha_part_746_16
    · exact alpha_part_746_17
    · exact alpha_part_746_18
    · exact alpha_part_746_19
    · exact alpha_part_746_20
    · exact alpha_part_746_21
    · exact alpha_part_746_22
    · exact alpha_part_746_23
    · exact alpha_part_746_24
    · exact alpha_part_746_25
    · exact alpha_part_746_26
    · exact alpha_part_746_27
    · exact alpha_part_746_28
    · exact alpha_part_746_29
    · exact alpha_part_746_30
    · exact alpha_part_746_31
    · exact alpha_part_746_32
    · exact alpha_part_746_33
    · exact alpha_part_746_34
    · exact alpha_part_746_35
    · exact alpha_part_746_36
    · exact alpha_part_746_37
    · exact alpha_part_746_38
    · exact alpha_part_746_39
    · exact alpha_part_746_40
    · exact alpha_part_746_41
    · exact alpha_part_746_42
    · exact alpha_part_746_43
    · exact alpha_part_746_44
    · exact alpha_part_746_45
    · exact alpha_part_746_46
    · exact alpha_part_746_47
    · exact alpha_part_746_48
    · exact alpha_part_746_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
