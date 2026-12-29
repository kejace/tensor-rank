module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized535 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178240456042593058469748727 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_535 (col : Nat) : specialized535 col = jrNat 535 col := by
  rfl

def alphaSpecial535 (b : Nat) : Nat :=
  sumNat (fun j => (specialized535 (20*b+j) - if 535 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_535 (b : Nat) : alphaPart 535 b = alphaSpecial535 b := by
  unfold alphaPart alphaSpecial535
  simp only [specialized_correct_535]

theorem alpha_part_535_0 : alphaPart 535 0 = 4775762667659445477534887 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_1 : alphaPart 535 1 = 4845087575597859284871066 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_2 : alphaPart 535 2 = 4509976640587801705959567 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_3 : alphaPart 535 3 = 4762059672222930930945391 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_4 : alphaPart 535 4 = 4207337080425274640424376 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_5 : alphaPart 535 5 = 4974261251419747118474269 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_6 : alphaPart 535 6 = 3583837383925358973581418 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_7 : alphaPart 535 7 = 5160025753577614702226713 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_8 : alphaPart 535 8 = 5915814968264572348442015 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_9 : alphaPart 535 9 = 4481382210133930898511856 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_10 : alphaPart 535 10 = 3896392663680358391804593 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_11 : alphaPart 535 11 = 3713224107812341511275762 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_12 : alphaPart 535 12 = 5128354008086867987484962 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_13 : alphaPart 535 13 = 5764536232155612274216343 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_14 : alphaPart 535 14 = 4356757911938815699761663 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_15 : alphaPart 535 15 = 4740653586259492611329060 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_16 : alphaPart 535 16 = 3450043962503092674558406 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_17 : alphaPart 535 17 = 3728335452431233610325330 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_18 : alphaPart 535 18 = 5503415921362413379550577 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_19 : alphaPart 535 19 = 6250570857056428020160000 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_20 : alphaPart 535 20 = 6146366964687908941441120 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_21 : alphaPart 535 21 = 6713801501959341482371166 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_22 : alphaPart 535 22 = 5564231088977877967942461 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_23 : alphaPart 535 23 = 6018899856949210153253054 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_24 : alphaPart 535 24 = 4141287132454987574617098 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_25 : alphaPart 535 25 = 4570857155655860886599638 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_26 : alphaPart 535 26 = 4505838152585555610163186 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_27 : alphaPart 535 27 = 5060826659742999973697714 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_28 : alphaPart 535 28 = 5707456654319624843961025 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_29 : alphaPart 535 29 = 5747223162186240568852505 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_30 : alphaPart 535 30 = 4715855793895810712175710 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_31 : alphaPart 535 31 = 4816342541679967196987513 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_32 : alphaPart 535 32 = 6130701515955612752615767 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_33 : alphaPart 535 33 = 4041353417716813163738883 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_34 : alphaPart 535 34 = 3813264830393422274452282 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_35 : alphaPart 535 35 = 6135419218248965538952589 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_36 : alphaPart 535 36 = 5332631630540808399407028 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_37 : alphaPart 535 37 = 4363669379066546936520870 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_38 : alphaPart 535 38 = 5193345099334774595496182 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_39 : alphaPart 535 39 = 7107758422580700334419566 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_40 : alphaPart 535 40 = 4944521171330780400516610 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_41 : alphaPart 535 41 = 4568726053415310920240819 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_42 : alphaPart 535 42 = 6015595469684253662869297 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_43 : alphaPart 535 43 = 6940990110443014686317065 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_44 : alphaPart 535 44 = 3790227062500250513361972 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_45 : alphaPart 535 45 = 7536541660396535234712961 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_46 : alphaPart 535 46 = 4566280380093558674681071 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_47 : alphaPart 535 47 = 4662953694085121863764376 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_48 : alphaPart 535 48 = 5617575895180776971714598 := by
  rw [alpha_special_eq_535]
  decide +kernel
theorem alpha_part_535_49 : alphaPart 535 49 = 5667506784338068366185006 := by
  rw [alpha_special_eq_535]
  decide +kernel

def alphaValues535 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4775762667659445477534887 else (if b < 2 then 4845087575597859284871066 else 4509976640587801705959567)) else (if b < 4 then 4762059672222930930945391 else (if b < 5 then 4207337080425274640424376 else 4974261251419747118474269))) else (if b < 9 then (if b < 7 then 3583837383925358973581418 else (if b < 8 then 5160025753577614702226713 else 5915814968264572348442015)) else (if b < 10 then 4481382210133930898511856 else (if b < 11 then 3896392663680358391804593 else 3713224107812341511275762)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5128354008086867987484962 else (if b < 14 then 5764536232155612274216343 else 4356757911938815699761663)) else (if b < 16 then 4740653586259492611329060 else (if b < 17 then 3450043962503092674558406 else 3728335452431233610325330))) else (if b < 21 then (if b < 19 then 5503415921362413379550577 else (if b < 20 then 6250570857056428020160000 else 6146366964687908941441120)) else (if b < 23 then (if b < 22 then 6713801501959341482371166 else 5564231088977877967942461) else (if b < 24 then 6018899856949210153253054 else 4141287132454987574617098))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4570857155655860886599638 else (if b < 27 then 4505838152585555610163186 else 5060826659742999973697714)) else (if b < 29 then 5707456654319624843961025 else (if b < 30 then 5747223162186240568852505 else 4715855793895810712175710))) else (if b < 34 then (if b < 32 then 4816342541679967196987513 else (if b < 33 then 6130701515955612752615767 else 4041353417716813163738883)) else (if b < 35 then 3813264830393422274452282 else (if b < 36 then 6135419218248965538952589 else 5332631630540808399407028)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4363669379066546936520870 else (if b < 39 then 5193345099334774595496182 else 7107758422580700334419566)) else (if b < 41 then 4944521171330780400516610 else (if b < 42 then 4568726053415310920240819 else 6015595469684253662869297))) else (if b < 46 then (if b < 44 then 6940990110443014686317065 else (if b < 45 then 3790227062500250513361972 else 7536541660396535234712961)) else (if b < 48 then (if b < 47 then 4566280380093558674681071 else 4662953694085121863764376) else (if b < 49 then 5617575895180776971714598 else 5667506784338068366185006))))))

