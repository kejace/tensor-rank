module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized546 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176420828938974138906627179 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_546 (col : Nat) : specialized546 col = jrNat 546 col := by
  rfl

def alphaSpecial546 (b : Nat) : Nat :=
  sumNat (fun j => (specialized546 (20*b+j) - if 546 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_546 (b : Nat) : alphaPart 546 b = alphaSpecial546 b := by
  unfold alphaPart alphaSpecial546
  simp only [specialized_correct_546]

theorem alpha_part_546_0 : alphaPart 546 0 = 5956273893044331768351833 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_1 : alphaPart 546 1 = 5245771535975298812556068 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_2 : alphaPart 546 2 = 5051650509361855643486692 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_3 : alphaPart 546 3 = 6066467482158182553400148 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_4 : alphaPart 546 4 = 5713853814492495811460658 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_5 : alphaPart 546 5 = 4759968098125295186101133 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_6 : alphaPart 546 6 = 6395310384339252503488421 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_7 : alphaPart 546 7 = 5251541818062829071377875 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_8 : alphaPart 546 8 = 5056491833472788083393758 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_9 : alphaPart 546 9 = 6396992172767169910547203 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_10 : alphaPart 546 10 = 6296310526230082786453420 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_11 : alphaPart 546 11 = 6004965078229607933741768 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_12 : alphaPart 546 12 = 4418420445053054558867875 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_13 : alphaPart 546 13 = 5001168707342439764422461 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_14 : alphaPart 546 14 = 5026202581120000635278865 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_15 : alphaPart 546 15 = 5725786669264656380263234 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_16 : alphaPart 546 16 = 4246421905488291205159025 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_17 : alphaPart 546 17 = 6872827758287514184572641 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_18 : alphaPart 546 18 = 5832166869345017896037088 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_19 : alphaPart 546 19 = 5351825207373243018100562 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_20 : alphaPart 546 20 = 5700343678351856613982532 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_21 : alphaPart 546 21 = 4945266445389245753668947 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_22 : alphaPart 546 22 = 6026872865046273165213055 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_23 : alphaPart 546 23 = 4954444221148051930273545 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_24 : alphaPart 546 24 = 5239721277364048970751604 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_25 : alphaPart 546 25 = 6331715874965759790211501 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_26 : alphaPart 546 26 = 5416830933124190102849247 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_27 : alphaPart 546 27 = 7083688876323973459640193 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_28 : alphaPart 546 28 = 7215479439680864989755646 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_29 : alphaPart 546 29 = 4580476229887705407521778 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_30 : alphaPart 546 30 = 6305128850237987254666599 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_31 : alphaPart 546 31 = 4532968360039633864834710 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_32 : alphaPart 546 32 = 6997026810665136467807209 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_33 : alphaPart 546 33 = 5033856526402039928469055 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_34 : alphaPart 546 34 = 4876028603792041866123163 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_35 : alphaPart 546 35 = 7001683456016692425765476 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_36 : alphaPart 546 36 = 5765933904311901894314275 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_37 : alphaPart 546 37 = 6085201890278587124995645 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_38 : alphaPart 546 38 = 4631212414589944633670893 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_39 : alphaPart 546 39 = 4852983772731225079651365 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_40 : alphaPart 546 40 = 5419585519917155610295762 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_41 : alphaPart 546 41 = 5409363924715563108623964 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_42 : alphaPart 546 42 = 5746641696608325257797757 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_43 : alphaPart 546 43 = 4322595225561712257520576 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_44 : alphaPart 546 44 = 5306163104534263753216147 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_45 : alphaPart 546 45 = 5362012812901400917701609 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_46 : alphaPart 546 46 = 5917051953051365300189272 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_47 : alphaPart 546 47 = 5482773739975151861877380 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_48 : alphaPart 546 48 = 6040027497033454409259653 := by
  rw [alpha_special_eq_546]
  decide +kernel
theorem alpha_part_546_49 : alphaPart 546 49 = 5002318173276009580752858 := by
  rw [alpha_special_eq_546]
  decide +kernel

def alphaValues546 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5956273893044331768351833 else (if b < 2 then 5245771535975298812556068 else 5051650509361855643486692)) else (if b < 4 then 6066467482158182553400148 else (if b < 5 then 5713853814492495811460658 else 4759968098125295186101133))) else (if b < 9 then (if b < 7 then 6395310384339252503488421 else (if b < 8 then 5251541818062829071377875 else 5056491833472788083393758)) else (if b < 10 then 6396992172767169910547203 else (if b < 11 then 6296310526230082786453420 else 6004965078229607933741768)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4418420445053054558867875 else (if b < 14 then 5001168707342439764422461 else 5026202581120000635278865)) else (if b < 16 then 5725786669264656380263234 else (if b < 17 then 4246421905488291205159025 else 6872827758287514184572641))) else (if b < 21 then (if b < 19 then 5832166869345017896037088 else (if b < 20 then 5351825207373243018100562 else 5700343678351856613982532)) else (if b < 23 then (if b < 22 then 4945266445389245753668947 else 6026872865046273165213055) else (if b < 24 then 4954444221148051930273545 else 5239721277364048970751604))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6331715874965759790211501 else (if b < 27 then 5416830933124190102849247 else 7083688876323973459640193)) else (if b < 29 then 7215479439680864989755646 else (if b < 30 then 4580476229887705407521778 else 6305128850237987254666599))) else (if b < 34 then (if b < 32 then 4532968360039633864834710 else (if b < 33 then 6997026810665136467807209 else 5033856526402039928469055)) else (if b < 35 then 4876028603792041866123163 else (if b < 36 then 7001683456016692425765476 else 5765933904311901894314275)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6085201890278587124995645 else (if b < 39 then 4631212414589944633670893 else 4852983772731225079651365)) else (if b < 41 then 5419585519917155610295762 else (if b < 42 then 5409363924715563108623964 else 5746641696608325257797757))) else (if b < 46 then (if b < 44 then 4322595225561712257520576 else (if b < 45 then 5306163104534263753216147 else 5362012812901400917701609)) else (if b < 48 then (if b < 47 then 5917051953051365300189272 else 5482773739975151861877380) else (if b < 49 then 6040027497033454409259653 else 5002318173276009580752858))))))

