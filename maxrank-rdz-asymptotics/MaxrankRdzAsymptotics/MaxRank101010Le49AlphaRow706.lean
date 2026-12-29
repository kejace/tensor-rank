module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized706 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r7 col / rDen col % 65536) + 1216001250825503968911976 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r17 col / rDen col % 65536) + 1220489328359112116370394 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r27 col / rDen col % 65536) + 1344174696633820811189372 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r37 col / rDen col % 65536) + 1219902505513225661212952 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r47 col / rDen col % 65536) + 1258390156956400448173986 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r57 col / rDen col % 65536) + 1269796013032576149659771 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r67 col / rDen col % 65536) + 1198640122124716284828832 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r77 col / rDen col % 65536) + 1179818222600325499783588 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r87 col / rDen col % 65536) + 1245684839285069093823568 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r97 col / rDen col % 65536) + 1203145299368093260226338 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r107 col / rDen col % 65536) + 1192563513227601346159723 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r117 col / rDen col % 65536) + 1183116462878550756980372 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r127 col / rDen col % 65536) + 1208182141997672350680750 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r137 col / rDen col % 65536) + 1197962594762147735276554 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r147 col / rDen col % 65536) + 1575912867011590820259361 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r157 col / rDen col % 65536) + 1182196651906516478849028 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r167 col / rDen col % 65536) + 1147675900807813047944974 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r177 col / rDen col % 65536) + 1229648311952287726924764 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r187 col / rDen col % 65536) + 1275319671923759297570887 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r197 col / rDen col % 65536) + 1141228004817314135491900 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r207 col / rDen col % 65536) + 1227189471631077919751995 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r217 col / rDen col % 65536) + 1209213541866586366668020 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r227 col / rDen col % 65536) + 1442878231906416329655016 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r237 col / rDen col % 65536) + 907081599031941704722222 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r247 col / rDen col % 65536) + 1203282585004419024130442 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r257 col / rDen col % 65536) + 1197684755750606347538632 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r267 col / rDen col % 65536) + 1212952637989498012904449 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r277 col / rDen col % 65536) + 1226873962351223958330924 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r287 col / rDen col % 65536) + 1230225642679116960540517 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r297 col / rDen col % 65536) + 1196131566822122221745152 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r307 col / rDen col % 65536) + 1170974664544318816805536 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r317 col / rDen col % 65536) + 1237043109612492199401682 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r327 col / rDen col % 65536) + 1014902922645024246968023 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r337 col / rDen col % 65536) + 1109990180983315504935739 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r347 col / rDen col % 65536) + 1322907490209158369209472 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r357 col / rDen col % 65536) + 1214091380933615280119224 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r367 col / rDen col % 65536) + 1163839328191662295458581 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r377 col / rDen col % 65536) + 1301653290137199268469152 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r387 col / rDen col % 65536) + 1171763302158268242993912 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r397 col / rDen col % 65536) + 1221486773782338212582052 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r407 col / rDen col % 65536) + 1303223196645314843098432 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r417 col / rDen col % 65536) + 795832943093982358943249 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r427 col / rDen col % 65536) + 1206441469428762063783982 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r437 col / rDen col % 65536) + 1089836640124004981138108 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r447 col / rDen col % 65536) + 1252529166451207130138164 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r457 col / rDen col % 65536) + 1206758146606634327174622 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r467 col / rDen col % 65536) + 1145942921163870341566338 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r477 col / rDen col % 65536) + 1180096629224707117720999 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r487 col / rDen col % 65536) + 1253667964072285530207220 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178456633067516252821089661 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_706 (col : Nat) : specialized706 col = jrNat 706 col := by
  rfl

