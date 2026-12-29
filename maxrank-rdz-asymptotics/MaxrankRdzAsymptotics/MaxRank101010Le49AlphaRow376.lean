module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized376 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177449974578314494283768899 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_376 (col : Nat) : specialized376 col = jrNat 376 col := by
  rfl

def alphaSpecial376 (b : Nat) : Nat :=
  sumNat (fun j => (specialized376 (20*b+j) - if 376 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_376 (b : Nat) : alphaPart 376 b = alphaSpecial376 b := by
  unfold alphaPart alphaSpecial376
  simp only [specialized_correct_376]

theorem alpha_part_376_0 : alphaPart 376 0 = 6322157708286188099918315 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_1 : alphaPart 376 1 = 6456151055814761874644027 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_2 : alphaPart 376 2 = 6604879020115675785598591 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_3 : alphaPart 376 3 = 5207376701469986777287382 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_4 : alphaPart 376 4 = 7003267582847565920091737 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_5 : alphaPart 376 5 = 6512457485538015484078065 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_6 : alphaPart 376 6 = 6834823659800998899494205 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_7 : alphaPart 376 7 = 6239224962474342756119249 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_8 : alphaPart 376 8 = 5693258652918229759597596 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_9 : alphaPart 376 9 = 4800606614261941139476044 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_10 : alphaPart 376 10 = 5125447647161025354094902 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_11 : alphaPart 376 11 = 6330667063585328742591612 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_12 : alphaPart 376 12 = 5855920690598731030631462 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_13 : alphaPart 376 13 = 5353930742225239302744086 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_14 : alphaPart 376 14 = 5501088994504743829544423 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_15 : alphaPart 376 15 = 7134676897946239430859040 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_16 : alphaPart 376 16 = 5625379506820406799213380 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_17 : alphaPart 376 17 = 6398025055059335815031612 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_18 : alphaPart 376 18 = 6845304525142852505597046 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_19 : alphaPart 376 19 = 6577740475770623498281860 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_20 : alphaPart 376 20 = 6043015929970728286191659 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_21 : alphaPart 376 21 = 6557833867296118885621670 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_22 : alphaPart 376 22 = 5633136770502715039900822 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_23 : alphaPart 376 23 = 4086499174624014393900999 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_24 : alphaPart 376 24 = 4791208972862046359027900 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_25 : alphaPart 376 25 = 4572302753261409886863343 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_26 : alphaPart 376 26 = 6201809748200703001147730 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_27 : alphaPart 376 27 = 4082866150107857006199224 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_28 : alphaPart 376 28 = 7142107967472951566381612 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_29 : alphaPart 376 29 = 6382537135293312206060583 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_30 : alphaPart 376 30 = 7668933333635598021746269 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_31 : alphaPart 376 31 = 5357170681590473262861536 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_32 : alphaPart 376 32 = 8517861765102922752272301 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_33 : alphaPart 376 33 = 7116935682089011761896298 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_34 : alphaPart 376 34 = 4725676731648471974697946 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_35 : alphaPart 376 35 = 3838454997235709988477234 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_36 : alphaPart 376 36 = 4711467177903619757127621 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_37 : alphaPart 376 37 = 6299335177663964534092340 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_38 : alphaPart 376 38 = 6184805118443844414090341 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_39 : alphaPart 376 39 = 6056225102495293753703368 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_40 : alphaPart 376 40 = 7760427337126224621013122 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_41 : alphaPart 376 41 = 5948485560742327706672196 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_42 : alphaPart 376 42 = 7392137806446876279635091 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_43 : alphaPart 376 43 = 7971461078872858278591331 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_44 : alphaPart 376 44 = 6534633986250790958535730 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_45 : alphaPart 376 45 = 6468195285239474284384705 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_46 : alphaPart 376 46 = 6348880129680289154759234 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_47 : alphaPart 376 47 = 3738944708896075637306976 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_48 : alphaPart 376 48 = 4734991689741631068126229 := by
  rw [alpha_special_eq_376]
  decide +kernel
theorem alpha_part_376_49 : alphaPart 376 49 = 7554564142205142400897078 := by
  rw [alpha_special_eq_376]
  decide +kernel

def alphaValues376 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6322157708286188099918315 else (if b < 2 then 6456151055814761874644027 else 6604879020115675785598591)) else (if b < 4 then 5207376701469986777287382 else (if b < 5 then 7003267582847565920091737 else 6512457485538015484078065))) else (if b < 9 then (if b < 7 then 6834823659800998899494205 else (if b < 8 then 6239224962474342756119249 else 5693258652918229759597596)) else (if b < 10 then 4800606614261941139476044 else (if b < 11 then 5125447647161025354094902 else 6330667063585328742591612)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5855920690598731030631462 else (if b < 14 then 5353930742225239302744086 else 5501088994504743829544423)) else (if b < 16 then 7134676897946239430859040 else (if b < 17 then 5625379506820406799213380 else 6398025055059335815031612))) else (if b < 21 then (if b < 19 then 6845304525142852505597046 else (if b < 20 then 6577740475770623498281860 else 6043015929970728286191659)) else (if b < 23 then (if b < 22 then 6557833867296118885621670 else 5633136770502715039900822) else (if b < 24 then 4086499174624014393900999 else 4791208972862046359027900))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4572302753261409886863343 else (if b < 27 then 6201809748200703001147730 else 4082866150107857006199224)) else (if b < 29 then 7142107967472951566381612 else (if b < 30 then 6382537135293312206060583 else 7668933333635598021746269))) else (if b < 34 then (if b < 32 then 5357170681590473262861536 else (if b < 33 then 8517861765102922752272301 else 7116935682089011761896298)) else (if b < 35 then 4725676731648471974697946 else (if b < 36 then 3838454997235709988477234 else 4711467177903619757127621)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6299335177663964534092340 else (if b < 39 then 6184805118443844414090341 else 6056225102495293753703368)) else (if b < 41 then 7760427337126224621013122 else (if b < 42 then 5948485560742327706672196 else 7392137806446876279635091))) else (if b < 46 then (if b < 44 then 7971461078872858278591331 else (if b < 45 then 6534633986250790958535730 else 6468195285239474284384705)) else (if b < 48 then (if b < 47 then 6348880129680289154759234 else 3738944708896075637306976) else (if b < 49 then 4734991689741631068126229 else 7554564142205142400897078))))))

