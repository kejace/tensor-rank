module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized76 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178190799956886101140557960 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_76 (col : Nat) : specialized76 col = jrNat 76 col := by
  rfl

def alphaSpecial76 (b : Nat) : Nat :=
  sumNat (fun j => (specialized76 (20*b+j) - if 76 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_76 (b : Nat) : alphaPart 76 b = alphaSpecial76 b := by
  unfold alphaPart alphaSpecial76
  simp only [specialized_correct_76]

theorem alpha_part_76_0 : alphaPart 76 0 = 6164087579346487216238301 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_1 : alphaPart 76 1 = 5882032588998117951867693 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_2 : alphaPart 76 2 = 5783004697934476926174383 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_3 : alphaPart 76 3 = 6910321578801760379126146 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_4 : alphaPart 76 4 = 8125621075283980601638338 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_5 : alphaPart 76 5 = 7558023964473486059861653 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_6 : alphaPart 76 6 = 5706510794125542143424838 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_7 : alphaPart 76 7 = 6135005726881533319796605 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_8 : alphaPart 76 8 = 8013131881668998289092756 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_9 : alphaPart 76 9 = 5184118868790600186081507 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_10 : alphaPart 76 10 = 5602579563573204882428757 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_11 : alphaPart 76 11 = 5645326365164605474803912 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_12 : alphaPart 76 12 = 8237153201013505024170260 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_13 : alphaPart 76 13 = 6263558676593031201624774 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_14 : alphaPart 76 14 = 3471360007180692934734058 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_15 : alphaPart 76 15 = 6091769624581566680548362 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_16 : alphaPart 76 16 = 6226671313973577313066965 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_17 : alphaPart 76 17 = 5492733037194220431553786 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_18 : alphaPart 76 18 = 7631064008691010765605212 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_19 : alphaPart 76 19 = 7137253134966259637606732 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_20 : alphaPart 76 20 = 6342466708583231292921232 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_21 : alphaPart 76 21 = 6268027288515357194298087 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_22 : alphaPart 76 22 = 7698128115115257287479175 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_23 : alphaPart 76 23 = 6315713064569649831972479 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_24 : alphaPart 76 24 = 4236581074928202980167672 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_25 : alphaPart 76 25 = 5527227269189193072372258 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_26 : alphaPart 76 26 = 4599748057633701127513291 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_27 : alphaPart 76 27 = 6345406649567148993547336 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_28 : alphaPart 76 28 = 6019545186544784594249264 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_29 : alphaPart 76 29 = 5440444378215630312319121 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_30 : alphaPart 76 30 = 5774506210875583343420035 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_31 : alphaPart 76 31 = 6085825250408202847149151 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_32 : alphaPart 76 32 = 6851628935650551952828435 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_33 : alphaPart 76 33 = 6631955806561680805004632 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_34 : alphaPart 76 34 = 5693291646307700699710365 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_35 : alphaPart 76 35 = 5358901857401872048842239 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_36 : alphaPart 76 36 = 6844091147936058072618827 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_37 : alphaPart 76 37 = 4930255187732187107769383 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_38 : alphaPart 76 38 = 5860811977561211502404248 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_39 : alphaPart 76 39 = 7298055165883596063861660 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_40 : alphaPart 76 40 = 6706558285180978315890542 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_41 : alphaPart 76 41 = 5606880882597091396043133 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_42 : alphaPart 76 42 = 5537867400706224187115428 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_43 : alphaPart 76 43 = 6956618641951305522698518 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_44 : alphaPart 76 44 = 6565766487581938067033117 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_45 : alphaPart 76 45 = 6052952792703697328548877 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_46 : alphaPart 76 46 = 7697830461040761441576181 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_47 : alphaPart 76 47 = 5624519270522872753126027 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_48 : alphaPart 76 48 = 6039899788108802031077538 := by
  rw [alpha_special_eq_76]
  decide +kernel
theorem alpha_part_76_49 : alphaPart 76 49 = 7068808900231458183617818 := by
  rw [alpha_special_eq_76]
  decide +kernel

def alphaValues76 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6164087579346487216238301 else (if b < 2 then 5882032588998117951867693 else 5783004697934476926174383)) else (if b < 4 then 6910321578801760379126146 else (if b < 5 then 8125621075283980601638338 else 7558023964473486059861653))) else (if b < 9 then (if b < 7 then 5706510794125542143424838 else (if b < 8 then 6135005726881533319796605 else 8013131881668998289092756)) else (if b < 10 then 5184118868790600186081507 else (if b < 11 then 5602579563573204882428757 else 5645326365164605474803912)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8237153201013505024170260 else (if b < 14 then 6263558676593031201624774 else 3471360007180692934734058)) else (if b < 16 then 6091769624581566680548362 else (if b < 17 then 6226671313973577313066965 else 5492733037194220431553786))) else (if b < 21 then (if b < 19 then 7631064008691010765605212 else (if b < 20 then 7137253134966259637606732 else 6342466708583231292921232)) else (if b < 23 then (if b < 22 then 6268027288515357194298087 else 7698128115115257287479175) else (if b < 24 then 6315713064569649831972479 else 4236581074928202980167672))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5527227269189193072372258 else (if b < 27 then 4599748057633701127513291 else 6345406649567148993547336)) else (if b < 29 then 6019545186544784594249264 else (if b < 30 then 5440444378215630312319121 else 5774506210875583343420035))) else (if b < 34 then (if b < 32 then 6085825250408202847149151 else (if b < 33 then 6851628935650551952828435 else 6631955806561680805004632)) else (if b < 35 then 5693291646307700699710365 else (if b < 36 then 5358901857401872048842239 else 6844091147936058072618827)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4930255187732187107769383 else (if b < 39 then 5860811977561211502404248 else 7298055165883596063861660)) else (if b < 41 then 6706558285180978315890542 else (if b < 42 then 5606880882597091396043133 else 5537867400706224187115428))) else (if b < 46 then (if b < 44 then 6956618641951305522698518 else (if b < 45 then 6565766487581938067033117 else 6052952792703697328548877)) else (if b < 48 then (if b < 47 then 7697830461040761441576181 else 5624519270522872753126027) else (if b < 49 then 6039899788108802031077538 else 7068808900231458183617818))))))

