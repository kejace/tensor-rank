module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized545 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247684243776942643840166 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r985 col / rDen col % 65536))) + (1215185342883350372313096 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r995 col / rDen col % 65536))) + (1400334122888473034235018 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1005 col / rDen col % 65536))) + (1281439285205334929911108 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1015 col / rDen col % 65536))) + (1084057175235414747319813 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1025 col / rDen col % 65536))) + (1396993337634665959996532 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1035 col / rDen col % 65536))) + (1280582512229579547850860 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1045 col / rDen col % 65536))) + (1186984090144032007304040 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1055 col / rDen col % 65536))) + (1214805807163169029597096 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1065 col / rDen col % 65536))) + (1252138939113611484054328 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1075 col / rDen col % 65536))) + (1197549564304419393403387 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1085 col / rDen col % 65536))) + (1173566599100273460270976 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1095 col / rDen col % 65536))) + (1307326672916874848016371 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1105 col / rDen col % 65536))) + (1144141571555757130076032 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1115 col / rDen col % 65536))) + (1193892344341187031222376 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1125 col / rDen col % 65536))) + (1200041882289917460998506 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1135 col / rDen col % 65536))) + (1128649187248120454489816 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1145 col / rDen col % 65536))) + (1368472428107127834654844 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1155 col / rDen col % 65536))) + (1298581771213796990746492 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1165 col / rDen col % 65536))) + (1142888799718695187833676 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1175 col / rDen col % 65536))) + (1023440034076316636855956 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1185 col / rDen col % 65536))) + (1277666576865128529870760 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1195 col / rDen col % 65536))) + (1176528032224348196037738 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1205 col / rDen col % 65536))) + (1202427644538048772256920 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1215 col / rDen col % 65536))) + (1176273288462307582773296 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1225 col / rDen col % 65536))) + (1245363042844017101539782 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1235 col / rDen col % 65536))) + (1236155399416467369471958 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1245 col / rDen col % 65536))) + (1245670735551167868796626 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1255 col / rDen col % 65536))) + (1195832427691730328953221 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1265 col / rDen col % 65536))) + (1395837416975545161760308 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1275 col / rDen col % 65536))) + (1163094658755562775549296 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1285 col / rDen col % 65536))) + (1381574255056344297306562 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1295 col / rDen col % 65536))) + (1259509382606529838935680 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1305 col / rDen col % 65536))) + (1234339708131024667970828 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1315 col / rDen col % 65536))) + (1243900613844265923721226 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1325 col / rDen col % 65536))) + (1188070151232492047703948 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1335 col / rDen col % 65536))) + (1228951042681719837865432 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1345 col / rDen col % 65536))) + (1094445727274587894407092 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1355 col / rDen col % 65536))) + (1188680074834903095095140 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1365 col / rDen col % 65536))) + (1209360499515780085425360 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1375 col / rDen col % 65536))) + (1240304940942355066658656 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1385 col / rDen col % 65536))) + (1272855391756425821984428 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1395 col / rDen col % 65536))) + (1322107511773306861696514 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1405 col / rDen col % 65536))) + (1089184714662969768594877 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1415 col / rDen col % 65536))) + (1068215474968700605565092 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1425 col / rDen col % 65536))) + (1213592691607371713017888 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1435 col / rDen col % 65536))) + (1213932252095455304560098 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1445 col / rDen col % 65536))) + (1264110558009248675799310 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1455 col / rDen col % 65536))) + (1210634642490732560395746 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176477387391148455472754582 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_545 (col : Nat) : specialized545 col = jrNat 545 col := by
  rfl

def alphaSpecial545 (b : Nat) : Nat :=
  sumNat (fun j => (specialized545 (20*b+j) - if 545 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_545 (b : Nat) : alphaPart 545 b = alphaSpecial545 b := by
  unfold alphaPart alphaSpecial545
  simp only [specialized_correct_545]

theorem alpha_part_545_0 : alphaPart 545 0 = 5444681935289164801422582 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_1 : alphaPart 545 1 = 3773285959209287299265142 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_2 : alphaPart 545 2 = 6591458759767861061774398 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_3 : alphaPart 545 3 = 7017516992446937238598994 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_4 : alphaPart 545 4 = 6696988339878752210764723 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_5 : alphaPart 545 5 = 4239251102961580439473000 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_6 : alphaPart 545 6 = 5275009442527007281662671 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_7 : alphaPart 545 7 = 6877943426121176856386415 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_8 : alphaPart 545 8 = 3389896783813360554158837 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_9 : alphaPart 545 9 = 5326054524287260026761637 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_10 : alphaPart 545 10 = 5270230147911512073877067 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_11 : alphaPart 545 11 = 6245767054548166057659489 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_12 : alphaPart 545 12 = 3762137969085367438370428 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_13 : alphaPart 545 13 = 4779290086213413575772862 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_14 : alphaPart 545 14 = 6139676117545271716387731 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_15 : alphaPart 545 15 = 5448361699637858741944447 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_16 : alphaPart 545 16 = 5625854520861547581638029 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_17 : alphaPart 545 17 = 4268880182511317259604374 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_18 : alphaPart 545 18 = 4910604217094143778771869 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_19 : alphaPart 545 19 = 6240685561635120898208561 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_20 : alphaPart 545 20 = 6114456002372174111065564 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_21 : alphaPart 545 21 = 4499531005673080048891379 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_22 : alphaPart 545 22 = 6327918036833025445004658 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_23 : alphaPart 545 23 = 3465012711158334619243105 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_24 : alphaPart 545 24 = 3693843508584195921531036 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_25 : alphaPart 545 25 = 4503264796384038434692901 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_26 : alphaPart 545 26 = 4786169950640476499447260 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_27 : alphaPart 545 27 = 5714847913533474505676275 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_28 : alphaPart 545 28 = 5537513757796599090944861 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_29 : alphaPart 545 29 = 6499489182618865903042016 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_30 : alphaPart 545 30 = 6014349754480843024809312 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_31 : alphaPart 545 31 = 4329833292348084163624447 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_32 : alphaPart 545 32 = 6306638481906220665895847 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_33 : alphaPart 545 33 = 5817432547829501152229079 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_34 : alphaPart 545 34 = 6662143131156792055348483 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_35 : alphaPart 545 35 = 4169382100095499905858923 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_36 : alphaPart 545 36 = 5006696944314951485713899 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_37 : alphaPart 545 37 = 4500772550170082932129417 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_38 : alphaPart 545 38 = 5358752347547626471519622 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_39 : alphaPart 545 39 = 7088654936420651016705310 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_40 : alphaPart 545 40 = 3833890800869846254577623 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_41 : alphaPart 545 41 = 6659130841572137082552264 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_42 : alphaPart 545 42 = 6468354149030423462689008 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_43 : alphaPart 545 43 = 4725814152518773123447426 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_44 : alphaPart 545 44 = 5223428248832228604355760 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_45 : alphaPart 545 45 = 5363365218046475992893948 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_46 : alphaPart 545 46 = 6512481443095721832773823 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_47 : alphaPart 545 47 = 5637276773827654707353985 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_48 : alphaPart 545 48 = 7590010693354602343339314 := by
  rw [alpha_special_eq_545]
  decide +kernel
theorem alpha_part_545_49 : alphaPart 545 49 = 4473014551065955182508123 := by
  rw [alpha_special_eq_545]
  decide +kernel

def alphaValues545 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5444681935289164801422582 else (if b < 2 then 3773285959209287299265142 else 6591458759767861061774398)) else (if b < 4 then 7017516992446937238598994 else (if b < 5 then 6696988339878752210764723 else 4239251102961580439473000))) else (if b < 9 then (if b < 7 then 5275009442527007281662671 else (if b < 8 then 6877943426121176856386415 else 3389896783813360554158837)) else (if b < 10 then 5326054524287260026761637 else (if b < 11 then 5270230147911512073877067 else 6245767054548166057659489)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3762137969085367438370428 else (if b < 14 then 4779290086213413575772862 else 6139676117545271716387731)) else (if b < 16 then 5448361699637858741944447 else (if b < 17 then 5625854520861547581638029 else 4268880182511317259604374))) else (if b < 21 then (if b < 19 then 4910604217094143778771869 else (if b < 20 then 6240685561635120898208561 else 6114456002372174111065564)) else (if b < 23 then (if b < 22 then 4499531005673080048891379 else 6327918036833025445004658) else (if b < 24 then 3465012711158334619243105 else 3693843508584195921531036))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4503264796384038434692901 else (if b < 27 then 4786169950640476499447260 else 5714847913533474505676275)) else (if b < 29 then 5537513757796599090944861 else (if b < 30 then 6499489182618865903042016 else 6014349754480843024809312))) else (if b < 34 then (if b < 32 then 4329833292348084163624447 else (if b < 33 then 6306638481906220665895847 else 5817432547829501152229079)) else (if b < 35 then 6662143131156792055348483 else (if b < 36 then 4169382100095499905858923 else 5006696944314951485713899)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4500772550170082932129417 else (if b < 39 then 5358752347547626471519622 else 7088654936420651016705310)) else (if b < 41 then 3833890800869846254577623 else (if b < 42 then 6659130841572137082552264 else 6468354149030423462689008))) else (if b < 46 then (if b < 44 then 4725814152518773123447426 else (if b < 45 then 5223428248832228604355760 else 5363365218046475992893948)) else (if b < 48 then (if b < 47 then 6512481443095721832773823 else 5637276773827654707353985) else (if b < 49 then 7590010693354602343339314 else 4473014551065955182508123))))))

