module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized176 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176369726882417540241108663 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_176 (col : Nat) : specialized176 col = jrNat 176 col := by
  rfl

def alphaSpecial176 (b : Nat) : Nat :=
  sumNat (fun j => (specialized176 (20*b+j) - if 176 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_176 (b : Nat) : alphaPart 176 b = alphaSpecial176 b := by
  unfold alphaPart alphaSpecial176
  simp only [specialized_correct_176]

theorem alpha_part_176_0 : alphaPart 176 0 = 5078816350935300792048145 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_1 : alphaPart 176 1 = 5215066031815913965285675 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_2 : alphaPart 176 2 = 4492610271977235818422748 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_3 : alphaPart 176 3 = 6187801085349170747940567 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_4 : alphaPart 176 4 = 6477910315319267356159522 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_5 : alphaPart 176 5 = 4664683742372774878468741 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_6 : alphaPart 176 6 = 7496352531815083453530311 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_7 : alphaPart 176 7 = 5041730879453659752179345 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_8 : alphaPart 176 8 = 4973201960306205977031820 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_9 : alphaPart 176 9 = 5161188567572745250417502 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_10 : alphaPart 176 10 = 6799527170775748646529719 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_11 : alphaPart 176 11 = 5029521847684401275374144 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_12 : alphaPart 176 12 = 6863887787215516188117228 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_13 : alphaPart 176 13 = 5839957270315232803338227 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_14 : alphaPart 176 14 = 5213943589152430765744158 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_15 : alphaPart 176 15 = 5685849593113165376875370 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_16 : alphaPart 176 16 = 5151035580757811532492707 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_17 : alphaPart 176 17 = 6650506654632800973465867 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_18 : alphaPart 176 18 = 6480883066955157788672695 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_19 : alphaPart 176 19 = 7109513579999675902035997 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_20 : alphaPart 176 20 = 6594938617909312934287877 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_21 : alphaPart 176 21 = 4494752215898996744975917 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_22 : alphaPart 176 22 = 4504657301109293056455900 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_23 : alphaPart 176 23 = 8015827695438656885178310 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_24 : alphaPart 176 24 = 6284917143283395705912928 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_25 : alphaPart 176 25 = 5184558707543080548205545 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_26 : alphaPart 176 26 = 3829113071451828154555598 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_27 : alphaPart 176 27 = 8024134888782046735264430 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_28 : alphaPart 176 28 = 4399065860877553749866897 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_29 : alphaPart 176 29 = 6639630727574228644249833 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_30 : alphaPart 176 30 = 5218851019034405041096290 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_31 : alphaPart 176 31 = 7669040554260156188318156 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_32 : alphaPart 176 32 = 5958096380685270415199136 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_33 : alphaPart 176 33 = 7778056008942201407970040 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_34 : alphaPart 176 34 = 7709409071089468647984404 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_35 : alphaPart 176 35 = 5955870115495612049354912 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_36 : alphaPart 176 36 = 5661978288210656520792792 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_37 : alphaPart 176 37 = 5869298894680945551923321 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_38 : alphaPart 176 38 = 6248826238607619767795930 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_39 : alphaPart 176 39 = 8888530053073181829607327 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_40 : alphaPart 176 40 = 7167955395395675655239048 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_41 : alphaPart 176 41 = 5594970296597612480012838 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_42 : alphaPart 176 42 = 7130366941375685217813863 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_43 : alphaPart 176 43 = 6652280937687265360345201 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_44 : alphaPart 176 44 = 6790980916692923911198378 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_45 : alphaPart 176 45 = 4754196516780388686280060 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_46 : alphaPart 176 46 = 5482309704516068089056753 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_47 : alphaPart 176 47 = 7742793334487458919283693 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_48 : alphaPart 176 48 = 6132414837151043631087521 := by
  rw [alpha_special_eq_176]
  decide +kernel
theorem alpha_part_176_49 : alphaPart 176 49 = 5790026730571622462658166 := by
  rw [alpha_special_eq_176]
  decide +kernel

def alphaValues176 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5078816350935300792048145 else (if b < 2 then 5215066031815913965285675 else 4492610271977235818422748)) else (if b < 4 then 6187801085349170747940567 else (if b < 5 then 6477910315319267356159522 else 4664683742372774878468741))) else (if b < 9 then (if b < 7 then 7496352531815083453530311 else (if b < 8 then 5041730879453659752179345 else 4973201960306205977031820)) else (if b < 10 then 5161188567572745250417502 else (if b < 11 then 6799527170775748646529719 else 5029521847684401275374144)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6863887787215516188117228 else (if b < 14 then 5839957270315232803338227 else 5213943589152430765744158)) else (if b < 16 then 5685849593113165376875370 else (if b < 17 then 5151035580757811532492707 else 6650506654632800973465867))) else (if b < 21 then (if b < 19 then 6480883066955157788672695 else (if b < 20 then 7109513579999675902035997 else 6594938617909312934287877)) else (if b < 23 then (if b < 22 then 4494752215898996744975917 else 4504657301109293056455900) else (if b < 24 then 8015827695438656885178310 else 6284917143283395705912928))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5184558707543080548205545 else (if b < 27 then 3829113071451828154555598 else 8024134888782046735264430)) else (if b < 29 then 4399065860877553749866897 else (if b < 30 then 6639630727574228644249833 else 5218851019034405041096290))) else (if b < 34 then (if b < 32 then 7669040554260156188318156 else (if b < 33 then 5958096380685270415199136 else 7778056008942201407970040)) else (if b < 35 then 7709409071089468647984404 else (if b < 36 then 5955870115495612049354912 else 5661978288210656520792792)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5869298894680945551923321 else (if b < 39 then 6248826238607619767795930 else 8888530053073181829607327)) else (if b < 41 then 7167955395395675655239048 else (if b < 42 then 5594970296597612480012838 else 7130366941375685217813863))) else (if b < 46 then (if b < 44 then 6652280937687265360345201 else (if b < 45 then 6790980916692923911198378 else 4754196516780388686280060)) else (if b < 48 then (if b < 47 then 5482309704516068089056753 else 7742793334487458919283693) else (if b < 49 then 6132414837151043631087521 else 5790026730571622462658166))))))

