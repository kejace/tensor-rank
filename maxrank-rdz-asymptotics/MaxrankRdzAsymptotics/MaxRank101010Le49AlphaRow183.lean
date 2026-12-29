module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized183 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177100804661885661823268541 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_183 (col : Nat) : specialized183 col = jrNat 183 col := by
  rfl

def alphaSpecial183 (b : Nat) : Nat :=
  sumNat (fun j => (specialized183 (20*b+j) - if 183 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_183 (b : Nat) : alphaPart 183 b = alphaSpecial183 b := by
  unfold alphaPart alphaSpecial183
  simp only [specialized_correct_183]

theorem alpha_part_183_0 : alphaPart 183 0 = 5132233637110155083461916 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_1 : alphaPart 183 1 = 4849944903124852462999740 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_2 : alphaPart 183 2 = 4539257666306074674521218 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_3 : alphaPart 183 3 = 4598438303885840596210855 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_4 : alphaPart 183 4 = 5236955945663027897297676 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_5 : alphaPart 183 5 = 4745747075860769132543455 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_6 : alphaPart 183 6 = 4308539355995554267993972 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_7 : alphaPart 183 7 = 3896928899164110639053044 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_8 : alphaPart 183 8 = 5253680165787863221813783 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_9 : alphaPart 183 9 = 4788784622877370519477792 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_10 : alphaPart 183 10 = 4882407845299481797241442 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_11 : alphaPart 183 11 = 6223104733851874091915711 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_12 : alphaPart 183 12 = 4482028945013389759558642 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_13 : alphaPart 183 13 = 3760238945351861588309330 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_14 : alphaPart 183 14 = 4024749556324033430215930 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_15 : alphaPart 183 15 = 2812291760642614755654203 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_16 : alphaPart 183 16 = 3831909168716028659755471 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_17 : alphaPart 183 17 = 5084521039887242343483409 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_18 : alphaPart 183 18 = 5954654641296422362604824 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_19 : alphaPart 183 19 = 4772919118828296462819572 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_20 : alphaPart 183 20 = 3786062746257384947248700 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_21 : alphaPart 183 21 = 5095137979121482664673412 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_22 : alphaPart 183 22 = 4891255182055165679328191 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_23 : alphaPart 183 23 = 5729373870728689164642227 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_24 : alphaPart 183 24 = 4139036052214505217566313 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_25 : alphaPart 183 25 = 4142115590019918939326038 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_26 : alphaPart 183 26 = 5343115832612325459297242 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_27 : alphaPart 183 27 = 5140201799747434633285408 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_28 : alphaPart 183 28 = 5081611213783230525446923 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_29 : alphaPart 183 29 = 4806337030613142029352209 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_30 : alphaPart 183 30 = 5212507608568833964471766 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_31 : alphaPart 183 31 = 4539023271052749685237546 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_32 : alphaPart 183 32 = 4460205728506708619178388 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_33 : alphaPart 183 33 = 5047295578434336509555371 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_34 : alphaPart 183 34 = 3807964152760700536979414 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_35 : alphaPart 183 35 = 6291762851693265408569194 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_36 : alphaPart 183 36 = 2398787855460448751269728 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_37 : alphaPart 183 37 = 4371478075913191831292486 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_38 : alphaPart 183 38 = 4702212699685784859008732 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_39 : alphaPart 183 39 = 5237881511754962353705474 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_40 : alphaPart 183 40 = 3638410652646519084469987 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_41 : alphaPart 183 41 = 5899130682028924753351824 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_42 : alphaPart 183 42 = 4861363125856916755929175 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_43 : alphaPart 183 43 = 4479332867017902260599400 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_44 : alphaPart 183 44 = 7075706459306428655051203 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_45 : alphaPart 183 45 = 6585454258913564690218275 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_46 : alphaPart 183 46 = 4320463009751337115564941 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_47 : alphaPart 183 47 = 4112509481192491658613750 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_48 : alphaPart 183 48 = 5654793059434011994863892 := by
  rw [alpha_special_eq_183]
  decide +kernel
theorem alpha_part_183_49 : alphaPart 183 49 = 4122370978256245039564347 := by
  rw [alpha_special_eq_183]
  decide +kernel

def alphaValues183 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5132233637110155083461916 else (if b < 2 then 4849944903124852462999740 else 4539257666306074674521218)) else (if b < 4 then 4598438303885840596210855 else (if b < 5 then 5236955945663027897297676 else 4745747075860769132543455))) else (if b < 9 then (if b < 7 then 4308539355995554267993972 else (if b < 8 then 3896928899164110639053044 else 5253680165787863221813783)) else (if b < 10 then 4788784622877370519477792 else (if b < 11 then 4882407845299481797241442 else 6223104733851874091915711)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4482028945013389759558642 else (if b < 14 then 3760238945351861588309330 else 4024749556324033430215930)) else (if b < 16 then 2812291760642614755654203 else (if b < 17 then 3831909168716028659755471 else 5084521039887242343483409))) else (if b < 21 then (if b < 19 then 5954654641296422362604824 else (if b < 20 then 4772919118828296462819572 else 3786062746257384947248700)) else (if b < 23 then (if b < 22 then 5095137979121482664673412 else 4891255182055165679328191) else (if b < 24 then 5729373870728689164642227 else 4139036052214505217566313))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4142115590019918939326038 else (if b < 27 then 5343115832612325459297242 else 5140201799747434633285408)) else (if b < 29 then 5081611213783230525446923 else (if b < 30 then 4806337030613142029352209 else 5212507608568833964471766))) else (if b < 34 then (if b < 32 then 4539023271052749685237546 else (if b < 33 then 4460205728506708619178388 else 5047295578434336509555371)) else (if b < 35 then 3807964152760700536979414 else (if b < 36 then 6291762851693265408569194 else 2398787855460448751269728)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4371478075913191831292486 else (if b < 39 then 4702212699685784859008732 else 5237881511754962353705474)) else (if b < 41 then 3638410652646519084469987 else (if b < 42 then 5899130682028924753351824 else 4861363125856916755929175))) else (if b < 46 then (if b < 44 then 4479332867017902260599400 else (if b < 45 then 7075706459306428655051203 else 6585454258913564690218275)) else (if b < 48 then (if b < 47 then 4320463009751337115564941 else 4112509481192491658613750) else (if b < 49 then 5654793059434011994863892 else 4122370978256245039564347))))))