def alphaSpecial706 (b : Nat) : Nat :=
  sumNat (fun j => (specialized706 (20*b+j) - if 706 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_706 (b : Nat) : alphaPart 706 b = alphaSpecial706 b := by
  unfold alphaPart alphaSpecial706
  simp only [specialized_correct_706]

theorem alpha_part_706_0 : alphaPart 706 0 = 5995161242665845425482405 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_1 : alphaPart 706 1 = 3476761489252502647058810 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_2 : alphaPart 706 2 = 6268537868488456870465545 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_3 : alphaPart 706 3 = 3963942696343178254969980 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_4 : alphaPart 706 4 = 3753027013248440149757835 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_5 : alphaPart 706 5 = 5061591842124691069948075 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_6 : alphaPart 706 6 = 5092491945334927863508998 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_7 : alphaPart 706 7 = 4813205891953676553114220 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_8 : alphaPart 706 8 = 5423490852900311735768921 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_9 : alphaPart 706 9 = 4694567342101243571816458 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_10 : alphaPart 706 10 = 7137047935723842878752259 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_11 : alphaPart 706 11 = 6218952646873283574638640 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_12 : alphaPart 706 12 = 6078704946140727974214071 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_13 : alphaPart 706 13 = 5442902607852541843292394 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_14 : alphaPart 706 14 = 3288583761329848493445934 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_15 : alphaPart 706 15 = 5588792253367483356912218 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_16 : alphaPart 706 16 = 5029852799829358842352490 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_17 : alphaPart 706 17 = 3620069761504456964562700 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_18 : alphaPart 706 18 = 5328287936512604403416115 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_19 : alphaPart 706 19 = 3729953853346710339351185 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_20 : alphaPart 706 20 = 5040353092758143336747258 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_21 : alphaPart 706 21 = 6918072417440474122990165 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_22 : alphaPart 706 22 = 5266309964271485417401677 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_23 : alphaPart 706 23 = 7216440759642348978057560 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_24 : alphaPart 706 24 = 5559922458888249732926230 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_25 : alphaPart 706 25 = 5019065048907309627415553 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_26 : alphaPart 706 26 = 7267236275674096135220968 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_27 : alphaPart 706 27 = 5268046002277198724961224 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_28 : alphaPart 706 28 = 4729110604044002305417337 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_29 : alphaPart 706 29 = 3848324304757528526343159 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_30 : alphaPart 706 30 = 4992790534227235233498131 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_31 : alphaPart 706 31 = 5560456334294269914520970 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_32 : alphaPart 706 32 = 5367659176174081425958048 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_33 : alphaPart 706 33 = 4072210000373867708374826 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_34 : alphaPart 706 34 = 5023008544372476183433866 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_35 : alphaPart 706 35 = 6668087290935705788477934 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_36 : alphaPart 706 36 = 5030083095291461956533881 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_37 : alphaPart 706 37 = 4939272285163435469518728 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_38 : alphaPart 706 38 = 3775807516811895641191611 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_39 : alphaPart 706 39 = 5193633725429205942876698 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_40 : alphaPart 706 40 = 3838125730733304038164608 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_41 : alphaPart 706 41 = 5243978965488120605145094 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_42 : alphaPart 706 42 = 4877424021516363058337828 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_43 : alphaPart 706 43 = 5377080111115688322690628 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_44 : alphaPart 706 44 = 6303389205187506355036601 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_45 : alphaPart 706 45 = 5611756600635818466774896 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_46 : alphaPart 706 46 = 3793296400523696120429959 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_47 : alphaPart 706 47 = 4865173187168342928979051 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_48 : alphaPart 706 48 = 3541094047901982401842666 := by
  rw [alpha_special_eq_706]
  decide +kernel
theorem alpha_part_706_49 : alphaPart 706 49 = 4542142354351134707558782 := by
  rw [alpha_special_eq_706]
  decide +kernel

def alphaValues706 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5995161242665845425482405 else (if b < 2 then 3476761489252502647058810 else 6268537868488456870465545)) else (if b < 4 then 3963942696343178254969980 else (if b < 5 then 3753027013248440149757835 else 5061591842124691069948075))) else (if b < 9 then (if b < 7 then 5092491945334927863508998 else (if b < 8 then 4813205891953676553114220 else 5423490852900311735768921)) else (if b < 10 then 4694567342101243571816458 else (if b < 11 then 7137047935723842878752259 else 6218952646873283574638640)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6078704946140727974214071 else (if b < 14 then 5442902607852541843292394 else 3288583761329848493445934)) else (if b < 16 then 5588792253367483356912218 else (if b < 17 then 5029852799829358842352490 else 3620069761504456964562700))) else (if b < 21 then (if b < 19 then 5328287936512604403416115 else (if b < 20 then 3729953853346710339351185 else 5040353092758143336747258)) else (if b < 23 then (if b < 22 then 6918072417440474122990165 else 5266309964271485417401677) else (if b < 24 then 7216440759642348978057560 else 5559922458888249732926230))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5019065048907309627415553 else (if b < 27 then 7267236275674096135220968 else 5268046002277198724961224)) else (if b < 29 then 4729110604044002305417337 else (if b < 30 then 3848324304757528526343159 else 4992790534227235233498131))) else (if b < 34 then (if b < 32 then 5560456334294269914520970 else (if b < 33 then 5367659176174081425958048 else 4072210000373867708374826)) else (if b < 35 then 5023008544372476183433866 else (if b < 36 then 6668087290935705788477934 else 5030083095291461956533881)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4939272285163435469518728 else (if b < 39 then 3775807516811895641191611 else 5193633725429205942876698)) else (if b < 41 then 3838125730733304038164608 else (if b < 42 then 5243978965488120605145094 else 4877424021516363058337828))) else (if b < 46 then (if b < 44 then 5377080111115688322690628 else (if b < 45 then 6303389205187506355036601 else 5611756600635818466774896)) else (if b < 48 then (if b < 47 then 3793296400523696120429959 else 4865173187168342928979051) else (if b < 49 then 3541094047901982401842666 else 4542142354351134707558782))))))

