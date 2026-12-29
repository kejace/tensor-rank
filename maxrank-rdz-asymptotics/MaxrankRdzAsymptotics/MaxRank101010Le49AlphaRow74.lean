module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized74 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178693425787421424019000344 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_74 (col : Nat) : specialized74 col = jrNat 74 col := by
  rfl

def alphaSpecial74 (b : Nat) : Nat :=
  sumNat (fun j => (specialized74 (20*b+j) - if 74 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_74 (b : Nat) : alphaPart 74 b = alphaSpecial74 b := by
  unfold alphaPart alphaSpecial74
  simp only [specialized_correct_74]

theorem alpha_part_74_0 : alphaPart 74 0 = 4006619527916933321500147 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_1 : alphaPart 74 1 = 5959921726318946441951295 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_2 : alphaPart 74 2 = 6498179098981449822247969 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_3 : alphaPart 74 3 = 7395928055754448474109962 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_4 : alphaPart 74 4 = 5954907940895321749273629 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_5 : alphaPart 74 5 = 5649613760424270872428245 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_6 : alphaPart 74 6 = 5538182606593491156188042 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_7 : alphaPart 74 7 = 4179550693579745921270324 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_8 : alphaPart 74 8 = 4966821477775388500335222 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_9 : alphaPart 74 9 = 3634569028864900269166782 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_10 : alphaPart 74 10 = 6816909680798081542059649 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_11 : alphaPart 74 11 = 3648263821904203874220596 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_12 : alphaPart 74 12 = 5047964217119977904769358 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_13 : alphaPart 74 13 = 5118777248674170718670374 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_14 : alphaPart 74 14 = 4188754006176050089101333 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_15 : alphaPart 74 15 = 5156839122741658623384498 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_16 : alphaPart 74 16 = 5702516400129910725546098 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_17 : alphaPart 74 17 = 6122029727449368064518599 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_18 : alphaPart 74 18 = 4888246494224054802044680 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_19 : alphaPart 74 19 = 4986993834418596098571624 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_20 : alphaPart 74 20 = 3840504617652520420617983 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_21 : alphaPart 74 21 = 5771794393341129719087291 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_22 : alphaPart 74 22 = 4941993538291272105970534 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_23 : alphaPart 74 23 = 6839635547835982604137204 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_24 : alphaPart 74 24 = 3963241549047923476414423 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_25 : alphaPart 74 25 = 5357136295433332689591935 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_26 : alphaPart 74 26 = 5886422091057430398614630 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_27 : alphaPart 74 27 = 6618654118524454835446021 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_28 : alphaPart 74 28 = 5902337994908011080309514 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_29 : alphaPart 74 29 = 6758042295394757176526681 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_30 : alphaPart 74 30 = 4875064231622533319335391 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_31 : alphaPart 74 31 = 5303698893230104992837336 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_32 : alphaPart 74 32 = 7047848581724789139000924 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_33 : alphaPart 74 33 = 6402286369960374730304289 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_34 : alphaPart 74 34 = 5551225061309563335302907 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_35 : alphaPart 74 35 = 5126064174925028952480878 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_36 : alphaPart 74 36 = 5019054818423883471979526 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_37 : alphaPart 74 37 = 5467624850143631088363807 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_38 : alphaPart 74 38 = 6024521236861840948409106 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_39 : alphaPart 74 39 = 4915694885218815411254138 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_40 : alphaPart 74 40 = 5987161083807454099760389 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_41 : alphaPart 74 41 = 5881361101560074492500463 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_42 : alphaPart 74 42 = 5912904266196138451735926 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_43 : alphaPart 74 43 = 5549642449578149244631806 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_44 : alphaPart 74 44 = 7103747519336756458217787 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_45 : alphaPart 74 45 = 4726544650538453638319688 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_46 : alphaPart 74 46 = 6801881654503195476558145 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_47 : alphaPart 74 47 = 6346706526577073148497820 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_48 : alphaPart 74 48 = 4628664517808620455515196 := by
  rw [alpha_special_eq_74]
  decide +kernel
theorem alpha_part_74_49 : alphaPart 74 49 = 3935467558022534535552394 := by
  rw [alpha_special_eq_74]
  decide +kernel

def alphaValues74 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4006619527916933321500147 else (if b < 2 then 5959921726318946441951295 else 6498179098981449822247969)) else (if b < 4 then 7395928055754448474109962 else (if b < 5 then 5954907940895321749273629 else 5649613760424270872428245))) else (if b < 9 then (if b < 7 then 5538182606593491156188042 else (if b < 8 then 4179550693579745921270324 else 4966821477775388500335222)) else (if b < 10 then 3634569028864900269166782 else (if b < 11 then 6816909680798081542059649 else 3648263821904203874220596)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5047964217119977904769358 else (if b < 14 then 5118777248674170718670374 else 4188754006176050089101333)) else (if b < 16 then 5156839122741658623384498 else (if b < 17 then 5702516400129910725546098 else 6122029727449368064518599))) else (if b < 21 then (if b < 19 then 4888246494224054802044680 else (if b < 20 then 4986993834418596098571624 else 3840504617652520420617983)) else (if b < 23 then (if b < 22 then 5771794393341129719087291 else 4941993538291272105970534) else (if b < 24 then 6839635547835982604137204 else 3963241549047923476414423))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5357136295433332689591935 else (if b < 27 then 5886422091057430398614630 else 6618654118524454835446021)) else (if b < 29 then 5902337994908011080309514 else (if b < 30 then 6758042295394757176526681 else 4875064231622533319335391))) else (if b < 34 then (if b < 32 then 5303698893230104992837336 else (if b < 33 then 7047848581724789139000924 else 6402286369960374730304289)) else (if b < 35 then 5551225061309563335302907 else (if b < 36 then 5126064174925028952480878 else 5019054818423883471979526)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5467624850143631088363807 else (if b < 39 then 6024521236861840948409106 else 4915694885218815411254138)) else (if b < 41 then 5987161083807454099760389 else (if b < 42 then 5881361101560074492500463 else 5912904266196138451735926))) else (if b < 46 then (if b < 44 then 5549642449578149244631806 else (if b < 45 then 7103747519336756458217787 else 4726544650538453638319688)) else (if b < 48 then (if b < 47 then 6801881654503195476558145 else 6346706526577073148497820) else (if b < 49 then 4628664517808620455515196 else 3935467558022534535552394))))))

