module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized35 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177080811799642490155535735 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_35 (col : Nat) : specialized35 col = jrNat 35 col := by
  rfl

def alphaSpecial35 (b : Nat) : Nat :=
  sumNat (fun j => (specialized35 (20*b+j) - if 35 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_35 (b : Nat) : alphaPart 35 b = alphaSpecial35 b := by
  unfold alphaPart alphaSpecial35
  simp only [specialized_correct_35]

theorem alpha_part_35_0 : alphaPart 35 0 = 6064120997788995286242252 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_1 : alphaPart 35 1 = 4804621829737246221828246 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_2 : alphaPart 35 2 = 5609055368651476917385306 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_3 : alphaPart 35 3 = 5165241391675570798713455 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_4 : alphaPart 35 4 = 6964145264846976894724955 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_5 : alphaPart 35 5 = 6524708609096641101684309 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_6 : alphaPart 35 6 = 5672660229615785584007252 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_7 : alphaPart 35 7 = 5078864424048743880273194 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_8 : alphaPart 35 8 = 5082969763402915393805171 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_9 : alphaPart 35 9 = 4547047129126109501923479 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_10 : alphaPart 35 10 = 3760390436319018310283535 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_11 : alphaPart 35 11 = 4291121401998965186799056 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_12 : alphaPart 35 12 = 6830252990743233611686402 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_13 : alphaPart 35 13 = 6267986318960093042401432 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_14 : alphaPart 35 14 = 4068325656911594345878407 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_15 : alphaPart 35 15 = 4474306568448089336432692 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_16 : alphaPart 35 16 = 6150317576698455151688049 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_17 : alphaPart 35 17 = 6081758270100372610022641 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_18 : alphaPart 35 18 = 8283459286611359055706938 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_19 : alphaPart 35 19 = 7061423380716028367555244 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_20 : alphaPart 35 20 = 5866590459741014991099153 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_21 : alphaPart 35 21 = 4648085972584329420301700 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_22 : alphaPart 35 22 = 5782027955963193390253460 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_23 : alphaPart 35 23 = 5881504059200870436699811 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_24 : alphaPart 35 24 = 5902468281536003602656661 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_25 : alphaPart 35 25 = 5077195134079466565344287 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_26 : alphaPart 35 26 = 6073371531101446967248115 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_27 : alphaPart 35 27 = 6649549325384349464022954 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_28 : alphaPart 35 28 = 4297211271547408297253804 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_29 : alphaPart 35 29 = 6539079459783344887656480 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_30 : alphaPart 35 30 = 6422154855255022897219356 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_31 : alphaPart 35 31 = 4750010729194785121025675 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_32 : alphaPart 35 32 = 6207367960153534427681163 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_33 : alphaPart 35 33 = 6370745454246097297723374 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_34 : alphaPart 35 34 = 6327641784256317852400141 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_35 : alphaPart 35 35 = 5907404665255893631631229 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_36 : alphaPart 35 36 = 4122906973513648074504521 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_37 : alphaPart 35 37 = 7244491212235170839565912 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_38 : alphaPart 35 38 = 6270338171829705265107791 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_39 : alphaPart 35 39 = 6153091604744738328648779 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_40 : alphaPart 35 40 = 6382614548658259137940080 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_41 : alphaPart 35 41 = 4333202402298109874558715 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_42 : alphaPart 35 42 = 5546890650411550531025828 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_43 : alphaPart 35 43 = 5714183133323302373668587 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_44 : alphaPart 35 44 = 5545623376395540155834801 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_45 : alphaPart 35 45 = 5252319253159542309692520 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_46 : alphaPart 35 46 = 5106707459705144581288243 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_47 : alphaPart 35 47 = 5981319940205573018243399 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_48 : alphaPart 35 48 = 7048319071677119181086466 := by
  rw [alpha_special_eq_35]
  decide +kernel
theorem alpha_part_35_49 : alphaPart 35 49 = 6711405445714822481429635 := by
  rw [alpha_special_eq_35]
  decide +kernel

def alphaValues35 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6064120997788995286242252 else (if b < 2 then 4804621829737246221828246 else 5609055368651476917385306)) else (if b < 4 then 5165241391675570798713455 else (if b < 5 then 6964145264846976894724955 else 6524708609096641101684309))) else (if b < 9 then (if b < 7 then 5672660229615785584007252 else (if b < 8 then 5078864424048743880273194 else 5082969763402915393805171)) else (if b < 10 then 4547047129126109501923479 else (if b < 11 then 3760390436319018310283535 else 4291121401998965186799056)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6830252990743233611686402 else (if b < 14 then 6267986318960093042401432 else 4068325656911594345878407)) else (if b < 16 then 4474306568448089336432692 else (if b < 17 then 6150317576698455151688049 else 6081758270100372610022641))) else (if b < 21 then (if b < 19 then 8283459286611359055706938 else (if b < 20 then 7061423380716028367555244 else 5866590459741014991099153)) else (if b < 23 then (if b < 22 then 4648085972584329420301700 else 5782027955963193390253460) else (if b < 24 then 5881504059200870436699811 else 5902468281536003602656661))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5077195134079466565344287 else (if b < 27 then 6073371531101446967248115 else 6649549325384349464022954)) else (if b < 29 then 4297211271547408297253804 else (if b < 30 then 6539079459783344887656480 else 6422154855255022897219356))) else (if b < 34 then (if b < 32 then 4750010729194785121025675 else (if b < 33 then 6207367960153534427681163 else 6370745454246097297723374)) else (if b < 35 then 6327641784256317852400141 else (if b < 36 then 5907404665255893631631229 else 4122906973513648074504521)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7244491212235170839565912 else (if b < 39 then 6270338171829705265107791 else 6153091604744738328648779)) else (if b < 41 then 6382614548658259137940080 else (if b < 42 then 4333202402298109874558715 else 5546890650411550531025828))) else (if b < 46 then (if b < 44 then 5714183133323302373668587 else (if b < 45 then 5545623376395540155834801 else 5252319253159542309692520)) else (if b < 48 then (if b < 47 then 5106707459705144581288243 else 5981319940205573018243399) else (if b < 49 then 7048319071677119181086466 else 6711405445714822481429635))))))

