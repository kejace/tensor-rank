module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized576 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177693530989269737626599564 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_576 (col : Nat) : specialized576 col = jrNat 576 col := by
  rfl

def alphaSpecial576 (b : Nat) : Nat :=
  sumNat (fun j => (specialized576 (20*b+j) - if 576 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_576 (b : Nat) : alphaPart 576 b = alphaSpecial576 b := by
  unfold alphaPart alphaSpecial576
  simp only [specialized_correct_576]

theorem alpha_part_576_0 : alphaPart 576 0 = 5171763192387989122618304 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_1 : alphaPart 576 1 = 6235463139984237743960742 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_2 : alphaPart 576 2 = 5914687457108978267382690 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_3 : alphaPart 576 3 = 5631753700933539902762173 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_4 : alphaPart 576 4 = 5406553649967513074286788 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_5 : alphaPart 576 5 = 5289201229137529562216504 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_6 : alphaPart 576 6 = 5140537960874961734011858 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_7 : alphaPart 576 7 = 5318752441355665959088857 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_8 : alphaPart 576 8 = 5623723903019486666936716 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_9 : alphaPart 576 9 = 5159114581847822086596010 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_10 : alphaPart 576 10 = 5360616356603594977420632 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_11 : alphaPart 576 11 = 4190017000552220089180905 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_12 : alphaPart 576 12 = 5377776732072030115004953 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_13 : alphaPart 576 13 = 5943076766606029154235621 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_14 : alphaPart 576 14 = 4388875871323285558074892 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_15 : alphaPart 576 15 = 5228407029513812210105666 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_16 : alphaPart 576 16 = 4614711657734606043747517 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_17 : alphaPart 576 17 = 5249875663202235190536016 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_18 : alphaPart 576 18 = 6354404097964312231613913 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_19 : alphaPart 576 19 = 4951409970476904969421873 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_20 : alphaPart 576 20 = 4752461900147091819760429 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_21 : alphaPart 576 21 = 5076988818305237034430895 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_22 : alphaPart 576 22 = 4728349298646285900944461 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_23 : alphaPart 576 23 = 5878454124499605245436858 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_24 : alphaPart 576 24 = 6958131471751276353389665 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_25 : alphaPart 576 25 = 4788630045243493316507974 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_26 : alphaPart 576 26 = 4728254955963392260612391 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_27 : alphaPart 576 27 = 5552653884473624719476316 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_28 : alphaPart 576 28 = 5213285010066474985099300 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_29 : alphaPart 576 29 = 5600469230830682333577611 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_30 : alphaPart 576 30 = 5420429353200445384512111 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_31 : alphaPart 576 31 = 7407827780138383447231242 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_32 : alphaPart 576 32 = 5366255428587413651650322 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_33 : alphaPart 576 33 = 5632561178560495277547951 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_34 : alphaPart 576 34 = 5451213780437852850063107 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_35 : alphaPart 576 35 = 5450177292199008923371122 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_36 : alphaPart 576 36 = 4750065883332273739130048 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_37 : alphaPart 576 37 = 5727532742018078810125381 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_38 : alphaPart 576 38 = 4885294297470429036234611 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_39 : alphaPart 576 39 = 5531525932713751223280622 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_40 : alphaPart 576 40 = 5291094553113808206043223 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_41 : alphaPart 576 41 = 5919244864901704876184103 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_42 : alphaPart 576 42 = 6217094438189578842497097 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_43 : alphaPart 576 43 = 6724535418690233695018324 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_44 : alphaPart 576 44 = 4733708909516120705248222 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_45 : alphaPart 576 45 = 4193718458016575645390335 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_46 : alphaPart 576 46 = 4722838984756735506920520 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_47 : alphaPart 576 47 = 4688856008895491248994485 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_48 : alphaPart 576 48 = 4412690972506251671069089 := by
  rw [alpha_special_eq_576]
  decide +kernel
theorem alpha_part_576_49 : alphaPart 576 49 = 4779998705368145012767614 := by
  rw [alpha_special_eq_576]
  decide +kernel

def alphaValues576 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5171763192387989122618304 else (if b < 2 then 6235463139984237743960742 else 5914687457108978267382690)) else (if b < 4 then 5631753700933539902762173 else (if b < 5 then 5406553649967513074286788 else 5289201229137529562216504))) else (if b < 9 then (if b < 7 then 5140537960874961734011858 else (if b < 8 then 5318752441355665959088857 else 5623723903019486666936716)) else (if b < 10 then 5159114581847822086596010 else (if b < 11 then 5360616356603594977420632 else 4190017000552220089180905)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5377776732072030115004953 else (if b < 14 then 5943076766606029154235621 else 4388875871323285558074892)) else (if b < 16 then 5228407029513812210105666 else (if b < 17 then 4614711657734606043747517 else 5249875663202235190536016))) else (if b < 21 then (if b < 19 then 6354404097964312231613913 else (if b < 20 then 4951409970476904969421873 else 4752461900147091819760429)) else (if b < 23 then (if b < 22 then 5076988818305237034430895 else 4728349298646285900944461) else (if b < 24 then 5878454124499605245436858 else 6958131471751276353389665))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4788630045243493316507974 else (if b < 27 then 4728254955963392260612391 else 5552653884473624719476316)) else (if b < 29 then 5213285010066474985099300 else (if b < 30 then 5600469230830682333577611 else 5420429353200445384512111))) else (if b < 34 then (if b < 32 then 7407827780138383447231242 else (if b < 33 then 5366255428587413651650322 else 5632561178560495277547951)) else (if b < 35 then 5451213780437852850063107 else (if b < 36 then 5450177292199008923371122 else 4750065883332273739130048)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5727532742018078810125381 else (if b < 39 then 4885294297470429036234611 else 5531525932713751223280622)) else (if b < 41 then 5291094553113808206043223 else (if b < 42 then 5919244864901704876184103 else 6217094438189578842497097))) else (if b < 46 then (if b < 44 then 6724535418690233695018324 else (if b < 45 then 4733708909516120705248222 else 4193718458016575645390335)) else (if b < 48 then (if b < 47 then 4722838984756735506920520 else 4688856008895491248994485) else (if b < 49 then 4412690972506251671069089 else 4779998705368145012767614))))))

