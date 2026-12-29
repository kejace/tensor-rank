module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized783 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r7 col / rDen col % 65536) + 1239899181565738647299092 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r17 col / rDen col % 65536) + 1214352717945203452677370 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r27 col / rDen col % 65536) + 1416205622642598410591632 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r37 col / rDen col % 65536) + 1246310179031966950110092 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r47 col / rDen col % 65536) + 1192545577544885737846751 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r57 col / rDen col % 65536) + 1067592177028015939613611 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r67 col / rDen col % 65536) + 1094226466733624140007137 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r77 col / rDen col % 65536) + 1156837929829364239159686 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r87 col / rDen col % 65536) + 1222915608354069260824224 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r97 col / rDen col % 65536) + 1210767615301680078536740 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r107 col / rDen col % 65536) + 1216757054860460569765921 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r117 col / rDen col % 65536) + 1194248238987871960812954 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r127 col / rDen col % 65536) + 1207031280167614959628556 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r137 col / rDen col % 65536) + 1451627031711811714201362 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r147 col / rDen col % 65536) + 1344323648775142778436211 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r157 col / rDen col % 65536) + 1243627009582733250305060 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r167 col / rDen col % 65536) + 1200520305921638662315480 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r177 col / rDen col % 65536) + 1221508380515382146418344 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r187 col / rDen col % 65536) + 1226140226935392307563733 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r197 col / rDen col % 65536) + 1182668601671365725209164 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r207 col / rDen col % 65536) + 1199125606216603023035633 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r217 col / rDen col % 65536) + 1239568880212384936063752 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r227 col / rDen col % 65536) + 1169959581439649649136016 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r237 col / rDen col % 65536) + 1074207996103471705275454 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r247 col / rDen col % 65536) + 1265503909633104578361789 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r257 col / rDen col % 65536) + 1112570122091681627338840 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r267 col / rDen col % 65536) + 1196947204413965356807631 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r277 col / rDen col % 65536) + 1180745469403604832226969 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r287 col / rDen col % 65536) + 1197728591815726155064642 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r297 col / rDen col % 65536) + 1140125432792782870285312 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r307 col / rDen col % 65536) + 1176606224130394635120896 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r317 col / rDen col % 65536) + 1018897721626660666959004 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r327 col / rDen col % 65536) + 1245526135238195670185395 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r337 col / rDen col % 65536) + 1236384610199012053366357 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r347 col / rDen col % 65536) + 1226017260987430623734080 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r357 col / rDen col % 65536) + 1168003747450277883459496 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r367 col / rDen col % 65536) + 1219031129517556799019546 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r377 col / rDen col % 65536) + 1231171709143703363611132 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r387 col / rDen col % 65536) + 1237403030682321223421504 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r397 col / rDen col % 65536) + 1194983309562961772777046 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r407 col / rDen col % 65536) + 1418837446152052989459904 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r417 col / rDen col % 65536) + 1071984773966326755027964 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r427 col / rDen col % 65536) + 1200937575711826335699508 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r437 col / rDen col % 65536) + 1088668767250467169925355 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r447 col / rDen col % 65536) + 1182499210162704957609094 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r457 col / rDen col % 65536) + 1211181535476704010274364 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r467 col / rDen col % 65536) + 1224542955388320755666094 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r477 col / rDen col % 65536) + 1317922338588086470822506 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r487 col / rDen col % 65536) + 1028956342693540748202148 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176998283566963543379159704 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_783 (col : Nat) : specialized783 col = jrNat 783 col := by
  rfl

