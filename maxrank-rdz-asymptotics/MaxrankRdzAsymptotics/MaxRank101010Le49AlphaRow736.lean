module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized736 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r7 col / rDen col % 65536) + 1216001250825503968911976 * (r493 col / rDen col % 65536) + 1221608044155500042863402 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r17 col / rDen col % 65536) + 1220489328359112116370394 * (r503 col / rDen col % 65536) + 1144333936191800482048782 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r27 col / rDen col % 65536) + 1344174696633820811189372 * (r513 col / rDen col % 65536) + 1356591761058719155256292 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r37 col / rDen col % 65536) + 1219902505513225661212952 * (r523 col / rDen col % 65536) + 1171423116167305982580592 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r47 col / rDen col % 65536) + 1258390156956400448173986 * (r533 col / rDen col % 65536) + 1340314435224106461820372 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r57 col / rDen col % 65536) + 1269796013032576149659771 * (r543 col / rDen col % 65536) + 1211060162451853371368866 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r67 col / rDen col % 65536) + 1198640122124716284828832 * (r553 col / rDen col % 65536) + 1430999671155142521472279 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r77 col / rDen col % 65536) + 1179818222600325499783588 * (r563 col / rDen col % 65536) + 1186051069621093443171270 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r87 col / rDen col % 65536) + 1245684839285069093823568 * (r573 col / rDen col % 65536) + 1179973207947522064107616 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r97 col / rDen col % 65536) + 1203145299368093260226338 * (r583 col / rDen col % 65536) + 1203259670503801868950246 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r107 col / rDen col % 65536) + 1192563513227601346159723 * (r593 col / rDen col % 65536) + 1211106324692618420901754 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r117 col / rDen col % 65536) + 1183116462878550756980372 * (r603 col / rDen col % 65536) + 1197806195154543761013944 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r127 col / rDen col % 65536) + 1208182141997672350680750 * (r613 col / rDen col % 65536) + 1207419243904785986261108 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r137 col / rDen col % 65536) + 1197962594762147735276554 * (r623 col / rDen col % 65536) + 1293136517867803301600704 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r147 col / rDen col % 65536) + 1575912867011590820259361 * (r633 col / rDen col % 65536) + 1472107086778043360074046 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r157 col / rDen col % 65536) + 1182196651906516478849028 * (r643 col / rDen col % 65536) + 1199791955489522394798964 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r167 col / rDen col % 65536) + 1147675900807813047944974 * (r653 col / rDen col % 65536) + 1164260254949896943814217 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r177 col / rDen col % 65536) + 1229648311952287726924764 * (r663 col / rDen col % 65536) + 1214312821402528892523724 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r187 col / rDen col % 65536) + 1275319671923759297570887 * (r673 col / rDen col % 65536) + 1119826744459638384985123 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r197 col / rDen col % 65536) + 1141228004817314135491900 * (r683 col / rDen col % 65536) + 1092500965824207118524244 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r207 col / rDen col % 65536) + 1227189471631077919751995 * (r693 col / rDen col % 65536) + 1208020998313911641439637 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r217 col / rDen col % 65536) + 1209213541866586366668020 * (r703 col / rDen col % 65536) + 1197928344100907681465952 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r227 col / rDen col % 65536) + 1442878231906416329655016 * (r713 col / rDen col % 65536) + 1001943376984105670241656 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r237 col / rDen col % 65536) + 907081599031941704722222 * (r723 col / rDen col % 65536) + 831587614527965276509847 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r247 col / rDen col % 65536) + 1203282585004419024130442 * (r733 col / rDen col % 65536) + 1339863769293574799844840 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r257 col / rDen col % 65536) + 1197684755750606347538632 * (r743 col / rDen col % 65536) + 1250756859726308540242288 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r267 col / rDen col % 65536) + 1212952637989498012904449 * (r753 col / rDen col % 65536) + 1185623288990837014748110 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r277 col / rDen col % 65536) + 1226873962351223958330924 * (r763 col / rDen col % 65536) + 1146865351379211867630732 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r287 col / rDen col % 65536) + 1230225642679116960540517 * (r773 col / rDen col % 65536) + 1205924769818399968293160 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r297 col / rDen col % 65536) + 1196131566822122221745152 * (r783 col / rDen col % 65536) + 1216541722954249211450368 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r307 col / rDen col % 65536) + 1170974664544318816805536 * (r793 col / rDen col % 65536) + 1098099977933747902068616 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r317 col / rDen col % 65536) + 1237043109612492199401682 * (r803 col / rDen col % 65536) + 1208113512726603494956165 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r327 col / rDen col % 65536) + 1014902922645024246968023 * (r813 col / rDen col % 65536) + 1080270718916803010738854 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r337 col / rDen col % 65536) + 1109990180983315504935739 * (r823 col / rDen col % 65536) + 1206372510275367467495155 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r347 col / rDen col % 65536) + 1322907490209158369209472 * (r833 col / rDen col % 65536) + 1198272821029356539045552 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r357 col / rDen col % 65536) + 1214091380933615280119224 * (r843 col / rDen col % 65536) + 1267860354011299939620104 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r367 col / rDen col % 65536) + 1163839328191662295458581 * (r853 col / rDen col % 65536) + 1273259369462121840550566 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r377 col / rDen col % 65536) + 1301653290137199268469152 * (r863 col / rDen col % 65536) + 1332883972147436860221616 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r387 col / rDen col % 65536) + 1171763302158268242993912 * (r873 col / rDen col % 65536) + 1179300467604595038983512 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r397 col / rDen col % 65536) + 1221486773782338212582052 * (r883 col / rDen col % 65536) + 1200737405695025379600402 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r407 col / rDen col % 65536) + 1303223196645314843098432 * (r893 col / rDen col % 65536) + 885161767327222647373504 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r417 col / rDen col % 65536) + 795832943093982358943249 * (r903 col / rDen col % 65536) + 1131082519762263066518031 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r427 col / rDen col % 65536) + 1206441469428762063783982 * (r913 col / rDen col % 65536) + 1225233342332110527838501 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r437 col / rDen col % 65536) + 1089836640124004981138108 * (r923 col / rDen col % 65536) + 1296266451966400375658822 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r447 col / rDen col % 65536) + 1252529166451207130138164 * (r933 col / rDen col % 65536) + 1447182421652942850453223 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r457 col / rDen col % 65536) + 1206758146606634327174622 * (r943 col / rDen col % 65536) + 1204662145987614906037114 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r467 col / rDen col % 65536) + 1145942921163870341566338 * (r953 col / rDen col % 65536) + 1172171512407590853112612 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r477 col / rDen col % 65536) + 1180096629224707117720999 * (r963 col / rDen col % 65536) + 1174541472299194811241555 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r487 col / rDen col % 65536) + 1253667964072285530207220 * (r973 col / rDen col % 65536) + 1142449708597290696036820 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178232892591677271490134071 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_736 (col : Nat) : specialized736 col = jrNat 736 col := by
  rfl