theorem alpha_row_576 : alphaRow 576 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 576 380000000000000000000000000 alphaValues576
  · intro b
    fin_cases b
    · exact alpha_part_576_0
    · exact alpha_part_576_1
    · exact alpha_part_576_2
    · exact alpha_part_576_3
    · exact alpha_part_576_4
    · exact alpha_part_576_5
    · exact alpha_part_576_6
    · exact alpha_part_576_7
    · exact alpha_part_576_8
    · exact alpha_part_576_9
    · exact alpha_part_576_10
    · exact alpha_part_576_11
    · exact alpha_part_576_12
    · exact alpha_part_576_13
    · exact alpha_part_576_14
    · exact alpha_part_576_15
    · exact alpha_part_576_16
    · exact alpha_part_576_17
    · exact alpha_part_576_18
    · exact alpha_part_576_19
    · exact alpha_part_576_20
    · exact alpha_part_576_21
    · exact alpha_part_576_22
    · exact alpha_part_576_23
    · exact alpha_part_576_24
    · exact alpha_part_576_25
    · exact alpha_part_576_26
    · exact alpha_part_576_27
    · exact alpha_part_576_28
    · exact alpha_part_576_29
    · exact alpha_part_576_30
    · exact alpha_part_576_31
    · exact alpha_part_576_32
    · exact alpha_part_576_33
    · exact alpha_part_576_34
    · exact alpha_part_576_35
    · exact alpha_part_576_36
    · exact alpha_part_576_37
    · exact alpha_part_576_38
    · exact alpha_part_576_39
    · exact alpha_part_576_40
    · exact alpha_part_576_41
    · exact alpha_part_576_42
    · exact alpha_part_576_43
    · exact alpha_part_576_44
    · exact alpha_part_576_45
    · exact alpha_part_576_46
    · exact alpha_part_576_47
    · exact alpha_part_576_48
    · exact alpha_part_576_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