theorem alpha_row_535 : alphaRow 535 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 535 380000000000000000000000000 alphaValues535
  · intro b
    fin_cases b
    · exact alpha_part_535_0
    · exact alpha_part_535_1
    · exact alpha_part_535_2
    · exact alpha_part_535_3
    · exact alpha_part_535_4
    · exact alpha_part_535_5
    · exact alpha_part_535_6
    · exact alpha_part_535_7
    · exact alpha_part_535_8
    · exact alpha_part_535_9
    · exact alpha_part_535_10
    · exact alpha_part_535_11
    · exact alpha_part_535_12
    · exact alpha_part_535_13
    · exact alpha_part_535_14
    · exact alpha_part_535_15
    · exact alpha_part_535_16
    · exact alpha_part_535_17
    · exact alpha_part_535_18
    · exact alpha_part_535_19
    · exact alpha_part_535_20
    · exact alpha_part_535_21
    · exact alpha_part_535_22
    · exact alpha_part_535_23
    · exact alpha_part_535_24
    · exact alpha_part_535_25
    · exact alpha_part_535_26
    · exact alpha_part_535_27
    · exact alpha_part_535_28
    · exact alpha_part_535_29
    · exact alpha_part_535_30
    · exact alpha_part_535_31
    · exact alpha_part_535_32
    · exact alpha_part_535_33
    · exact alpha_part_535_34
    · exact alpha_part_535_35
    · exact alpha_part_535_36
    · exact alpha_part_535_37
    · exact alpha_part_535_38
    · exact alpha_part_535_39
    · exact alpha_part_535_40
    · exact alpha_part_535_41
    · exact alpha_part_535_42
    · exact alpha_part_535_43
    · exact alpha_part_535_44
    · exact alpha_part_535_45
    · exact alpha_part_535_46
    · exact alpha_part_535_47
    · exact alpha_part_535_48
    · exact alpha_part_535_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