theorem alpha_row_176 : alphaRow 176 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 176 380000000000000000000000000 alphaValues176
  · intro b
    fin_cases b
    · exact alpha_part_176_0
    · exact alpha_part_176_1
    · exact alpha_part_176_2
    · exact alpha_part_176_3
    · exact alpha_part_176_4
    · exact alpha_part_176_5
    · exact alpha_part_176_6
    · exact alpha_part_176_7
    · exact alpha_part_176_8
    · exact alpha_part_176_9
    · exact alpha_part_176_10
    · exact alpha_part_176_11
    · exact alpha_part_176_12
    · exact alpha_part_176_13
    · exact alpha_part_176_14
    · exact alpha_part_176_15
    · exact alpha_part_176_16
    · exact alpha_part_176_17
    · exact alpha_part_176_18
    · exact alpha_part_176_19
    · exact alpha_part_176_20
    · exact alpha_part_176_21
    · exact alpha_part_176_22
    · exact alpha_part_176_23
    · exact alpha_part_176_24
    · exact alpha_part_176_25
    · exact alpha_part_176_26
    · exact alpha_part_176_27
    · exact alpha_part_176_28
    · exact alpha_part_176_29
    · exact alpha_part_176_30
    · exact alpha_part_176_31
    · exact alpha_part_176_32
    · exact alpha_part_176_33
    · exact alpha_part_176_34
    · exact alpha_part_176_35
    · exact alpha_part_176_36
    · exact alpha_part_176_37
    · exact alpha_part_176_38
    · exact alpha_part_176_39
    · exact alpha_part_176_40
    · exact alpha_part_176_41
    · exact alpha_part_176_42
    · exact alpha_part_176_43
    · exact alpha_part_176_44
    · exact alpha_part_176_45
    · exact alpha_part_176_46
    · exact alpha_part_176_47
    · exact alpha_part_176_48
    · exact alpha_part_176_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