theorem alpha_row_545 : alphaRow 545 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 545 380000000000000000000000000 alphaValues545
  · intro b
    fin_cases b
    · exact alpha_part_545_0
    · exact alpha_part_545_1
    · exact alpha_part_545_2
    · exact alpha_part_545_3
    · exact alpha_part_545_4
    · exact alpha_part_545_5
    · exact alpha_part_545_6
    · exact alpha_part_545_7
    · exact alpha_part_545_8
    · exact alpha_part_545_9
    · exact alpha_part_545_10
    · exact alpha_part_545_11
    · exact alpha_part_545_12
    · exact alpha_part_545_13
    · exact alpha_part_545_14
    · exact alpha_part_545_15
    · exact alpha_part_545_16
    · exact alpha_part_545_17
    · exact alpha_part_545_18
    · exact alpha_part_545_19
    · exact alpha_part_545_20
    · exact alpha_part_545_21
    · exact alpha_part_545_22
    · exact alpha_part_545_23
    · exact alpha_part_545_24
    · exact alpha_part_545_25
    · exact alpha_part_545_26
    · exact alpha_part_545_27
    · exact alpha_part_545_28
    · exact alpha_part_545_29
    · exact alpha_part_545_30
    · exact alpha_part_545_31
    · exact alpha_part_545_32
    · exact alpha_part_545_33
    · exact alpha_part_545_34
    · exact alpha_part_545_35
    · exact alpha_part_545_36
    · exact alpha_part_545_37
    · exact alpha_part_545_38
    · exact alpha_part_545_39
    · exact alpha_part_545_40
    · exact alpha_part_545_41
    · exact alpha_part_545_42
    · exact alpha_part_545_43
    · exact alpha_part_545_44
    · exact alpha_part_545_45
    · exact alpha_part_545_46
    · exact alpha_part_545_47
    · exact alpha_part_545_48
    · exact alpha_part_545_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
