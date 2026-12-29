module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized548 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176542292310324095620212084 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_548 (col : Nat) : specialized548 col = jrNat 548 col := by
  rfl

def alphaSpecial548 (b : Nat) : Nat :=
  sumNat (fun j => (specialized548 (20*b+j) - if 548 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_548 (b : Nat) : alphaPart 548 b = alphaSpecial548 b := by
  unfold alphaPart alphaSpecial548
  simp only [specialized_correct_548]

theorem alpha_part_548_0 : alphaPart 548 0 = 6157923210043233517324517 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_1 : alphaPart 548 1 = 6824537286806119443814581 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_2 : alphaPart 548 2 = 5778689151555084058291801 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_3 : alphaPart 548 3 = 6825965838909079061965982 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_4 : alphaPart 548 4 = 9187326655645193905997585 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_5 : alphaPart 548 5 = 5587309127065859694512403 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_6 : alphaPart 548 6 = 4305530976862072829883647 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_7 : alphaPart 548 7 = 5038241235985648935068719 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_8 : alphaPart 548 8 = 5635097372870060363646879 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_9 : alphaPart 548 9 = 6110314900868393197118092 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_10 : alphaPart 548 10 = 5998934145910241856021192 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_11 : alphaPart 548 11 = 7013770831397169550642591 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_12 : alphaPart 548 12 = 6590585835387021739314854 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_13 : alphaPart 548 13 = 5487230597278283240765823 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_14 : alphaPart 548 14 = 6065147715998083096879877 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_15 : alphaPart 548 15 = 6393890243182830812140090 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_16 : alphaPart 548 16 = 6833173760529964186912261 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_17 : alphaPart 548 17 = 5832571903432301280539442 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_18 : alphaPart 548 18 = 7196288378361471901710818 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_19 : alphaPart 548 19 = 6893812725398003049057156 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_20 : alphaPart 548 20 = 7516891767843820601891329 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_21 : alphaPart 548 21 = 6480337462624822631809034 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_22 : alphaPart 548 22 = 6284502102287448228636743 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_23 : alphaPart 548 23 = 7174901621360644678095659 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_24 : alphaPart 548 24 = 4062229931668904746842145 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_25 : alphaPart 548 25 = 4656276096178390315595583 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_26 : alphaPart 548 26 = 8054662830488779443049657 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_27 : alphaPart 548 27 = 5715682369438403418779247 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_28 : alphaPart 548 28 = 5110920638214245787342907 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_29 : alphaPart 548 29 = 5274745813649255254442291 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_30 : alphaPart 548 30 = 5141392516802688705236233 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_31 : alphaPart 548 31 = 7834729211862932197595604 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_32 : alphaPart 548 32 = 7293431399301553240334583 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_33 : alphaPart 548 33 = 8053542206836918885419782 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_34 : alphaPart 548 34 = 5387047966554883648134000 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_35 : alphaPart 548 35 = 5815807138286029085164587 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_36 : alphaPart 548 36 = 6965425370334929511013677 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_37 : alphaPart 548 37 = 5312779556661721135688547 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_38 : alphaPart 548 38 = 7819299597698183047893831 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_39 : alphaPart 548 39 = 7754319793969905457038392 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_40 : alphaPart 548 40 = 4561753321837694722430173 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_41 : alphaPart 548 41 = 6564658155989640589805667 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_42 : alphaPart 548 42 = 5056358903568881843910340 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_43 : alphaPart 548 43 = 4675404379133380947363597 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_44 : alphaPart 548 44 = 9070334421921883504754041 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_45 : alphaPart 548 45 = 5646915013202166510069397 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_46 : alphaPart 548 46 = 8591726366148215167594343 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_47 : alphaPart 548 47 = 6881195269248160715524170 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_48 : alphaPart 548 48 = 6156889438764858051532206 := by
  rw [alpha_special_eq_548]
  decide +kernel
theorem alpha_part_548_49 : alphaPart 548 49 = 6511513351976577922734254 := by
  rw [alpha_special_eq_548]
  decide +kernel

def alphaValues548 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6157923210043233517324517 else (if b < 2 then 6824537286806119443814581 else 5778689151555084058291801)) else (if b < 4 then 6825965838909079061965982 else (if b < 5 then 9187326655645193905997585 else 5587309127065859694512403))) else (if b < 9 then (if b < 7 then 4305530976862072829883647 else (if b < 8 then 5038241235985648935068719 else 5635097372870060363646879)) else (if b < 10 then 6110314900868393197118092 else (if b < 11 then 5998934145910241856021192 else 7013770831397169550642591)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6590585835387021739314854 else (if b < 14 then 5487230597278283240765823 else 6065147715998083096879877)) else (if b < 16 then 6393890243182830812140090 else (if b < 17 then 6833173760529964186912261 else 5832571903432301280539442))) else (if b < 21 then (if b < 19 then 7196288378361471901710818 else (if b < 20 then 6893812725398003049057156 else 7516891767843820601891329)) else (if b < 23 then (if b < 22 then 6480337462624822631809034 else 6284502102287448228636743) else (if b < 24 then 7174901621360644678095659 else 4062229931668904746842145))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4656276096178390315595583 else (if b < 27 then 8054662830488779443049657 else 5715682369438403418779247)) else (if b < 29 then 5110920638214245787342907 else (if b < 30 then 5274745813649255254442291 else 5141392516802688705236233))) else (if b < 34 then (if b < 32 then 7834729211862932197595604 else (if b < 33 then 7293431399301553240334583 else 8053542206836918885419782)) else (if b < 35 then 5387047966554883648134000 else (if b < 36 then 5815807138286029085164587 else 6965425370334929511013677)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5312779556661721135688547 else (if b < 39 then 7819299597698183047893831 else 7754319793969905457038392)) else (if b < 41 then 4561753321837694722430173 else (if b < 42 then 6564658155989640589805667 else 5056358903568881843910340))) else (if b < 46 then (if b < 44 then 4675404379133380947363597 else (if b < 45 then 9070334421921883504754041 else 5646915013202166510069397)) else (if b < 48 then (if b < 47 then 8591726366148215167594343 else 6881195269248160715524170) else (if b < 49 then 6156889438764858051532206 else 6511513351976577922734254))))))