theorem alpha_row_376 : alphaRow 376 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 376 380000000000000000000000000 alphaValues376
  · intro b
    fin_cases b
    · exact alpha_part_376_0
    · exact alpha_part_376_1
    · exact alpha_part_376_2
    · exact alpha_part_376_3
    · exact alpha_part_376_4
    · exact alpha_part_376_5
    · exact alpha_part_376_6
    · exact alpha_part_376_7
    · exact alpha_part_376_8
    · exact alpha_part_376_9
    · exact alpha_part_376_10
    · exact alpha_part_376_11
    · exact alpha_part_376_12
    · exact alpha_part_376_13
    · exact alpha_part_376_14
    · exact alpha_part_376_15
    · exact alpha_part_376_16
    · exact alpha_part_376_17
    · exact alpha_part_376_18
    · exact alpha_part_376_19
    · exact alpha_part_376_20
    · exact alpha_part_376_21
    · exact alpha_part_376_22
    · exact alpha_part_376_23
    · exact alpha_part_376_24
    · exact alpha_part_376_25
    · exact alpha_part_376_26
    · exact alpha_part_376_27
    · exact alpha_part_376_28
    · exact alpha_part_376_29
    · exact alpha_part_376_30
    · exact alpha_part_376_31
    · exact alpha_part_376_32
    · exact alpha_part_376_33
    · exact alpha_part_376_34
    · exact alpha_part_376_35
    · exact alpha_part_376_36
    · exact alpha_part_376_37
    · exact alpha_part_376_38
    · exact alpha_part_376_39
    · exact alpha_part_376_40
    · exact alpha_part_376_41
    · exact alpha_part_376_42
    · exact alpha_part_376_43
    · exact alpha_part_376_44
    · exact alpha_part_376_45
    · exact alpha_part_376_46
    · exact alpha_part_376_47
    · exact alpha_part_376_48
    · exact alpha_part_376_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