theorem alpha_row_183 : alphaRow 183 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 183 380000000000000000000000000 alphaValues183
  · intro b
    fin_cases b
    · exact alpha_part_183_0
    · exact alpha_part_183_1
    · exact alpha_part_183_2
    · exact alpha_part_183_3
    · exact alpha_part_183_4
    · exact alpha_part_183_5
    · exact alpha_part_183_6
    · exact alpha_part_183_7
    · exact alpha_part_183_8
    · exact alpha_part_183_9
    · exact alpha_part_183_10
    · exact alpha_part_183_11
    · exact alpha_part_183_12
    · exact alpha_part_183_13
    · exact alpha_part_183_14
    · exact alpha_part_183_15
    · exact alpha_part_183_16
    · exact alpha_part_183_17
    · exact alpha_part_183_18
    · exact alpha_part_183_19
    · exact alpha_part_183_20
    · exact alpha_part_183_21
    · exact alpha_part_183_22
    · exact alpha_part_183_23
    · exact alpha_part_183_24
    · exact alpha_part_183_25
    · exact alpha_part_183_26
    · exact alpha_part_183_27
    · exact alpha_part_183_28
    · exact alpha_part_183_29
    · exact alpha_part_183_30
    · exact alpha_part_183_31
    · exact alpha_part_183_32
    · exact alpha_part_183_33
    · exact alpha_part_183_34
    · exact alpha_part_183_35
    · exact alpha_part_183_36
    · exact alpha_part_183_37
    · exact alpha_part_183_38
    · exact alpha_part_183_39
    · exact alpha_part_183_40
    · exact alpha_part_183_41
    · exact alpha_part_183_42
    · exact alpha_part_183_43
    · exact alpha_part_183_44
    · exact alpha_part_183_45
    · exact alpha_part_183_46
    · exact alpha_part_183_47
    · exact alpha_part_183_48
    · exact alpha_part_183_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
