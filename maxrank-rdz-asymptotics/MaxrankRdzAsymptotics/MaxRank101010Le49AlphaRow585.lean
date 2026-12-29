module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized585 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178860801233941492282244865 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_585 (col : Nat) : specialized585 col = jrNat 585 col := by
  rfl

def alphaSpecial585 (b : Nat) : Nat :=
  sumNat (fun j => (specialized585 (20*b+j) - if 585 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_585 (b : Nat) : alphaPart 585 b = alphaSpecial585 b := by
  unfold alphaPart alphaSpecial585
  simp only [specialized_correct_585]

theorem alpha_part_585_0 : alphaPart 585 0 = 5447418033659806074501997 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_1 : alphaPart 585 1 = 5908102474418036343839919 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_2 : alphaPart 585 2 = 4612079214462772310145187 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_3 : alphaPart 585 3 = 6490632583757353351738907 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_4 : alphaPart 585 4 = 5504141577663659579364587 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_5 : alphaPart 585 5 = 6864104371022803431009489 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_6 : alphaPart 585 6 = 5173115524541886749968396 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_7 : alphaPart 585 7 = 5857140850603622441343801 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_8 : alphaPart 585 8 = 4698637686777524522937552 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_9 : alphaPart 585 9 = 6216757909294795348805786 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_10 : alphaPart 585 10 = 4357409404512855615604893 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_11 : alphaPart 585 11 = 6158142388742174947481697 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_12 : alphaPart 585 12 = 5050915990367084244999166 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_13 : alphaPart 585 13 = 5979493856863694416433228 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_14 : alphaPart 585 14 = 6194460770894599130521712 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_15 : alphaPart 585 15 = 5392764483372420596166541 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_16 : alphaPart 585 16 = 5615743108628156759834420 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_17 : alphaPart 585 17 = 5632858978427068414069058 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_18 : alphaPart 585 18 = 5461310410883238503855229 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_19 : alphaPart 585 19 = 4242613747223938333725315 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_20 : alphaPart 585 20 = 5160755962126922481477875 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_21 : alphaPart 585 21 = 5427226264847530484781044 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_22 : alphaPart 585 22 = 4928560427110368797918535 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_23 : alphaPart 585 23 = 5065675739070984747892858 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_24 : alphaPart 585 24 = 4228501245337300811030079 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_25 : alphaPart 585 25 = 4979145009983911648783600 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_26 : alphaPart 585 26 = 3876446069055442529648277 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_27 : alphaPart 585 27 = 7166389598548803126979626 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_28 : alphaPart 585 28 = 3383365124312291414658222 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_29 : alphaPart 585 29 = 4678873121678934542395734 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_30 : alphaPart 585 30 = 4284681786303426487176041 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_31 : alphaPart 585 31 = 5123085045001595644229010 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_32 : alphaPart 585 32 = 4034208050080597599310462 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_33 : alphaPart 585 33 = 6428089291358921893390521 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_34 : alphaPart 585 34 = 5438333477092160518528482 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_35 : alphaPart 585 35 = 5057146828115665750691473 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_36 : alphaPart 585 36 = 5417933175381184926611537 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_37 : alphaPart 585 37 = 5270867451985802604550580 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_38 : alphaPart 585 38 = 4747086170853119682686423 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_39 : alphaPart 585 39 = 6710605392479550852865035 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_40 : alphaPart 585 40 = 4459014756603032116700138 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_41 : alphaPart 585 41 = 4382388636874821518783183 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_42 : alphaPart 585 42 = 6237438780968209052681416 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_43 : alphaPart 585 43 = 5311695346530719337246900 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_44 : alphaPart 585 44 = 5909482400007282969632310 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_45 : alphaPart 585 45 = 5471657652235386331733655 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_46 : alphaPart 585 46 = 3992378407917803293574067 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_47 : alphaPart 585 47 = 6431665604822957488384064 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_48 : alphaPart 585 48 = 5939118915812809083567053 := by
  rw [alpha_special_eq_585]
  decide +kernel
theorem alpha_part_585_49 : alphaPart 585 49 = 5676460360121189740256645 := by
  rw [alpha_special_eq_585]
  decide +kernel

def alphaValues585 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5447418033659806074501997 else (if b < 2 then 5908102474418036343839919 else 4612079214462772310145187)) else (if b < 4 then 6490632583757353351738907 else (if b < 5 then 5504141577663659579364587 else 6864104371022803431009489))) else (if b < 9 then (if b < 7 then 5173115524541886749968396 else (if b < 8 then 5857140850603622441343801 else 4698637686777524522937552)) else (if b < 10 then 6216757909294795348805786 else (if b < 11 then 4357409404512855615604893 else 6158142388742174947481697)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5050915990367084244999166 else (if b < 14 then 5979493856863694416433228 else 6194460770894599130521712)) else (if b < 16 then 5392764483372420596166541 else (if b < 17 then 5615743108628156759834420 else 5632858978427068414069058))) else (if b < 21 then (if b < 19 then 5461310410883238503855229 else (if b < 20 then 4242613747223938333725315 else 5160755962126922481477875)) else (if b < 23 then (if b < 22 then 5427226264847530484781044 else 4928560427110368797918535) else (if b < 24 then 5065675739070984747892858 else 4228501245337300811030079))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4979145009983911648783600 else (if b < 27 then 3876446069055442529648277 else 7166389598548803126979626)) else (if b < 29 then 3383365124312291414658222 else (if b < 30 then 4678873121678934542395734 else 4284681786303426487176041))) else (if b < 34 then (if b < 32 then 5123085045001595644229010 else (if b < 33 then 4034208050080597599310462 else 6428089291358921893390521)) else (if b < 35 then 5438333477092160518528482 else (if b < 36 then 5057146828115665750691473 else 5417933175381184926611537)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5270867451985802604550580 else (if b < 39 then 4747086170853119682686423 else 6710605392479550852865035)) else (if b < 41 then 4459014756603032116700138 else (if b < 42 then 4382388636874821518783183 else 6237438780968209052681416))) else (if b < 46 then (if b < 44 then 5311695346530719337246900 else (if b < 45 then 5909482400007282969632310 else 5471657652235386331733655)) else (if b < 48 then (if b < 47 then 3992378407917803293574067 else 6431665604822957488384064) else (if b < 49 then 5939118915812809083567053 else 5676460360121189740256645))))))

