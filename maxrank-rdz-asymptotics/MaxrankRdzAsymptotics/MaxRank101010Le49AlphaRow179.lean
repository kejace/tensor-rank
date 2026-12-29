module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized179 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178356606559065678861872509 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_179 (col : Nat) : specialized179 col = jrNat 179 col := by
  rfl

def alphaSpecial179 (b : Nat) : Nat :=
  sumNat (fun j => (specialized179 (20*b+j) - if 179 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_179 (b : Nat) : alphaPart 179 b = alphaSpecial179 b := by
  unfold alphaPart alphaSpecial179
  simp only [specialized_correct_179]

theorem alpha_part_179_0 : alphaPart 179 0 = 9401839662689200312646788 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_1 : alphaPart 179 1 = 8015481205088946423014611 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_2 : alphaPart 179 2 = 5709514493634961415134051 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_3 : alphaPart 179 3 = 6467917296763939399940996 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_4 : alphaPart 179 4 = 6790189765760703618636439 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_5 : alphaPart 179 5 = 6171833238676902346190010 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_6 : alphaPart 179 6 = 6510320115273067820257139 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_7 : alphaPart 179 7 = 8045175461182399847002599 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_8 : alphaPart 179 8 = 6344085015281596516751518 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_9 : alphaPart 179 9 = 6508942509615689989651359 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_10 : alphaPart 179 10 = 6385627857047368699919354 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_11 : alphaPart 179 11 = 6252120762188054076558780 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_12 : alphaPart 179 12 = 8263639291885704819119212 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_13 : alphaPart 179 13 = 6578598565149263583947179 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_14 : alphaPart 179 14 = 7072444176296121625044619 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_15 : alphaPart 179 15 = 6079807143875964588970197 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_16 : alphaPart 179 16 = 6063153259567724147955065 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_17 : alphaPart 179 17 = 5969982160530476403973468 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_18 : alphaPart 179 18 = 7199099643324361945260697 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_19 : alphaPart 179 19 = 6260696898910799956895753 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_20 : alphaPart 179 20 = 5933129432641016677547419 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_21 : alphaPart 179 21 = 6956290068637406434769082 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_22 : alphaPart 179 22 = 5716481694747414926001498 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_23 : alphaPart 179 23 = 6480659835689005929974446 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_24 : alphaPart 179 24 = 7201248182401472579481302 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_25 : alphaPart 179 25 = 5525170574096268978004488 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_26 : alphaPart 179 26 = 6502462677976238456956433 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_27 : alphaPart 179 27 = 6273965041681792864990188 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_28 : alphaPart 179 28 = 5559735267809831268099594 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_29 : alphaPart 179 29 = 8292450651977829731777067 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_30 : alphaPart 179 30 = 5814126326210612660508167 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_31 : alphaPart 179 31 = 6729324736339047938670124 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_32 : alphaPart 179 32 = 6027170455414129149082172 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_33 : alphaPart 179 33 = 4682582287893344742131706 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_34 : alphaPart 179 34 = 7328428102945511816155993 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_35 : alphaPart 179 35 = 6886342966923644607674819 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_36 : alphaPart 179 36 = 6029898253039546405782564 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_37 : alphaPart 179 37 = 8872523927361258868324748 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_38 : alphaPart 179 38 = 7016080671427932782697518 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_39 : alphaPart 179 39 = 6359581453214693759073323 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_40 : alphaPart 179 40 = 7083297788796509106450909 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_41 : alphaPart 179 41 = 7266612443249405475336509 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_42 : alphaPart 179 42 = 6602243415713224329271648 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_43 : alphaPart 179 43 = 6226900912519022410242370 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_44 : alphaPart 179 44 = 7289576540205399058899405 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_45 : alphaPart 179 45 = 6519568749403702416497437 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_46 : alphaPart 179 46 = 7875701873038036608853358 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_47 : alphaPart 179 47 = 6866133882305367539442044 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_48 : alphaPart 179 48 = 9215627692043035344682830 := by
  rw [alpha_special_eq_179]
  decide +kernel
theorem alpha_part_179_49 : alphaPart 179 49 = 7043246899569091360344810 := by
  rw [alpha_special_eq_179]
  decide +kernel

def alphaValues179 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 9401839662689200312646788 else (if b < 2 then 8015481205088946423014611 else 5709514493634961415134051)) else (if b < 4 then 6467917296763939399940996 else (if b < 5 then 6790189765760703618636439 else 6171833238676902346190010))) else (if b < 9 then (if b < 7 then 6510320115273067820257139 else (if b < 8 then 8045175461182399847002599 else 6344085015281596516751518)) else (if b < 10 then 6508942509615689989651359 else (if b < 11 then 6385627857047368699919354 else 6252120762188054076558780)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8263639291885704819119212 else (if b < 14 then 6578598565149263583947179 else 7072444176296121625044619)) else (if b < 16 then 6079807143875964588970197 else (if b < 17 then 6063153259567724147955065 else 5969982160530476403973468))) else (if b < 21 then (if b < 19 then 7199099643324361945260697 else (if b < 20 then 6260696898910799956895753 else 5933129432641016677547419)) else (if b < 23 then (if b < 22 then 6956290068637406434769082 else 5716481694747414926001498) else (if b < 24 then 6480659835689005929974446 else 7201248182401472579481302))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5525170574096268978004488 else (if b < 27 then 6502462677976238456956433 else 6273965041681792864990188)) else (if b < 29 then 5559735267809831268099594 else (if b < 30 then 8292450651977829731777067 else 5814126326210612660508167))) else (if b < 34 then (if b < 32 then 6729324736339047938670124 else (if b < 33 then 6027170455414129149082172 else 4682582287893344742131706)) else (if b < 35 then 7328428102945511816155993 else (if b < 36 then 6886342966923644607674819 else 6029898253039546405782564)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8872523927361258868324748 else (if b < 39 then 7016080671427932782697518 else 6359581453214693759073323)) else (if b < 41 then 7083297788796509106450909 else (if b < 42 then 7266612443249405475336509 else 6602243415713224329271648))) else (if b < 46 then (if b < 44 then 6226900912519022410242370 else (if b < 45 then 7289576540205399058899405 else 6519568749403702416497437)) else (if b < 48 then (if b < 47 then 7875701873038036608853358 else 6866133882305367539442044) else (if b < 49 then 9215627692043035344682830 else 7043246899569091360344810))))))

