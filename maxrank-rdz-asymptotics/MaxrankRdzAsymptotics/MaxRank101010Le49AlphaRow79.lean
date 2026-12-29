module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized79 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r0 col / rDen col % 65536) + 1288417327582529915387750 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r10 col / rDen col % 65536) + 1301096294577143113237376 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r20 col / rDen col % 65536) + 1198129491668068342325336 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r30 col / rDen col % 65536) + 872829132326703619555822 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r40 col / rDen col % 65536) + 1266006074194320346907616 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r50 col / rDen col % 65536) + 1347780497487868409773873 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r60 col / rDen col % 65536) + 1187451159449403719041094 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r70 col / rDen col % 65536) + 1164270117868654628050528 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r80 col / rDen col % 65536) + 1363718187927163021549360 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r90 col / rDen col % 65536) + 1254443220352796523562736 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r100 col / rDen col % 65536) + 1204468361100873639713860 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r110 col / rDen col % 65536) + 1187154363899819881262371 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r120 col / rDen col % 65536) + 1315006466152007507679442 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r130 col / rDen col % 65536) + 1226598263738456906216500 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r140 col / rDen col % 65536) + 1209088427758935978825526 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r150 col / rDen col % 65536) + 1217100190192270529522816 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r160 col / rDen col % 65536) + 1113052568036378943555696 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r170 col / rDen col % 65536) + 1141522980584324763879424 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r180 col / rDen col % 65536) + 1197930428060417859841186 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r190 col / rDen col % 65536) + 1216773981498360892188208 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r200 col / rDen col % 65536) + 1242036139687735433644147 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r210 col / rDen col % 65536) + 1251919032501013576213106 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r220 col / rDen col % 65536) + 1029631707311841848871862 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r230 col / rDen col % 65536) + 1174260438687077236642916 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r240 col / rDen col % 65536) + 1295199864866700205919920 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r250 col / rDen col % 65536) + 1189902099302226610474750 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r260 col / rDen col % 65536) + 1151560555295732275117648 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r270 col / rDen col % 65536) + 1193809925714033690878626 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r280 col / rDen col % 65536) + 1204279780572120385395133 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r290 col / rDen col % 65536) + 1178706410129943849553774 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r300 col / rDen col % 65536) + 1130318234896730429714229 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r310 col / rDen col % 65536) + 1347697257921828720607460 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r320 col / rDen col % 65536) + 1306196028451377474019156 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r330 col / rDen col % 65536) + 935051103480065445968534 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r340 col / rDen col % 65536) + 1202317321602336552532807 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r350 col / rDen col % 65536) + 1258698022859449704733108 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r360 col / rDen col % 65536) + 1158054187234958615469968 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r370 col / rDen col % 65536) + 1200828035802389080909026 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r380 col / rDen col % 65536) + 1270753374478663439624338 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r390 col / rDen col % 65536) + 1108690342287692452233632 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r400 col / rDen col % 65536) + 1217847213425048805233050 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r410 col / rDen col % 65536) + 1151305123480821016951516 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r420 col / rDen col % 65536) + 1226950050817142517227926 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r430 col / rDen col % 65536) + 1220372678344455056679586 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r440 col / rDen col % 65536) + 1265171399256127561190560 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r450 col / rDen col % 65536) + 1306232460773852567225064 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r460 col / rDen col % 65536) + 1249229379292226464334496 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r470 col / rDen col % 65536) + 1269004405282292938291601 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r480 col / rDen col % 65536) + 1202817153846229653276451 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178304616989844427404196409 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_79 (col : Nat) : specialized79 col = jrNat 79 col := by
  rfl