theorem alpha_row_35 : alphaRow 35 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 35 380000000000000000000000000 alphaValues35
  · intro b
    fin_cases b
    · exact alpha_part_35_0
    · exact alpha_part_35_1
    · exact alpha_part_35_2
    · exact alpha_part_35_3
    · exact alpha_part_35_4
    · exact alpha_part_35_5
    · exact alpha_part_35_6
    · exact alpha_part_35_7
    · exact alpha_part_35_8
    · exact alpha_part_35_9
    · exact alpha_part_35_10
    · exact alpha_part_35_11
    · exact alpha_part_35_12
    · exact alpha_part_35_13
    · exact alpha_part_35_14
    · exact alpha_part_35_15
    · exact alpha_part_35_16
    · exact alpha_part_35_17
    · exact alpha_part_35_18
    · exact alpha_part_35_19
    · exact alpha_part_35_20
    · exact alpha_part_35_21
    · exact alpha_part_35_22
    · exact alpha_part_35_23
    · exact alpha_part_35_24
    · exact alpha_part_35_25
    · exact alpha_part_35_26
    · exact alpha_part_35_27
    · exact alpha_part_35_28
    · exact alpha_part_35_29
    · exact alpha_part_35_30
    · exact alpha_part_35_31
    · exact alpha_part_35_32
    · exact alpha_part_35_33
    · exact alpha_part_35_34
    · exact alpha_part_35_35
    · exact alpha_part_35_36
    · exact alpha_part_35_37
    · exact alpha_part_35_38
    · exact alpha_part_35_39
    · exact alpha_part_35_40
    · exact alpha_part_35_41
    · exact alpha_part_35_42
    · exact alpha_part_35_43
    · exact alpha_part_35_44
    · exact alpha_part_35_45
    · exact alpha_part_35_46
    · exact alpha_part_35_47
    · exact alpha_part_35_48
    · exact alpha_part_35_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
