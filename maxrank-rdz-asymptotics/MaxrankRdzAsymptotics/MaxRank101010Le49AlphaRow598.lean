module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized598 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178346729970928139650356940 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_598 (col : Nat) : specialized598 col = jrNat 598 col := by
  rfl

def alphaSpecial598 (b : Nat) : Nat :=
  sumNat (fun j => (specialized598 (20*b+j) - if 598 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_598 (b : Nat) : alphaPart 598 b = alphaSpecial598 b := by
  unfold alphaPart alphaSpecial598
  simp only [specialized_correct_598]

theorem alpha_part_598_0 : alphaPart 598 0 = 5264868874166266356337607 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_1 : alphaPart 598 1 = 5361194104007106545460104 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_2 : alphaPart 598 2 = 5595260476168645483794664 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_3 : alphaPart 598 3 = 5455906622126346959405298 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_4 : alphaPart 598 4 = 5929650458290963450113103 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_5 : alphaPart 598 5 = 4929872986351042544815840 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_6 : alphaPart 598 6 = 7539259717591656763913883 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_7 : alphaPart 598 7 = 6862166462312230771476114 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_8 : alphaPart 598 8 = 7653435009773141961380896 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_9 : alphaPart 598 9 = 7278732151070784566411194 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_10 : alphaPart 598 10 = 5512651207151081773381950 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_11 : alphaPart 598 11 = 6433119312553451769925482 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_12 : alphaPart 598 12 = 6800680312781533875802127 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_13 : alphaPart 598 13 = 7069083370092743381757217 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_14 : alphaPart 598 14 = 6257978251387623259883600 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_15 : alphaPart 598 15 = 4172945231935074452379174 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_16 : alphaPart 598 16 = 6156602186424561714518519 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_17 : alphaPart 598 17 = 4619090120426917058417174 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_18 : alphaPart 598 18 = 5401224755307936726074024 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_19 : alphaPart 598 19 = 5715043085787122411316099 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_20 : alphaPart 598 20 = 7937974636776946359151659 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_21 : alphaPart 598 21 = 5847852241786954914359474 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_22 : alphaPart 598 22 = 5926168265152391896655402 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_23 : alphaPart 598 23 = 4765801856732626036809887 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_24 : alphaPart 598 24 = 7278444906985918480580578 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_25 : alphaPart 598 25 = 4297950532815130245099408 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_26 : alphaPart 598 26 = 6373504866843516174297442 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_27 : alphaPart 598 27 = 8002875868293585403609131 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_28 : alphaPart 598 28 = 5577925065715135162718178 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_29 : alphaPart 598 29 = 7191207613782912414330012 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_30 : alphaPart 598 30 = 8853099689553905408178573 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_31 : alphaPart 598 31 = 8029542527972843173779559 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_32 : alphaPart 598 32 = 6406261689964850657649741 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_33 : alphaPart 598 33 = 6123804463903372925618492 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_34 : alphaPart 598 34 = 6251656578498741725571677 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_35 : alphaPart 598 35 = 4722905249493967941064530 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_36 : alphaPart 598 36 = 6515608291347142744956306 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_37 : alphaPart 598 37 = 4812047882362028503778372 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_38 : alphaPart 598 38 = 5329470417964991836193053 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_39 : alphaPart 598 39 = 5412688128842987136916576 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_40 : alphaPart 598 40 = 6269502132198441541897647 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_41 : alphaPart 598 41 = 6777476786676994027914514 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_42 : alphaPart 598 42 = 6282338365906370727876913 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_43 : alphaPart 598 43 = 6249709189923330721009084 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_44 : alphaPart 598 44 = 5161260048358375118649084 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_45 : alphaPart 598 45 = 5756312363688112956583933 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_46 : alphaPart 598 46 = 5385148902626044992896413 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_47 : alphaPart 598 47 = 4620312554090494326317979 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_48 : alphaPart 598 48 = 8637240072418971455705011 := by
  rw [alpha_special_eq_598]
  decide +kernel
theorem alpha_part_598_49 : alphaPart 598 49 = 4686212908223962078473223 := by
  rw [alpha_special_eq_598]
  decide +kernel

def alphaValues598 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5264868874166266356337607 else (if b < 2 then 5361194104007106545460104 else 5595260476168645483794664)) else (if b < 4 then 5455906622126346959405298 else (if b < 5 then 5929650458290963450113103 else 4929872986351042544815840))) else (if b < 9 then (if b < 7 then 7539259717591656763913883 else (if b < 8 then 6862166462312230771476114 else 7653435009773141961380896)) else (if b < 10 then 7278732151070784566411194 else (if b < 11 then 5512651207151081773381950 else 6433119312553451769925482)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6800680312781533875802127 else (if b < 14 then 7069083370092743381757217 else 6257978251387623259883600)) else (if b < 16 then 4172945231935074452379174 else (if b < 17 then 6156602186424561714518519 else 4619090120426917058417174))) else (if b < 21 then (if b < 19 then 5401224755307936726074024 else (if b < 20 then 5715043085787122411316099 else 7937974636776946359151659)) else (if b < 23 then (if b < 22 then 5847852241786954914359474 else 5926168265152391896655402) else (if b < 24 then 4765801856732626036809887 else 7278444906985918480580578))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4297950532815130245099408 else (if b < 27 then 6373504866843516174297442 else 8002875868293585403609131)) else (if b < 29 then 5577925065715135162718178 else (if b < 30 then 7191207613782912414330012 else 8853099689553905408178573))) else (if b < 34 then (if b < 32 then 8029542527972843173779559 else (if b < 33 then 6406261689964850657649741 else 6123804463903372925618492)) else (if b < 35 then 6251656578498741725571677 else (if b < 36 then 4722905249493967941064530 else 6515608291347142744956306)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4812047882362028503778372 else (if b < 39 then 5329470417964991836193053 else 5412688128842987136916576)) else (if b < 41 then 6269502132198441541897647 else (if b < 42 then 6777476786676994027914514 else 6282338365906370727876913))) else (if b < 46 then (if b < 44 then 6249709189923330721009084 else (if b < 45 then 5161260048358375118649084 else 5756312363688112956583933)) else (if b < 48 then (if b < 47 then 5385148902626044992896413 else 4620312554090494326317979) else (if b < 49 then 8637240072418971455705011 else 4686212908223962078473223))))))