theorem alpha_row_546 : alphaRow 546 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 546 380000000000000000000000000 alphaValues546
  · intro b
    fin_cases b
    · exact alpha_part_546_0
    · exact alpha_part_546_1
    · exact alpha_part_546_2
    · exact alpha_part_546_3
    · exact alpha_part_546_4
    · exact alpha_part_546_5
    · exact alpha_part_546_6
    · exact alpha_part_546_7
    · exact alpha_part_546_8
    · exact alpha_part_546_9
    · exact alpha_part_546_10
    · exact alpha_part_546_11
    · exact alpha_part_546_12
    · exact alpha_part_546_13
    · exact alpha_part_546_14
    · exact alpha_part_546_15
    · exact alpha_part_546_16
    · exact alpha_part_546_17
    · exact alpha_part_546_18
    · exact alpha_part_546_19
    · exact alpha_part_546_20
    · exact alpha_part_546_21
    · exact alpha_part_546_22
    · exact alpha_part_546_23
    · exact alpha_part_546_24
    · exact alpha_part_546_25
    · exact alpha_part_546_26
    · exact alpha_part_546_27
    · exact alpha_part_546_28
    · exact alpha_part_546_29
    · exact alpha_part_546_30
    · exact alpha_part_546_31
    · exact alpha_part_546_32
    · exact alpha_part_546_33
    · exact alpha_part_546_34
    · exact alpha_part_546_35
    · exact alpha_part_546_36
    · exact alpha_part_546_37
    · exact alpha_part_546_38
    · exact alpha_part_546_39
    · exact alpha_part_546_40
    · exact alpha_part_546_41
    · exact alpha_part_546_42
    · exact alpha_part_546_43
    · exact alpha_part_546_44
    · exact alpha_part_546_45
    · exact alpha_part_546_46
    · exact alpha_part_546_47
    · exact alpha_part_546_48
    · exact alpha_part_546_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