theorem alpha_row_74 : alphaRow 74 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 74 380000000000000000000000000 alphaValues74
  · intro b
    fin_cases b
    · exact alpha_part_74_0
    · exact alpha_part_74_1
    · exact alpha_part_74_2
    · exact alpha_part_74_3
    · exact alpha_part_74_4
    · exact alpha_part_74_5
    · exact alpha_part_74_6
    · exact alpha_part_74_7
    · exact alpha_part_74_8
    · exact alpha_part_74_9
    · exact alpha_part_74_10
    · exact alpha_part_74_11
    · exact alpha_part_74_12
    · exact alpha_part_74_13
    · exact alpha_part_74_14
    · exact alpha_part_74_15
    · exact alpha_part_74_16
    · exact alpha_part_74_17
    · exact alpha_part_74_18
    · exact alpha_part_74_19
    · exact alpha_part_74_20
    · exact alpha_part_74_21
    · exact alpha_part_74_22
    · exact alpha_part_74_23
    · exact alpha_part_74_24
    · exact alpha_part_74_25
    · exact alpha_part_74_26
    · exact alpha_part_74_27
    · exact alpha_part_74_28
    · exact alpha_part_74_29
    · exact alpha_part_74_30
    · exact alpha_part_74_31
    · exact alpha_part_74_32
    · exact alpha_part_74_33
    · exact alpha_part_74_34
    · exact alpha_part_74_35
    · exact alpha_part_74_36
    · exact alpha_part_74_37
    · exact alpha_part_74_38
    · exact alpha_part_74_39
    · exact alpha_part_74_40
    · exact alpha_part_74_41
    · exact alpha_part_74_42
    · exact alpha_part_74_43
    · exact alpha_part_74_44
    · exact alpha_part_74_45
    · exact alpha_part_74_46
    · exact alpha_part_74_47
    · exact alpha_part_74_48
    · exact alpha_part_74_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
