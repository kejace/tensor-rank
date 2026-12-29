module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized187 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178005469449109288130996189 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_187 (col : Nat) : specialized187 col = jrNat 187 col := by
  rfl

def alphaSpecial187 (b : Nat) : Nat :=
  sumNat (fun j => (specialized187 (20*b+j) - if 187 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_187 (b : Nat) : alphaPart 187 b = alphaSpecial187 b := by
  unfold alphaPart alphaSpecial187
  simp only [specialized_correct_187]

theorem alpha_part_187_0 : alphaPart 187 0 = 5844289949312128923764732 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_1 : alphaPart 187 1 = 5083582759181924552152449 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_2 : alphaPart 187 2 = 4081449194672518397987228 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_3 : alphaPart 187 3 = 4996745772390320410555847 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_4 : alphaPart 187 4 = 5738323731776320017833471 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_5 : alphaPart 187 5 = 5019047330344503246967437 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_6 : alphaPart 187 6 = 5568724597961447901634395 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_7 : alphaPart 187 7 = 5744360068822376426204296 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_8 : alphaPart 187 8 = 6803322654628783808235585 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_9 : alphaPart 187 9 = 5749448665976748794227938 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_10 : alphaPart 187 10 = 3823521073017932791403354 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_11 : alphaPart 187 11 = 5388340661765490189018041 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_12 : alphaPart 187 12 = 7049507885151033703019716 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_13 : alphaPart 187 13 = 5272327112056621858824348 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_14 : alphaPart 187 14 = 6813452460047597471924810 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_15 : alphaPart 187 15 = 6750416438881274950612462 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_16 : alphaPart 187 16 = 5446488264433477148734971 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_17 : alphaPart 187 17 = 5357186048918181860794497 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_18 : alphaPart 187 18 = 6153124764366093082168640 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_19 : alphaPart 187 19 = 6936562588555038862876646 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_20 : alphaPart 187 20 = 7789291698018173812465454 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_21 : alphaPart 187 21 = 3634757747955225074367055 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_22 : alphaPart 187 22 = 5408144613991001328838242 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_23 : alphaPart 187 23 = 5217915981809871236228523 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_24 : alphaPart 187 24 = 4504139275855563197230816 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_25 : alphaPart 187 25 = 5081804280737591096387075 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_26 : alphaPart 187 26 = 5398082574993725509340650 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_27 : alphaPart 187 27 = 5708153822362471205371323 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_28 : alphaPart 187 28 = 6191929512227513725105096 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_29 : alphaPart 187 29 = 6464337732897873374529047 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_30 : alphaPart 187 30 = 4931285087079591352830411 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_31 : alphaPart 187 31 = 4606849824727165568953887 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_32 : alphaPart 187 32 = 4148078262825114156828792 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_33 : alphaPart 187 33 = 5607437599019729137057918 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_34 : alphaPart 187 34 = 5600219760215746860565820 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_35 : alphaPart 187 35 = 5534092865739175071620636 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_36 : alphaPart 187 36 = 5310160243993669025120694 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_37 : alphaPart 187 37 = 6282990974811549460122732 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_38 : alphaPart 187 38 = 8036340143893081567866407 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_39 : alphaPart 187 39 = 5546553216377619596961457 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_40 : alphaPart 187 40 = 5478033556277762570564067 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_41 : alphaPart 187 41 = 6064563567316580517083282 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_42 : alphaPart 187 42 = 6624662233760112070032112 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_43 : alphaPart 187 43 = 5352867438728081195813018 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_44 : alphaPart 187 44 = 6296071107350212792170638 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_45 : alphaPart 187 45 = 4456389732541328575523477 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_46 : alphaPart 187 46 = 5401967425695769595654170 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_47 : alphaPart 187 47 = 5305817201232693654777992 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_48 : alphaPart 187 48 = 7320836589257390303875574 := by
  rw [alpha_special_eq_187]
  decide +kernel
theorem alpha_part_187_49 : alphaPart 187 49 = 5289007903308875208595235 := by
  rw [alpha_special_eq_187]
  decide +kernel

def alphaValues187 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5844289949312128923764732 else (if b < 2 then 5083582759181924552152449 else 4081449194672518397987228)) else (if b < 4 then 4996745772390320410555847 else (if b < 5 then 5738323731776320017833471 else 5019047330344503246967437))) else (if b < 9 then (if b < 7 then 5568724597961447901634395 else (if b < 8 then 5744360068822376426204296 else 6803322654628783808235585)) else (if b < 10 then 5749448665976748794227938 else (if b < 11 then 3823521073017932791403354 else 5388340661765490189018041)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7049507885151033703019716 else (if b < 14 then 5272327112056621858824348 else 6813452460047597471924810)) else (if b < 16 then 6750416438881274950612462 else (if b < 17 then 5446488264433477148734971 else 5357186048918181860794497))) else (if b < 21 then (if b < 19 then 6153124764366093082168640 else (if b < 20 then 6936562588555038862876646 else 7789291698018173812465454)) else (if b < 23 then (if b < 22 then 3634757747955225074367055 else 5408144613991001328838242) else (if b < 24 then 5217915981809871236228523 else 4504139275855563197230816))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5081804280737591096387075 else (if b < 27 then 5398082574993725509340650 else 5708153822362471205371323)) else (if b < 29 then 6191929512227513725105096 else (if b < 30 then 6464337732897873374529047 else 4931285087079591352830411))) else (if b < 34 then (if b < 32 then 4606849824727165568953887 else (if b < 33 then 4148078262825114156828792 else 5607437599019729137057918)) else (if b < 35 then 5600219760215746860565820 else (if b < 36 then 5534092865739175071620636 else 5310160243993669025120694)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6282990974811549460122732 else (if b < 39 then 8036340143893081567866407 else 5546553216377619596961457)) else (if b < 41 then 5478033556277762570564067 else (if b < 42 then 6064563567316580517083282 else 6624662233760112070032112))) else (if b < 46 then (if b < 44 then 5352867438728081195813018 else (if b < 45 then 6296071107350212792170638 else 4456389732541328575523477)) else (if b < 48 then (if b < 47 then 5401967425695769595654170 else 5305817201232693654777992) else (if b < 49 then 7320836589257390303875574 else 5289007903308875208595235))))))