theorem alpha_row_706 : alphaRow 706 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 706 380000000000000000000000000 alphaValues706
  · intro b
    fin_cases b
    · exact alpha_part_706_0
    · exact alpha_part_706_1
    · exact alpha_part_706_2
    · exact alpha_part_706_3
    · exact alpha_part_706_4
    · exact alpha_part_706_5
    · exact alpha_part_706_6
    · exact alpha_part_706_7
    · exact alpha_part_706_8
    · exact alpha_part_706_9
    · exact alpha_part_706_10
    · exact alpha_part_706_11
    · exact alpha_part_706_12
    · exact alpha_part_706_13
    · exact alpha_part_706_14
    · exact alpha_part_706_15
    · exact alpha_part_706_16
    · exact alpha_part_706_17
    · exact alpha_part_706_18
    · exact alpha_part_706_19
    · exact alpha_part_706_20
    · exact alpha_part_706_21
    · exact alpha_part_706_22
    · exact alpha_part_706_23
    · exact alpha_part_706_24
    · exact alpha_part_706_25
    · exact alpha_part_706_26
    · exact alpha_part_706_27
    · exact alpha_part_706_28
    · exact alpha_part_706_29
    · exact alpha_part_706_30
    · exact alpha_part_706_31
    · exact alpha_part_706_32
    · exact alpha_part_706_33
    · exact alpha_part_706_34
    · exact alpha_part_706_35
    · exact alpha_part_706_36
    · exact alpha_part_706_37
    · exact alpha_part_706_38
    · exact alpha_part_706_39
    · exact alpha_part_706_40
    · exact alpha_part_706_41
    · exact alpha_part_706_42
    · exact alpha_part_706_43
    · exact alpha_part_706_44
    · exact alpha_part_706_45
    · exact alpha_part_706_46
    · exact alpha_part_706_47
    · exact alpha_part_706_48
    · exact alpha_part_706_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