def alphaSpecial79 (b : Nat) : Nat :=
  sumNat (fun j => (specialized79 (20*b+j) - if 79 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_79 (b : Nat) : alphaPart 79 b = alphaSpecial79 b := by
  unfold alphaPart alphaSpecial79
  simp only [specialized_correct_79]

theorem alpha_part_79_0 : alphaPart 79 0 = 5818516151481635610807983 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_1 : alphaPart 79 1 = 6255501651387969640907476 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_2 : alphaPart 79 2 = 4678530824992847437531802 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_3 : alphaPart 79 3 = 6634546287096791033208525 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_4 : alphaPart 79 4 = 5817432097878079221497447 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_5 : alphaPart 79 5 = 7774918377379936359851815 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_6 : alphaPart 79 6 = 4177402404732067406159524 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_7 : alphaPart 79 7 = 8020092335280243845335074 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_8 : alphaPart 79 8 = 7556608019140656174753984 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_9 : alphaPart 79 9 = 6273805710485641330065171 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_10 : alphaPart 79 10 = 5799691593512622803223554 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_11 : alphaPart 79 11 = 7450998424981108964471191 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_12 : alphaPart 79 12 = 4997544084188037275000558 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_13 : alphaPart 79 13 = 4784800512815266312440972 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_14 : alphaPart 79 14 = 7231205332009418275064751 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_15 : alphaPart 79 15 = 5036666911602622335539145 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_16 : alphaPart 79 16 = 5288219761120735090971362 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_17 : alphaPart 79 17 = 4264809733146456170055277 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_18 : alphaPart 79 18 = 4605587316730856233274077 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_19 : alphaPart 79 19 = 5641481937261576899374680 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_20 : alphaPart 79 20 = 5017010258280448073352923 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_21 : alphaPart 79 21 = 5792062614845602093144419 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_22 : alphaPart 79 22 = 6113981559501116171936475 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_23 : alphaPart 79 23 = 6452701391778684266296667 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_24 : alphaPart 79 24 = 4961473515810637750566537 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_25 : alphaPart 79 25 = 5362395796979122917279949 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_26 : alphaPart 79 26 = 5125228385256334186684137 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_27 : alphaPart 79 27 = 6750919524385517933916722 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_28 : alphaPart 79 28 = 6428702417214717032113379 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_29 : alphaPart 79 29 = 5650342486075607356031083 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_30 : alphaPart 79 30 = 5285008322693419426343360 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_31 : alphaPart 79 31 = 7549362403161573223801410 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_32 : alphaPart 79 32 = 5487533333683648694770713 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_33 : alphaPart 79 33 = 6613387824040246880549825 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_34 : alphaPart 79 34 = 4735283740275838519207895 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_35 : alphaPart 79 35 = 7514809090644823555088539 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_36 : alphaPart 79 36 = 5888554120054989802639659 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_37 : alphaPart 79 37 = 6335376643551295327943604 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_38 : alphaPart 79 38 = 6479076635546413051980450 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_39 : alphaPart 79 39 = 6189495873638811777921294 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_40 : alphaPart 79 40 = 7125049831304454124691681 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_41 : alphaPart 79 41 = 7624901266697846944327359 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_42 : alphaPart 79 42 = 5409423478642633748268582 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_43 : alphaPart 79 43 = 5226555416503159459931548 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_44 : alphaPart 79 44 = 6399608296587395740781422 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_45 : alphaPart 79 45 = 4872763683402590926732743 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_46 : alphaPart 79 46 = 6444216836165049675748527 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_47 : alphaPart 79 47 = 6276435122569675441955022 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_48 : alphaPart 79 48 = 4917024873130241777685222 := by
  rw [alpha_special_eq_79]
  decide +kernel
theorem alpha_part_79_49 : alphaPart 79 49 = 5490742139298707731446476 := by
  rw [alpha_special_eq_79]
  decide +kernel

def alphaValues79 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5818516151481635610807983 else (if b < 2 then 6255501651387969640907476 else 4678530824992847437531802)) else (if b < 4 then 6634546287096791033208525 else (if b < 5 then 5817432097878079221497447 else 7774918377379936359851815))) else (if b < 9 then (if b < 7 then 4177402404732067406159524 else (if b < 8 then 8020092335280243845335074 else 7556608019140656174753984)) else (if b < 10 then 6273805710485641330065171 else (if b < 11 then 5799691593512622803223554 else 7450998424981108964471191)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4997544084188037275000558 else (if b < 14 then 4784800512815266312440972 else 7231205332009418275064751)) else (if b < 16 then 5036666911602622335539145 else (if b < 17 then 5288219761120735090971362 else 4264809733146456170055277))) else (if b < 21 then (if b < 19 then 4605587316730856233274077 else (if b < 20 then 5641481937261576899374680 else 5017010258280448073352923)) else (if b < 23 then (if b < 22 then 5792062614845602093144419 else 6113981559501116171936475) else (if b < 24 then 6452701391778684266296667 else 4961473515810637750566537))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5362395796979122917279949 else (if b < 27 then 5125228385256334186684137 else 6750919524385517933916722)) else (if b < 29 then 6428702417214717032113379 else (if b < 30 then 5650342486075607356031083 else 5285008322693419426343360))) else (if b < 34 then (if b < 32 then 7549362403161573223801410 else (if b < 33 then 5487533333683648694770713 else 6613387824040246880549825)) else (if b < 35 then 4735283740275838519207895 else (if b < 36 then 7514809090644823555088539 else 5888554120054989802639659)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6335376643551295327943604 else (if b < 39 then 6479076635546413051980450 else 6189495873638811777921294)) else (if b < 41 then 7125049831304454124691681 else (if b < 42 then 7624901266697846944327359 else 5409423478642633748268582))) else (if b < 46 then (if b < 44 then 5226555416503159459931548 else (if b < 45 then 6399608296587395740781422 else 4872763683402590926732743)) else (if b < 48 then (if b < 47 then 6444216836165049675748527 else 6276435122569675441955022) else (if b < 49 then 4917024873130241777685222 else 5490742139298707731446476))))))