theorem alpha_row_548 : alphaRow 548 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 548 380000000000000000000000000 alphaValues548
  · intro b
    fin_cases b
    · exact alpha_part_548_0
    · exact alpha_part_548_1
    · exact alpha_part_548_2
    · exact alpha_part_548_3
    · exact alpha_part_548_4
    · exact alpha_part_548_5
    · exact alpha_part_548_6
    · exact alpha_part_548_7
    · exact alpha_part_548_8
    · exact alpha_part_548_9
    · exact alpha_part_548_10
    · exact alpha_part_548_11
    · exact alpha_part_548_12
    · exact alpha_part_548_13
    · exact alpha_part_548_14
    · exact alpha_part_548_15
    · exact alpha_part_548_16
    · exact alpha_part_548_17
    · exact alpha_part_548_18
    · exact alpha_part_548_19
    · exact alpha_part_548_20
    · exact alpha_part_548_21
    · exact alpha_part_548_22
    · exact alpha_part_548_23
    · exact alpha_part_548_24
    · exact alpha_part_548_25
    · exact alpha_part_548_26
    · exact alpha_part_548_27
    · exact alpha_part_548_28
    · exact alpha_part_548_29
    · exact alpha_part_548_30
    · exact alpha_part_548_31
    · exact alpha_part_548_32
    · exact alpha_part_548_33
    · exact alpha_part_548_34
    · exact alpha_part_548_35
    · exact alpha_part_548_36
    · exact alpha_part_548_37
    · exact alpha_part_548_38
    · exact alpha_part_548_39
    · exact alpha_part_548_40
    · exact alpha_part_548_41
    · exact alpha_part_548_42
    · exact alpha_part_548_43
    · exact alpha_part_548_44
    · exact alpha_part_548_45
    · exact alpha_part_548_46
    · exact alpha_part_548_47
    · exact alpha_part_548_48
    · exact alpha_part_548_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