def alphaSpecial736 (b : Nat) : Nat :=
  sumNat (fun j => (specialized736 (20*b+j) - if 736 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_736 (b : Nat) : alphaPart 736 b = alphaSpecial736 b := by
  unfold alphaPart alphaSpecial736
  simp only [specialized_correct_736]

theorem alpha_part_736_0 : alphaPart 736 0 = 4825212574615285180172520 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_1 : alphaPart 736 1 = 5274898247728846428739828 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_2 : alphaPart 736 2 = 5627733993644621164491904 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_3 : alphaPart 736 3 = 6206308477262853917851925 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_4 : alphaPart 736 4 = 5975857638307440308500943 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_5 : alphaPart 736 5 = 7788234488439675443437850 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_6 : alphaPart 736 6 = 6782467041495266487100026 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_7 : alphaPart 736 7 = 7779602172422431686460621 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_8 : alphaPart 736 8 = 4653486274554796622235334 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_9 : alphaPart 736 9 = 7544984180484353158433344 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_10 : alphaPart 736 10 = 6794355728086559892708237 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_11 : alphaPart 736 11 = 7185051121753486117546922 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_12 : alphaPart 736 12 = 5087164148680700724017477 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_13 : alphaPart 736 13 = 7104861633170745131744631 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_14 : alphaPart 736 14 = 6103447816120842019379817 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_15 : alphaPart 736 15 = 6347170596217031840943476 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_16 : alphaPart 736 16 = 7301498692043026032786827 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_17 : alphaPart 736 17 = 4964192208340173550964010 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_18 : alphaPart 736 18 = 5141334158140063023456214 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_19 : alphaPart 736 19 = 4739395772838206332872596 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_20 : alphaPart 736 20 = 5757203354813891615981784 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_21 : alphaPart 736 21 = 5124402148057089327801536 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_22 : alphaPart 736 22 = 6399204320744435612690459 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_23 : alphaPart 736 23 = 5346087298500048558325868 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_24 : alphaPart 736 24 = 8902343613519727071303133 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_25 : alphaPart 736 25 = 5908745381901637616095292 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_26 : alphaPart 736 26 = 4472812097251386248399621 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_27 : alphaPart 736 27 = 6587743508631643489335339 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_28 : alphaPart 736 28 = 5915538441512076861449108 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_29 : alphaPart 736 29 = 6357392707984622509118235 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_30 : alphaPart 736 30 = 6619141455261502221777971 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_31 : alphaPart 736 31 = 5426448428198562110149806 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_32 : alphaPart 736 32 = 6807423269933213088441750 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_33 : alphaPart 736 33 = 6527123917146398031121438 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_34 : alphaPart 736 34 = 8359145714631503970951343 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_35 : alphaPart 736 35 = 4916858176188864323974679 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_36 : alphaPart 736 36 = 4740559096443869430808487 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_37 : alphaPart 736 37 = 6968008445676025618118757 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_38 : alphaPart 736 38 = 4614184719568785668378615 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_39 : alphaPart 736 39 = 5506526013160538949986414 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_40 : alphaPart 736 40 = 7862439557492307565061244 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_41 : alphaPart 736 41 = 4931288650256750193325921 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_42 : alphaPart 736 42 = 7883319479951116021276472 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_43 : alphaPart 736 43 = 5765202333622216029930387 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_44 : alphaPart 736 44 = 3727334620554384174897392 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_45 : alphaPart 736 45 = 5808362999328850111734064 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_46 : alphaPart 736 46 = 6120389000195991286213989 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_47 : alphaPart 736 47 = 4955803042737035000643855 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_48 : alphaPart 736 48 = 6465933950348401860418294 := by
  rw [alpha_special_eq_736]
  decide +kernel
theorem alpha_part_736_49 : alphaPart 736 49 = 6529117880565510108523353 := by
  rw [alpha_special_eq_736]
  decide +kernel

def alphaValues736 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4825212574615285180172520 else (if b < 2 then 5274898247728846428739828 else 5627733993644621164491904)) else (if b < 4 then 6206308477262853917851925 else (if b < 5 then 5975857638307440308500943 else 7788234488439675443437850))) else (if b < 9 then (if b < 7 then 6782467041495266487100026 else (if b < 8 then 7779602172422431686460621 else 4653486274554796622235334)) else (if b < 10 then 7544984180484353158433344 else (if b < 11 then 6794355728086559892708237 else 7185051121753486117546922)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5087164148680700724017477 else (if b < 14 then 7104861633170745131744631 else 6103447816120842019379817)) else (if b < 16 then 6347170596217031840943476 else (if b < 17 then 7301498692043026032786827 else 4964192208340173550964010))) else (if b < 21 then (if b < 19 then 5141334158140063023456214 else (if b < 20 then 4739395772838206332872596 else 5757203354813891615981784)) else (if b < 23 then (if b < 22 then 5124402148057089327801536 else 6399204320744435612690459) else (if b < 24 then 5346087298500048558325868 else 8902343613519727071303133))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5908745381901637616095292 else (if b < 27 then 4472812097251386248399621 else 6587743508631643489335339)) else (if b < 29 then 5915538441512076861449108 else (if b < 30 then 6357392707984622509118235 else 6619141455261502221777971))) else (if b < 34 then (if b < 32 then 5426448428198562110149806 else (if b < 33 then 6807423269933213088441750 else 6527123917146398031121438)) else (if b < 35 then 8359145714631503970951343 else (if b < 36 then 4916858176188864323974679 else 4740559096443869430808487)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6968008445676025618118757 else (if b < 39 then 4614184719568785668378615 else 5506526013160538949986414)) else (if b < 41 then 7862439557492307565061244 else (if b < 42 then 4931288650256750193325921 else 7883319479951116021276472))) else (if b < 46 then (if b < 44 then 5765202333622216029930387 else (if b < 45 then 3727334620554384174897392 else 5808362999328850111734064)) else (if b < 48 then (if b < 47 then 6120389000195991286213989 else 4955803042737035000643855) else (if b < 49 then 6465933950348401860418294 else 6529117880565510108523353))))))