theorem alpha_row_79 : alphaRow 79 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 79 380000000000000000000000000 alphaValues79
  · intro b
    fin_cases b
    · exact alpha_part_79_0
    · exact alpha_part_79_1
    · exact alpha_part_79_2
    · exact alpha_part_79_3
    · exact alpha_part_79_4
    · exact alpha_part_79_5
    · exact alpha_part_79_6
    · exact alpha_part_79_7
    · exact alpha_part_79_8
    · exact alpha_part_79_9
    · exact alpha_part_79_10
    · exact alpha_part_79_11
    · exact alpha_part_79_12
    · exact alpha_part_79_13
    · exact alpha_part_79_14
    · exact alpha_part_79_15
    · exact alpha_part_79_16
    · exact alpha_part_79_17
    · exact alpha_part_79_18
    · exact alpha_part_79_19
    · exact alpha_part_79_20
    · exact alpha_part_79_21
    · exact alpha_part_79_22
    · exact alpha_part_79_23
    · exact alpha_part_79_24
    · exact alpha_part_79_25
    · exact alpha_part_79_26
    · exact alpha_part_79_27
    · exact alpha_part_79_28
    · exact alpha_part_79_29
    · exact alpha_part_79_30
    · exact alpha_part_79_31
    · exact alpha_part_79_32
    · exact alpha_part_79_33
    · exact alpha_part_79_34
    · exact alpha_part_79_35
    · exact alpha_part_79_36
    · exact alpha_part_79_37
    · exact alpha_part_79_38
    · exact alpha_part_79_39
    · exact alpha_part_79_40
    · exact alpha_part_79_41
    · exact alpha_part_79_42
    · exact alpha_part_79_43
    · exact alpha_part_79_44
    · exact alpha_part_79_45
    · exact alpha_part_79_46
    · exact alpha_part_79_47
    · exact alpha_part_79_48
    · exact alpha_part_79_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
