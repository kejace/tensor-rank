module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized787 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r7 col / rDen col % 65536) + 1292439078789121959141064 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r17 col / rDen col % 65536) + 1194751977319509703874028 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r27 col / rDen col % 65536) + 1130191453979620930364996 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r37 col / rDen col % 65536) + 1213541093951849617609424 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r47 col / rDen col % 65536) + 1135550484594492850086380 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r57 col / rDen col % 65536) + 1159191287117446967569516 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r67 col / rDen col % 65536) + 1026280952735723048860651 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r77 col / rDen col % 65536) + 1239997225975091858573646 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r87 col / rDen col % 65536) + 1242189076130440199938736 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r97 col / rDen col % 65536) + 1209126526366715578138834 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r107 col / rDen col % 65536) + 1215267227397329429760385 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r117 col / rDen col % 65536) + 1240450781630751160061678 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r127 col / rDen col % 65536) + 1207213095549207447518584 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r137 col / rDen col % 65536) + 1183527277784534643078258 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r147 col / rDen col % 65536) + 1659328488218396247939281 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r157 col / rDen col % 65536) + 1201365439846407767474370 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r167 col / rDen col % 65536) + 1157053821554918487259232 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r177 col / rDen col % 65536) + 1214280284422212001869244 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r187 col / rDen col % 65536) + 1442205270055540227179902 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r197 col / rDen col % 65536) + 1058817586521273482434192 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r207 col / rDen col % 65536) + 1202786473871180836525172 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r217 col / rDen col % 65536) + 1121276342235415342738928 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r227 col / rDen col % 65536) + 1181816236243188220619616 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r237 col / rDen col % 65536) + 755326342155719871957067 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r247 col / rDen col % 65536) + 1375328270926524551453933 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r257 col / rDen col % 65536) + 1218804559614748205576344 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r267 col / rDen col % 65536) + 1218502342786432054535680 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r277 col / rDen col % 65536) + 1178356118604950046586309 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r287 col / rDen col % 65536) + 1210429577626214106894937 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r297 col / rDen col % 65536) + 1257525697648304931911680 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r307 col / rDen col % 65536) + 1148946894545419356960816 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r317 col / rDen col % 65536) + 1214565420294518278352818 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r327 col / rDen col % 65536) + 1144893621147814580974601 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r337 col / rDen col % 65536) + 1258015384908026198833558 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r347 col / rDen col % 65536) + 1212545144458053204715440 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r357 col / rDen col % 65536) + 1175605025164145254075008 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r367 col / rDen col % 65536) + 1277399076055400650661946 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r377 col / rDen col % 65536) + 1375243676460499223035444 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r387 col / rDen col % 65536) + 1150501538950229304083576 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r397 col / rDen col % 65536) + 1246277980453982860680790 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r407 col / rDen col % 65536) + 1281010050840165480728704 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r417 col / rDen col % 65536) + 1086742823656437052731851 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r427 col / rDen col % 65536) + 1262463727342494001281124 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r437 col / rDen col % 65536) + 1243673949796978641832485 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r447 col / rDen col % 65536) + 1115403065804931984631759 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r457 col / rDen col % 65536) + 1206672988506423979154946 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r467 col / rDen col % 65536) + 1224388731832334307456314 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r477 col / rDen col % 65536) + 1269795008144292057080522 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r487 col / rDen col % 65536) + 1301935978468684282297036 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177288919606808616837525563 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_787 (col : Nat) : specialized787 col = jrNat 787 col := by
  rfl