def alphaSpecial783 (b : Nat) : Nat :=
  sumNat (fun j => (specialized783 (20*b+j) - if 783 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_783 (b : Nat) : alphaPart 783 b = alphaSpecial783 b := by
  unfold alphaPart alphaSpecial783
  simp only [specialized_correct_783]

theorem alpha_part_783_0 : alphaPart 783 0 = 4013842078727786113474369 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_1 : alphaPart 783 1 = 4697241059348650142924850 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_2 : alphaPart 783 2 = 5442945591564975758972026 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_3 : alphaPart 783 3 = 5667288646116010995144919 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_4 : alphaPart 783 4 = 4645355360500077764085856 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_5 : alphaPart 783 5 = 4625320843694663163417939 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_6 : alphaPart 783 6 = 5602567116323864727761889 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_7 : alphaPart 783 7 = 5510760517343234544058068 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_8 : alphaPart 783 8 = 3539866276339860409795671 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_9 : alphaPart 783 9 = 4783039812357877239917953 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_10 : alphaPart 783 10 = 5595505629098152289023543 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_11 : alphaPart 783 11 = 4288180485598369689897819 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_12 : alphaPart 783 12 = 4671475532317491831766675 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_13 : alphaPart 783 13 = 5151567380690997342160959 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_14 : alphaPart 783 14 = 4006591888523037777783409 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_15 : alphaPart 783 15 = 5344400982038712683252258 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_16 : alphaPart 783 16 = 5659786955372017944617234 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_17 : alphaPart 783 17 = 4928944741584203959328867 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_18 : alphaPart 783 18 = 4577933951988560957697821 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_19 : alphaPart 783 19 = 4097154709053993668361942 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_20 : alphaPart 783 20 = 5848244873508368363359863 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_21 : alphaPart 783 21 = 4714689679743671181366260 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_22 : alphaPart 783 22 = 4958893921681324729672665 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_23 : alphaPart 783 23 = 5124891139193972456586469 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_24 : alphaPart 783 24 = 4124727818212614044514384 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_25 : alphaPart 783 25 = 6453341554791452967598722 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_26 : alphaPart 783 26 = 5433179099046572988005119 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_27 : alphaPart 783 27 = 6860995241814496722834135 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_28 : alphaPart 783 28 = 4618969967132000296153411 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_29 : alphaPart 783 29 = 4281972317020974647573252 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_30 : alphaPart 783 30 = 6142733313959472320115111 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_31 : alphaPart 783 31 = 5110127506850643088584477 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_32 : alphaPart 783 32 = 4757488909415394013805877 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_33 : alphaPart 783 33 = 4438648537309188622596302 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_34 : alphaPart 783 34 = 3301739967193198617590026 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_35 : alphaPart 783 35 = 4868927553955785939440761 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_36 : alphaPart 783 36 = 4928098650079555908440016 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_37 : alphaPart 783 37 = 4616309958746207843327480 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_38 : alphaPart 783 38 = 3186722877884326755272432 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_39 : alphaPart 783 39 = 5788956495303306482891966 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_40 : alphaPart 783 40 = 6017412425778830918117924 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_41 : alphaPart 783 41 = 4666477465344038721079970 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_42 : alphaPart 783 42 = 4437140816787903939406781 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_43 : alphaPart 783 43 = 4568531073708431173951159 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_44 : alphaPart 783 44 = 5612232913989992823445858 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_45 : alphaPart 783 45 = 6652605275230472915535804 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_46 : alphaPart 783 46 = 5209480025720540320582969 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_47 : alphaPart 783 47 = 5058488107465475313769658 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_48 : alphaPart 783 48 = 4063540507658638874479315 := by
  rw [alpha_special_eq_783]
  decide +kernel
theorem alpha_part_783_49 : alphaPart 783 49 = 4103682202362736045641946 := by
  rw [alpha_special_eq_783]
  decide +kernel

def alphaValues783 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4013842078727786113474369 else (if b < 2 then 4697241059348650142924850 else 5442945591564975758972026)) else (if b < 4 then 5667288646116010995144919 else (if b < 5 then 4645355360500077764085856 else 4625320843694663163417939))) else (if b < 9 then (if b < 7 then 5602567116323864727761889 else (if b < 8 then 5510760517343234544058068 else 3539866276339860409795671)) else (if b < 10 then 4783039812357877239917953 else (if b < 11 then 5595505629098152289023543 else 4288180485598369689897819)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4671475532317491831766675 else (if b < 14 then 5151567380690997342160959 else 4006591888523037777783409)) else (if b < 16 then 5344400982038712683252258 else (if b < 17 then 5659786955372017944617234 else 4928944741584203959328867))) else (if b < 21 then (if b < 19 then 4577933951988560957697821 else (if b < 20 then 4097154709053993668361942 else 5848244873508368363359863)) else (if b < 23 then (if b < 22 then 4714689679743671181366260 else 4958893921681324729672665) else (if b < 24 then 5124891139193972456586469 else 4124727818212614044514384))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6453341554791452967598722 else (if b < 27 then 5433179099046572988005119 else 6860995241814496722834135)) else (if b < 29 then 4618969967132000296153411 else (if b < 30 then 4281972317020974647573252 else 6142733313959472320115111))) else (if b < 34 then (if b < 32 then 5110127506850643088584477 else (if b < 33 then 4757488909415394013805877 else 4438648537309188622596302)) else (if b < 35 then 3301739967193198617590026 else (if b < 36 then 4868927553955785939440761 else 4928098650079555908440016)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4616309958746207843327480 else (if b < 39 then 3186722877884326755272432 else 5788956495303306482891966)) else (if b < 41 then 6017412425778830918117924 else (if b < 42 then 4666477465344038721079970 else 4437140816787903939406781))) else (if b < 46 then (if b < 44 then 4568531073708431173951159 else (if b < 45 then 5612232913989992823445858 else 6652605275230472915535804)) else (if b < 48 then (if b < 47 then 5209480025720540320582969 else 5058488107465475313769658) else (if b < 49 then 4063540507658638874479315 else 4103682202362736045641946))))))

theorem alpha_row_783 : alphaRow 783 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 783 380000000000000000000000000 alphaValues783
  · intro b
    fin_cases b
    · exact alpha_part_783_0
    · exact alpha_part_783_1
    · exact alpha_part_783_2
    · exact alpha_part_783_3
    · exact alpha_part_783_4
    · exact alpha_part_783_5
    · exact alpha_part_783_6
    · exact alpha_part_783_7
    · exact alpha_part_783_8
    · exact alpha_part_783_9
    · exact alpha_part_783_10
    · exact alpha_part_783_11
    · exact alpha_part_783_12
    · exact alpha_part_783_13
    · exact alpha_part_783_14
    · exact alpha_part_783_15
    · exact alpha_part_783_16
    · exact alpha_part_783_17
    · exact alpha_part_783_18
    · exact alpha_part_783_19
    · exact alpha_part_783_20
    · exact alpha_part_783_21
    · exact alpha_part_783_22
    · exact alpha_part_783_23
    · exact alpha_part_783_24
    · exact alpha_part_783_25
    · exact alpha_part_783_26
    · exact alpha_part_783_27
    · exact alpha_part_783_28
    · exact alpha_part_783_29
    · exact alpha_part_783_30
    · exact alpha_part_783_31
    · exact alpha_part_783_32
    · exact alpha_part_783_33
    · exact alpha_part_783_34
    · exact alpha_part_783_35
    · exact alpha_part_783_36
    · exact alpha_part_783_37
    · exact alpha_part_783_38
    · exact alpha_part_783_39
    · exact alpha_part_783_40
    · exact alpha_part_783_41
    · exact alpha_part_783_42
    · exact alpha_part_783_43
    · exact alpha_part_783_44
    · exact alpha_part_783_45
    · exact alpha_part_783_46
    · exact alpha_part_783_47
    · exact alpha_part_783_48
    · exact alpha_part_783_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