theorem alpha_row_598 : alphaRow 598 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 598 380000000000000000000000000 alphaValues598
  · intro b
    fin_cases b
    · exact alpha_part_598_0
    · exact alpha_part_598_1
    · exact alpha_part_598_2
    · exact alpha_part_598_3
    · exact alpha_part_598_4
    · exact alpha_part_598_5
    · exact alpha_part_598_6
    · exact alpha_part_598_7
    · exact alpha_part_598_8
    · exact alpha_part_598_9
    · exact alpha_part_598_10
    · exact alpha_part_598_11
    · exact alpha_part_598_12
    · exact alpha_part_598_13
    · exact alpha_part_598_14
    · exact alpha_part_598_15
    · exact alpha_part_598_16
    · exact alpha_part_598_17
    · exact alpha_part_598_18
    · exact alpha_part_598_19
    · exact alpha_part_598_20
    · exact alpha_part_598_21
    · exact alpha_part_598_22
    · exact alpha_part_598_23
    · exact alpha_part_598_24
    · exact alpha_part_598_25
    · exact alpha_part_598_26
    · exact alpha_part_598_27
    · exact alpha_part_598_28
    · exact alpha_part_598_29
    · exact alpha_part_598_30
    · exact alpha_part_598_31
    · exact alpha_part_598_32
    · exact alpha_part_598_33
    · exact alpha_part_598_34
    · exact alpha_part_598_35
    · exact alpha_part_598_36
    · exact alpha_part_598_37
    · exact alpha_part_598_38
    · exact alpha_part_598_39
    · exact alpha_part_598_40
    · exact alpha_part_598_41
    · exact alpha_part_598_42
    · exact alpha_part_598_43
    · exact alpha_part_598_44
    · exact alpha_part_598_45
    · exact alpha_part_598_46
    · exact alpha_part_598_47
    · exact alpha_part_598_48
    · exact alpha_part_598_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
