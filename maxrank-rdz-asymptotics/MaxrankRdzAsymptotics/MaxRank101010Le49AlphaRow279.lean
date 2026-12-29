module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized279 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178493343021450727096686046 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_279 (col : Nat) : specialized279 col = jrNat 279 col := by
  rfl

def alphaSpecial279 (b : Nat) : Nat :=
  sumNat (fun j => (specialized279 (20*b+j) - if 279 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_279 (b : Nat) : alphaPart 279 b = alphaSpecial279 b := by
  unfold alphaPart alphaSpecial279
  simp only [specialized_correct_279]

theorem alpha_part_279_0 : alphaPart 279 0 = 4459544373766575245731131 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_1 : alphaPart 279 1 = 6044838598662716721245076 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_2 : alphaPart 279 2 = 4362980450167765108578550 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_3 : alphaPart 279 3 = 5322805261466098706445188 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_4 : alphaPart 279 4 = 5883685471764302746251156 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_5 : alphaPart 279 5 = 4989864310948131264110810 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_6 : alphaPart 279 6 = 4939343021950841255953439 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_7 : alphaPart 279 7 = 6372284573115872126704337 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_8 : alphaPart 279 8 = 5453505904476794715815256 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_9 : alphaPart 279 9 = 5844079774114585699183837 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_10 : alphaPart 279 10 = 6065982240898299886792893 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_11 : alphaPart 279 11 = 4754503053924747146070778 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_12 : alphaPart 279 12 = 4806166633299340370284307 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_13 : alphaPart 279 13 = 6789471655000327246410627 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_14 : alphaPart 279 14 = 6322574645291569394582382 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_15 : alphaPart 279 15 = 5848530672241055874426974 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_16 : alphaPart 279 16 = 6220760915676411845624986 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_17 : alphaPart 279 17 = 5481542379234677294539209 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_18 : alphaPart 279 18 = 5786677290024340735818195 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_19 : alphaPart 279 19 = 6671507046505174253535320 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_20 : alphaPart 279 20 = 6181672119354329739006550 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_21 : alphaPart 279 21 = 7286763280204253233218352 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_22 : alphaPart 279 22 = 5419063967396477824744948 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_23 : alphaPart 279 23 = 6240397380904129800857912 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_24 : alphaPart 279 24 = 7078198546467267421103840 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_25 : alphaPart 279 25 = 5244964517001007728917094 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_26 : alphaPart 279 26 = 4764323418978206225866357 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_27 : alphaPart 279 27 = 5855174946576510006569791 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_28 : alphaPart 279 28 = 5100180878726199175731877 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_29 : alphaPart 279 29 = 5664332880605030102346299 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_30 : alphaPart 279 30 = 4667858709211267113587652 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_31 : alphaPart 279 31 = 6249023019565326545221704 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_32 : alphaPart 279 32 = 6202241575407010124693995 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_33 : alphaPart 279 33 = 6994819713404084528840999 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_34 : alphaPart 279 34 = 6164868846077320904803107 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_35 : alphaPart 279 35 = 5216745735627727224418940 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_36 : alphaPart 279 36 = 4786612950507979636541406 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_37 : alphaPart 279 37 = 5466147349495523333213974 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_38 : alphaPart 279 38 = 5241363842497675119071028 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_39 : alphaPart 279 39 = 5142035484770897027812518 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_40 : alphaPart 279 40 = 5458121042837863259851443 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_41 : alphaPart 279 41 = 4803011751160205042461591 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_42 : alphaPart 279 42 = 4106260687547506980495472 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_43 : alphaPart 279 43 = 5619932096818937990322087 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_44 : alphaPart 279 44 = 5282591092871860797572676 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_45 : alphaPart 279 45 = 5260631865971480983265823 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_46 : alphaPart 279 46 = 5600338176428496728652006 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_47 : alphaPart 279 47 = 4548732464739435196260566 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_48 : alphaPart 279 48 = 4026706818500412705727525 := by
  rw [alpha_special_eq_279]
  decide +kernel
theorem alpha_part_279_49 : alphaPart 279 49 = 4250826852570632306111834 := by
  rw [alpha_special_eq_279]
  decide +kernel

def alphaValues279 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4459544373766575245731131 else (if b < 2 then 6044838598662716721245076 else 4362980450167765108578550)) else (if b < 4 then 5322805261466098706445188 else (if b < 5 then 5883685471764302746251156 else 4989864310948131264110810))) else (if b < 9 then (if b < 7 then 4939343021950841255953439 else (if b < 8 then 6372284573115872126704337 else 5453505904476794715815256)) else (if b < 10 then 5844079774114585699183837 else (if b < 11 then 6065982240898299886792893 else 4754503053924747146070778)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4806166633299340370284307 else (if b < 14 then 6789471655000327246410627 else 6322574645291569394582382)) else (if b < 16 then 5848530672241055874426974 else (if b < 17 then 6220760915676411845624986 else 5481542379234677294539209))) else (if b < 21 then (if b < 19 then 5786677290024340735818195 else (if b < 20 then 6671507046505174253535320 else 6181672119354329739006550)) else (if b < 23 then (if b < 22 then 7286763280204253233218352 else 5419063967396477824744948) else (if b < 24 then 6240397380904129800857912 else 7078198546467267421103840))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5244964517001007728917094 else (if b < 27 then 4764323418978206225866357 else 5855174946576510006569791)) else (if b < 29 then 5100180878726199175731877 else (if b < 30 then 5664332880605030102346299 else 4667858709211267113587652))) else (if b < 34 then (if b < 32 then 6249023019565326545221704 else (if b < 33 then 6202241575407010124693995 else 6994819713404084528840999)) else (if b < 35 then 6164868846077320904803107 else (if b < 36 then 5216745735627727224418940 else 4786612950507979636541406)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5466147349495523333213974 else (if b < 39 then 5241363842497675119071028 else 5142035484770897027812518)) else (if b < 41 then 5458121042837863259851443 else (if b < 42 then 4803011751160205042461591 else 4106260687547506980495472))) else (if b < 46 then (if b < 44 then 5619932096818937990322087 else (if b < 45 then 5282591092871860797572676 else 5260631865971480983265823)) else (if b < 48 then (if b < 47 then 5600338176428496728652006 else 4548732464739435196260566) else (if b < 49 then 4026706818500412705727525 else 4250826852570632306111834))))))