theorem alpha_row_585 : alphaRow 585 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 585 380000000000000000000000000 alphaValues585
  · intro b
    fin_cases b
    · exact alpha_part_585_0
    · exact alpha_part_585_1
    · exact alpha_part_585_2
    · exact alpha_part_585_3
    · exact alpha_part_585_4
    · exact alpha_part_585_5
    · exact alpha_part_585_6
    · exact alpha_part_585_7
    · exact alpha_part_585_8
    · exact alpha_part_585_9
    · exact alpha_part_585_10
    · exact alpha_part_585_11
    · exact alpha_part_585_12
    · exact alpha_part_585_13
    · exact alpha_part_585_14
    · exact alpha_part_585_15
    · exact alpha_part_585_16
    · exact alpha_part_585_17
    · exact alpha_part_585_18
    · exact alpha_part_585_19
    · exact alpha_part_585_20
    · exact alpha_part_585_21
    · exact alpha_part_585_22
    · exact alpha_part_585_23
    · exact alpha_part_585_24
    · exact alpha_part_585_25
    · exact alpha_part_585_26
    · exact alpha_part_585_27
    · exact alpha_part_585_28
    · exact alpha_part_585_29
    · exact alpha_part_585_30
    · exact alpha_part_585_31
    · exact alpha_part_585_32
    · exact alpha_part_585_33
    · exact alpha_part_585_34
    · exact alpha_part_585_35
    · exact alpha_part_585_36
    · exact alpha_part_585_37
    · exact alpha_part_585_38
    · exact alpha_part_585_39
    · exact alpha_part_585_40
    · exact alpha_part_585_41
    · exact alpha_part_585_42
    · exact alpha_part_585_43
    · exact alpha_part_585_44
    · exact alpha_part_585_45
    · exact alpha_part_585_46
    · exact alpha_part_585_47
    · exact alpha_part_585_48
    · exact alpha_part_585_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