theorem alpha_row_187 : alphaRow 187 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 187 380000000000000000000000000 alphaValues187
  · intro b
    fin_cases b
    · exact alpha_part_187_0
    · exact alpha_part_187_1
    · exact alpha_part_187_2
    · exact alpha_part_187_3
    · exact alpha_part_187_4
    · exact alpha_part_187_5
    · exact alpha_part_187_6
    · exact alpha_part_187_7
    · exact alpha_part_187_8
    · exact alpha_part_187_9
    · exact alpha_part_187_10
    · exact alpha_part_187_11
    · exact alpha_part_187_12
    · exact alpha_part_187_13
    · exact alpha_part_187_14
    · exact alpha_part_187_15
    · exact alpha_part_187_16
    · exact alpha_part_187_17
    · exact alpha_part_187_18
    · exact alpha_part_187_19
    · exact alpha_part_187_20
    · exact alpha_part_187_21
    · exact alpha_part_187_22
    · exact alpha_part_187_23
    · exact alpha_part_187_24
    · exact alpha_part_187_25
    · exact alpha_part_187_26
    · exact alpha_part_187_27
    · exact alpha_part_187_28
    · exact alpha_part_187_29
    · exact alpha_part_187_30
    · exact alpha_part_187_31
    · exact alpha_part_187_32
    · exact alpha_part_187_33
    · exact alpha_part_187_34
    · exact alpha_part_187_35
    · exact alpha_part_187_36
    · exact alpha_part_187_37
    · exact alpha_part_187_38
    · exact alpha_part_187_39
    · exact alpha_part_187_40
    · exact alpha_part_187_41
    · exact alpha_part_187_42
    · exact alpha_part_187_43
    · exact alpha_part_187_44
    · exact alpha_part_187_45
    · exact alpha_part_187_46
    · exact alpha_part_187_47
    · exact alpha_part_187_48
    · exact alpha_part_187_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