theorem alpha_row_179 : alphaRow 179 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 179 380000000000000000000000000 alphaValues179
  · intro b
    fin_cases b
    · exact alpha_part_179_0
    · exact alpha_part_179_1
    · exact alpha_part_179_2
    · exact alpha_part_179_3
    · exact alpha_part_179_4
    · exact alpha_part_179_5
    · exact alpha_part_179_6
    · exact alpha_part_179_7
    · exact alpha_part_179_8
    · exact alpha_part_179_9
    · exact alpha_part_179_10
    · exact alpha_part_179_11
    · exact alpha_part_179_12
    · exact alpha_part_179_13
    · exact alpha_part_179_14
    · exact alpha_part_179_15
    · exact alpha_part_179_16
    · exact alpha_part_179_17
    · exact alpha_part_179_18
    · exact alpha_part_179_19
    · exact alpha_part_179_20
    · exact alpha_part_179_21
    · exact alpha_part_179_22
    · exact alpha_part_179_23
    · exact alpha_part_179_24
    · exact alpha_part_179_25
    · exact alpha_part_179_26
    · exact alpha_part_179_27
    · exact alpha_part_179_28
    · exact alpha_part_179_29
    · exact alpha_part_179_30
    · exact alpha_part_179_31
    · exact alpha_part_179_32
    · exact alpha_part_179_33
    · exact alpha_part_179_34
    · exact alpha_part_179_35
    · exact alpha_part_179_36
    · exact alpha_part_179_37
    · exact alpha_part_179_38
    · exact alpha_part_179_39
    · exact alpha_part_179_40
    · exact alpha_part_179_41
    · exact alpha_part_179_42
    · exact alpha_part_179_43
    · exact alpha_part_179_44
    · exact alpha_part_179_45
    · exact alpha_part_179_46
    · exact alpha_part_179_47
    · exact alpha_part_179_48
    · exact alpha_part_179_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