theorem alpha_row_736 : alphaRow 736 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 736 380000000000000000000000000 alphaValues736
  · intro b
    fin_cases b
    · exact alpha_part_736_0
    · exact alpha_part_736_1
    · exact alpha_part_736_2
    · exact alpha_part_736_3
    · exact alpha_part_736_4
    · exact alpha_part_736_5
    · exact alpha_part_736_6
    · exact alpha_part_736_7
    · exact alpha_part_736_8
    · exact alpha_part_736_9
    · exact alpha_part_736_10
    · exact alpha_part_736_11
    · exact alpha_part_736_12
    · exact alpha_part_736_13
    · exact alpha_part_736_14
    · exact alpha_part_736_15
    · exact alpha_part_736_16
    · exact alpha_part_736_17
    · exact alpha_part_736_18
    · exact alpha_part_736_19
    · exact alpha_part_736_20
    · exact alpha_part_736_21
    · exact alpha_part_736_22
    · exact alpha_part_736_23
    · exact alpha_part_736_24
    · exact alpha_part_736_25
    · exact alpha_part_736_26
    · exact alpha_part_736_27
    · exact alpha_part_736_28
    · exact alpha_part_736_29
    · exact alpha_part_736_30
    · exact alpha_part_736_31
    · exact alpha_part_736_32
    · exact alpha_part_736_33
    · exact alpha_part_736_34
    · exact alpha_part_736_35
    · exact alpha_part_736_36
    · exact alpha_part_736_37
    · exact alpha_part_736_38
    · exact alpha_part_736_39
    · exact alpha_part_736_40
    · exact alpha_part_736_41
    · exact alpha_part_736_42
    · exact alpha_part_736_43
    · exact alpha_part_736_44
    · exact alpha_part_736_45
    · exact alpha_part_736_46
    · exact alpha_part_736_47
    · exact alpha_part_736_48
    · exact alpha_part_736_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
