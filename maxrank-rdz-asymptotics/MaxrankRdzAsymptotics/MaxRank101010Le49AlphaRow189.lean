module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized189 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1271327754323725416581827 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r989 col / rDen col % 65536))) + (1154773385804465368407346 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r999 col / rDen col % 65536))) + (1235756885722926014205366 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1009 col / rDen col % 65536))) + (1588815885902775702974486 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1019 col / rDen col % 65536))) + (1195888294869442417818636 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1029 col / rDen col % 65536))) + (1254807617127735617251357 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1039 col / rDen col % 65536))) + (1199890913913825181705166 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1049 col / rDen col % 65536))) + (1232628201866121935448784 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1059 col / rDen col % 65536))) + (1105102549270027554859440 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1069 col / rDen col % 65536))) + (1192570199401673619296616 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1079 col / rDen col % 65536))) + (1224080459630311085774018 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1089 col / rDen col % 65536))) + (1269309523837594051721266 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1099 col / rDen col % 65536))) + (1242773966246322666031118 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1109 col / rDen col % 65536))) + (1203385488411722062949329 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1119 col / rDen col % 65536))) + (1155978454616651518044526 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1129 col / rDen col % 65536))) + (1201405028819924057156720 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1139 col / rDen col % 65536))) + (1500162692934942771927402 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1149 col / rDen col % 65536))) + (1250455991531419054704240 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1159 col / rDen col % 65536))) + (1198658138659889077678621 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1169 col / rDen col % 65536))) + (1141141669409469496966600 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1179 col / rDen col % 65536))) + (1193516163632076867202885 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1189 col / rDen col % 65536))) + (1245616767130697360914765 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1199 col / rDen col % 65536))) + (1349143554437404135316518 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1209 col / rDen col % 65536))) + (1300904694420327439776486 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1219 col / rDen col % 65536))) + (1380244769121141384944608 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1229 col / rDen col % 65536))) + (1205309819222468825035466 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1239 col / rDen col % 65536))) + (1236560212420742031501934 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1249 col / rDen col % 65536))) + (1162603162902020268486304 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1259 col / rDen col % 65536))) + (1243466939118163488994948 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1269 col / rDen col % 65536))) + (1169504123776376165946298 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1279 col / rDen col % 65536))) + (1045750885154804797284046 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1289 col / rDen col % 65536))) + (1268366011961356436623100 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1299 col / rDen col % 65536))) + (1143036032822249836750594 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1309 col / rDen col % 65536))) + (1500892957029207109089763 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1319 col / rDen col % 65536))) + (1479223836457601287070164 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1329 col / rDen col % 65536))) + (1280106326556065108628712 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1339 col / rDen col % 65536))) + (1173744375268774364183568 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1349 col / rDen col % 65536))) + (1216455128521875604969434 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1359 col / rDen col % 65536))) + (1403207799146689361091322 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1369 col / rDen col % 65536))) + (1071294644807855786840068 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1379 col / rDen col % 65536))) + (1206186074377529470173616 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1389 col / rDen col % 65536))) + (1493076409545637987632824 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1399 col / rDen col % 65536))) + (1220612913672939903598801 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1409 col / rDen col % 65536))) + (1178013924683908769335612 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1419 col / rDen col % 65536))) + (1209868319517126046167776 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1429 col / rDen col % 65536))) + (1175906475339238473138322 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1439 col / rDen col % 65536))) + (1223549746521713230090976 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1449 col / rDen col % 65536))) + (1213338544891403598539401 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1459 col / rDen col % 65536))) + (1210080868458415217901415 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 180380078262492904337937296 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_189 (col : Nat) : specialized189 col = jrNat 189 col := by
  rfl

def alphaSpecial189 (b : Nat) : Nat :=
  sumNat (fun j => (specialized189 (20*b+j) - if 189 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_189 (b : Nat) : alphaPart 189 b = alphaSpecial189 b := by
  unfold alphaPart alphaSpecial189
  simp only [specialized_correct_189]

theorem alpha_part_189_0 : alphaPart 189 0 = 5598304789003295245882090 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_1 : alphaPart 189 1 = 6489364396671086791187869 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_2 : alphaPart 189 2 = 7782106174099839311593771 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_3 : alphaPart 189 3 = 5893802075846068981035399 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_4 : alphaPart 189 4 = 5324024759483720943003817 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_5 : alphaPart 189 5 = 7816081385788679129481865 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_6 : alphaPart 189 6 = 6039249981914118197349618 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_7 : alphaPart 189 7 = 6211857775480120324459650 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_8 : alphaPart 189 8 = 6388351715116706834467994 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_9 : alphaPart 189 9 = 6189202682518662488300586 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_10 : alphaPart 189 10 = 5898587231856210638289399 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_11 : alphaPart 189 11 = 6545956146022312416661901 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_12 : alphaPart 189 12 = 6535765323546762849103909 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_13 : alphaPart 189 13 = 5673172186378851604261649 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_14 : alphaPart 189 14 = 4857196702884116268133915 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_15 : alphaPart 189 15 = 5660081760897291530599779 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_16 : alphaPart 189 16 = 5688612889927983688806230 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_17 : alphaPart 189 17 = 5128454197469558771509799 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_18 : alphaPart 189 18 = 6434024947003982702713643 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_19 : alphaPart 189 19 = 7210396564270894547305828 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_20 : alphaPart 189 20 = 5659048251380569561295060 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_21 : alphaPart 189 21 = 6517466407141858607677260 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_22 : alphaPart 189 22 = 6091683973525413511950238 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_23 : alphaPart 189 23 = 5936757596610961316566254 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_24 : alphaPart 189 24 = 6352677478234252986360601 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_25 : alphaPart 189 25 = 9461583771304116915923542 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_26 : alphaPart 189 26 = 5743072993156368152378084 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_27 : alphaPart 189 27 = 7390998136551847351742067 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_28 : alphaPart 189 28 = 4260305250700665478263347 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_29 : alphaPart 189 29 = 4909057580622469545021110 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_30 : alphaPart 189 30 = 5497555978064792112982132 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_31 : alphaPart 189 31 = 4842553000997544988107759 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_32 : alphaPart 189 32 = 5669562989526568140071396 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_33 : alphaPart 189 33 = 4697490854814540928314761 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_34 : alphaPart 189 34 = 6972648537763789270754055 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_35 : alphaPart 189 35 = 6890812860573838226492044 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_36 : alphaPart 189 36 = 6628337480502977111541913 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_37 : alphaPart 189 37 = 6188459078469256141821615 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_38 : alphaPart 189 38 = 5594408969173787562958846 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_39 : alphaPart 189 39 = 8316182477241764847976584 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_40 : alphaPart 189 40 = 4910758429653181128640160 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_41 : alphaPart 189 41 = 5958959373833572031840603 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_42 : alphaPart 189 42 = 7178583338591619816799891 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_43 : alphaPart 189 43 = 5678241300819053547190743 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_44 : alphaPart 189 44 = 7629856152919722081105989 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_45 : alphaPart 189 45 = 6011836670251706700822306 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_46 : alphaPart 189 46 = 6039556316195210553966018 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_47 : alphaPart 189 47 = 4561273460206082087280761 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_48 : alphaPart 189 48 = 5828080358609401761016217 := by
  rw [alpha_special_eq_189]
  decide +kernel
theorem alpha_part_189_49 : alphaPart 189 49 = 6236517077782514773475727 := by
  rw [alpha_special_eq_189]
  decide +kernel

def alphaValues189 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5598304789003295245882090 else (if b < 2 then 6489364396671086791187869 else 7782106174099839311593771)) else (if b < 4 then 5893802075846068981035399 else (if b < 5 then 5324024759483720943003817 else 7816081385788679129481865))) else (if b < 9 then (if b < 7 then 6039249981914118197349618 else (if b < 8 then 6211857775480120324459650 else 6388351715116706834467994)) else (if b < 10 then 6189202682518662488300586 else (if b < 11 then 5898587231856210638289399 else 6545956146022312416661901)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6535765323546762849103909 else (if b < 14 then 5673172186378851604261649 else 4857196702884116268133915)) else (if b < 16 then 5660081760897291530599779 else (if b < 17 then 5688612889927983688806230 else 5128454197469558771509799))) else (if b < 21 then (if b < 19 then 6434024947003982702713643 else (if b < 20 then 7210396564270894547305828 else 5659048251380569561295060)) else (if b < 23 then (if b < 22 then 6517466407141858607677260 else 6091683973525413511950238) else (if b < 24 then 5936757596610961316566254 else 6352677478234252986360601))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 9461583771304116915923542 else (if b < 27 then 5743072993156368152378084 else 7390998136551847351742067)) else (if b < 29 then 4260305250700665478263347 else (if b < 30 then 4909057580622469545021110 else 5497555978064792112982132))) else (if b < 34 then (if b < 32 then 4842553000997544988107759 else (if b < 33 then 5669562989526568140071396 else 4697490854814540928314761)) else (if b < 35 then 6972648537763789270754055 else (if b < 36 then 6890812860573838226492044 else 6628337480502977111541913)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6188459078469256141821615 else (if b < 39 then 5594408969173787562958846 else 8316182477241764847976584)) else (if b < 41 then 4910758429653181128640160 else (if b < 42 then 5958959373833572031840603 else 7178583338591619816799891))) else (if b < 46 then (if b < 44 then 5678241300819053547190743 else (if b < 45 then 7629856152919722081105989 else 6011836670251706700822306)) else (if b < 48 then (if b < 47 then 6039556316195210553966018 else 4561273460206082087280761) else (if b < 49 then 5828080358609401761016217 else 6236517077782514773475727))))))