theorem alpha_row_279 : alphaRow 279 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 279 380000000000000000000000000 alphaValues279
  · intro b
    fin_cases b
    · exact alpha_part_279_0
    · exact alpha_part_279_1
    · exact alpha_part_279_2
    · exact alpha_part_279_3
    · exact alpha_part_279_4
    · exact alpha_part_279_5
    · exact alpha_part_279_6
    · exact alpha_part_279_7
    · exact alpha_part_279_8
    · exact alpha_part_279_9
    · exact alpha_part_279_10
    · exact alpha_part_279_11
    · exact alpha_part_279_12
    · exact alpha_part_279_13
    · exact alpha_part_279_14
    · exact alpha_part_279_15
    · exact alpha_part_279_16
    · exact alpha_part_279_17
    · exact alpha_part_279_18
    · exact alpha_part_279_19
    · exact alpha_part_279_20
    · exact alpha_part_279_21
    · exact alpha_part_279_22
    · exact alpha_part_279_23
    · exact alpha_part_279_24
    · exact alpha_part_279_25
    · exact alpha_part_279_26
    · exact alpha_part_279_27
    · exact alpha_part_279_28
    · exact alpha_part_279_29
    · exact alpha_part_279_30
    · exact alpha_part_279_31
    · exact alpha_part_279_32
    · exact alpha_part_279_33
    · exact alpha_part_279_34
    · exact alpha_part_279_35
    · exact alpha_part_279_36
    · exact alpha_part_279_37
    · exact alpha_part_279_38
    · exact alpha_part_279_39
    · exact alpha_part_279_40
    · exact alpha_part_279_41
    · exact alpha_part_279_42
    · exact alpha_part_279_43
    · exact alpha_part_279_44
    · exact alpha_part_279_45
    · exact alpha_part_279_46
    · exact alpha_part_279_47
    · exact alpha_part_279_48
    · exact alpha_part_279_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