def alphaSpecial787 (b : Nat) : Nat :=
  sumNat (fun j => (specialized787 (20*b+j) - if 787 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_787 (b : Nat) : alphaPart 787 b = alphaSpecial787 b := by
  unfold alphaPart alphaSpecial787
  simp only [specialized_correct_787]

theorem alpha_part_787_0 : alphaPart 787 0 = 4981307847290018361438981 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_1 : alphaPart 787 1 = 5728509836286651494801423 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_2 : alphaPart 787 2 = 7013031842895068252464622 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_3 : alphaPart 787 3 = 6090253014673978749060416 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_4 : alphaPart 787 4 = 5585188004993656830687543 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_5 : alphaPart 787 5 = 5100010023890814393707360 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_6 : alphaPart 787 6 = 6646887012084017767915114 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_7 : alphaPart 787 7 = 5639632595991051807697297 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_8 : alphaPart 787 8 = 7116652782044258871896955 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_9 : alphaPart 787 9 = 6843188231320309560171044 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_10 : alphaPart 787 10 = 8076247519718084986159524 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_11 : alphaPart 787 11 = 6076692139387717912446421 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_12 : alphaPart 787 12 = 3891930222335335206082623 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_13 : alphaPart 787 13 = 5927739583971577538115447 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_14 : alphaPart 787 14 = 5788963260155852604959363 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_15 : alphaPart 787 15 = 6933557963929074103316643 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_16 : alphaPart 787 16 = 7077860665261560594575665 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_17 : alphaPart 787 17 = 6158318474907530604126887 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_18 : alphaPart 787 18 = 6000262917733895772351849 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_19 : alphaPart 787 19 = 6354321069001597201509150 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_20 : alphaPart 787 20 = 6872953332954397354916818 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_21 : alphaPart 787 21 = 7559836198227650826402115 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_22 : alphaPart 787 22 = 6025246695302489294498835 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_23 : alphaPart 787 23 = 7113741822334741038795798 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_24 : alphaPart 787 24 = 5397506949869337182334086 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_25 : alphaPart 787 25 = 6091143106755561122421894 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_26 : alphaPart 787 26 = 6111115542687057098252101 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_27 : alphaPart 787 27 = 6040616374409737226724799 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_28 : alphaPart 787 28 = 7373559817331892223362770 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_29 : alphaPart 787 29 = 5840571412317126414470710 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_30 : alphaPart 787 30 = 5661612450983005330709872 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_31 : alphaPart 787 31 = 5983964763681186756370163 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_32 : alphaPart 787 32 = 7283239936000342110298478 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_33 : alphaPart 787 33 = 5474836298099017721463107 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_34 : alphaPart 787 34 = 6228566184363662013226666 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_35 : alphaPart 787 35 = 6159064211524505435440153 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_36 : alphaPart 787 36 = 6504797570573971131704233 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_37 : alphaPart 787 37 = 6947259211013042223727687 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_38 : alphaPart 787 38 = 6996196166175137200282875 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_39 : alphaPart 787 39 = 5699018725490482221491447 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_40 : alphaPart 787 40 = 6689112980471036885730905 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_41 : alphaPart 787 41 = 4949350429841701130855658 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_42 : alphaPart 787 42 = 6519565776151774085534902 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_43 : alphaPart 787 43 = 6964393305519847596641670 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_44 : alphaPart 787 44 = 4834686813379384196258473 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_45 : alphaPart 787 45 = 5820500421687732948395719 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_46 : alphaPart 787 46 = 6058499501415253413017477 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_47 : alphaPart 787 47 = 4642620641474111799268654 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_48 : alphaPart 787 48 = 6228415120833203208759259 := by
  rw [alpha_special_eq_787]
  decide +kernel
theorem alpha_part_787_49 : alphaPart 787 49 = 6669043560417184728013592 := by
  rw [alpha_special_eq_787]
  decide +kernel

def alphaValues787 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4981307847290018361438981 else (if b < 2 then 5728509836286651494801423 else 7013031842895068252464622)) else (if b < 4 then 6090253014673978749060416 else (if b < 5 then 5585188004993656830687543 else 5100010023890814393707360))) else (if b < 9 then (if b < 7 then 6646887012084017767915114 else (if b < 8 then 5639632595991051807697297 else 7116652782044258871896955)) else (if b < 10 then 6843188231320309560171044 else (if b < 11 then 8076247519718084986159524 else 6076692139387717912446421)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3891930222335335206082623 else (if b < 14 then 5927739583971577538115447 else 5788963260155852604959363)) else (if b < 16 then 6933557963929074103316643 else (if b < 17 then 7077860665261560594575665 else 6158318474907530604126887))) else (if b < 21 then (if b < 19 then 6000262917733895772351849 else (if b < 20 then 6354321069001597201509150 else 6872953332954397354916818)) else (if b < 23 then (if b < 22 then 7559836198227650826402115 else 6025246695302489294498835) else (if b < 24 then 7113741822334741038795798 else 5397506949869337182334086))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6091143106755561122421894 else (if b < 27 then 6111115542687057098252101 else 6040616374409737226724799)) else (if b < 29 then 7373559817331892223362770 else (if b < 30 then 5840571412317126414470710 else 5661612450983005330709872))) else (if b < 34 then (if b < 32 then 5983964763681186756370163 else (if b < 33 then 7283239936000342110298478 else 5474836298099017721463107)) else (if b < 35 then 6228566184363662013226666 else (if b < 36 then 6159064211524505435440153 else 6504797570573971131704233)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6947259211013042223727687 else (if b < 39 then 6996196166175137200282875 else 5699018725490482221491447)) else (if b < 41 then 6689112980471036885730905 else (if b < 42 then 4949350429841701130855658 else 6519565776151774085534902))) else (if b < 46 then (if b < 44 then 6964393305519847596641670 else (if b < 45 then 4834686813379384196258473 else 5820500421687732948395719)) else (if b < 48 then (if b < 47 then 6058499501415253413017477 else 4642620641474111799268654) else (if b < 49 then 6228415120833203208759259 else 6669043560417184728013592))))))

theorem alpha_row_787 : alphaRow 787 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 787 380000000000000000000000000 alphaValues787
  · intro b
    fin_cases b
    · exact alpha_part_787_0
    · exact alpha_part_787_1
    · exact alpha_part_787_2
    · exact alpha_part_787_3
    · exact alpha_part_787_4
    · exact alpha_part_787_5
    · exact alpha_part_787_6
    · exact alpha_part_787_7
    · exact alpha_part_787_8
    · exact alpha_part_787_9
    · exact alpha_part_787_10
    · exact alpha_part_787_11
    · exact alpha_part_787_12
    · exact alpha_part_787_13
    · exact alpha_part_787_14
    · exact alpha_part_787_15
    · exact alpha_part_787_16
    · exact alpha_part_787_17
    · exact alpha_part_787_18
    · exact alpha_part_787_19
    · exact alpha_part_787_20
    · exact alpha_part_787_21
    · exact alpha_part_787_22
    · exact alpha_part_787_23
    · exact alpha_part_787_24
    · exact alpha_part_787_25
    · exact alpha_part_787_26
    · exact alpha_part_787_27
    · exact alpha_part_787_28
    · exact alpha_part_787_29
    · exact alpha_part_787_30
    · exact alpha_part_787_31
    · exact alpha_part_787_32
    · exact alpha_part_787_33
    · exact alpha_part_787_34
    · exact alpha_part_787_35
    · exact alpha_part_787_36
    · exact alpha_part_787_37
    · exact alpha_part_787_38
    · exact alpha_part_787_39
    · exact alpha_part_787_40
    · exact alpha_part_787_41
    · exact alpha_part_787_42
    · exact alpha_part_787_43
    · exact alpha_part_787_44
    · exact alpha_part_787_45
    · exact alpha_part_787_46
    · exact alpha_part_787_47
    · exact alpha_part_787_48
    · exact alpha_part_787_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