theorem alpha_row_189 : alphaRow 189 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 189 380000000000000000000000000 alphaValues189
  · intro b
    fin_cases b
    · exact alpha_part_189_0
    · exact alpha_part_189_1
    · exact alpha_part_189_2
    · exact alpha_part_189_3
    · exact alpha_part_189_4
    · exact alpha_part_189_5
    · exact alpha_part_189_6
    · exact alpha_part_189_7
    · exact alpha_part_189_8
    · exact alpha_part_189_9
    · exact alpha_part_189_10
    · exact alpha_part_189_11
    · exact alpha_part_189_12
    · exact alpha_part_189_13
    · exact alpha_part_189_14
    · exact alpha_part_189_15
    · exact alpha_part_189_16
    · exact alpha_part_189_17
    · exact alpha_part_189_18
    · exact alpha_part_189_19
    · exact alpha_part_189_20
    · exact alpha_part_189_21
    · exact alpha_part_189_22
    · exact alpha_part_189_23
    · exact alpha_part_189_24
    · exact alpha_part_189_25
    · exact alpha_part_189_26
    · exact alpha_part_189_27
    · exact alpha_part_189_28
    · exact alpha_part_189_29
    · exact alpha_part_189_30
    · exact alpha_part_189_31
    · exact alpha_part_189_32
    · exact alpha_part_189_33
    · exact alpha_part_189_34
    · exact alpha_part_189_35
    · exact alpha_part_189_36
    · exact alpha_part_189_37
    · exact alpha_part_189_38
    · exact alpha_part_189_39
    · exact alpha_part_189_40
    · exact alpha_part_189_41
    · exact alpha_part_189_42
    · exact alpha_part_189_43
    · exact alpha_part_189_44
    · exact alpha_part_189_45
    · exact alpha_part_189_46
    · exact alpha_part_189_47
    · exact alpha_part_189_48
    · exact alpha_part_189_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