theorem alpha_row_76 : alphaRow 76 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 76 380000000000000000000000000 alphaValues76
  · intro b
    fin_cases b
    · exact alpha_part_76_0
    · exact alpha_part_76_1
    · exact alpha_part_76_2
    · exact alpha_part_76_3
    · exact alpha_part_76_4
    · exact alpha_part_76_5
    · exact alpha_part_76_6
    · exact alpha_part_76_7
    · exact alpha_part_76_8
    · exact alpha_part_76_9
    · exact alpha_part_76_10
    · exact alpha_part_76_11
    · exact alpha_part_76_12
    · exact alpha_part_76_13
    · exact alpha_part_76_14
    · exact alpha_part_76_15
    · exact alpha_part_76_16
    · exact alpha_part_76_17
    · exact alpha_part_76_18
    · exact alpha_part_76_19
    · exact alpha_part_76_20
    · exact alpha_part_76_21
    · exact alpha_part_76_22
    · exact alpha_part_76_23
    · exact alpha_part_76_24
    · exact alpha_part_76_25
    · exact alpha_part_76_26
    · exact alpha_part_76_27
    · exact alpha_part_76_28
    · exact alpha_part_76_29
    · exact alpha_part_76_30
    · exact alpha_part_76_31
    · exact alpha_part_76_32
    · exact alpha_part_76_33
    · exact alpha_part_76_34
    · exact alpha_part_76_35
    · exact alpha_part_76_36
    · exact alpha_part_76_37
    · exact alpha_part_76_38
    · exact alpha_part_76_39
    · exact alpha_part_76_40
    · exact alpha_part_76_41
    · exact alpha_part_76_42
    · exact alpha_part_76_43
    · exact alpha_part_76_44
    · exact alpha_part_76_45
    · exact alpha_part_76_46
    · exact alpha_part_76_47
    · exact alpha_part_76_48
    · exact alpha_part_76_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
