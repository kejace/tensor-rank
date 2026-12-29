module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized71 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1318397616000483124067068 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r981 col / rDen col % 65536))) + (1241000498206238310786436 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r991 col / rDen col % 65536))) + (1048031339118828237240787 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1001 col / rDen col % 65536))) + (936322057886863486482327 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1011 col / rDen col % 65536))) + (1466124516897920249979724 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1021 col / rDen col % 65536))) + (1223636323286830811175742 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1031 col / rDen col % 65536))) + (1272840407041326761794886 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1041 col / rDen col % 65536))) + (1214689037943250642297504 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1051 col / rDen col % 65536))) + (1112109030839984521908582 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1061 col / rDen col % 65536))) + (1198625190378117841203158 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1071 col / rDen col % 65536))) + (1236952436559212686775711 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1081 col / rDen col % 65536))) + (1188025503820517388899076 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1091 col / rDen col % 65536))) + (781407954476778304230321 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1101 col / rDen col % 65536))) + (1195766626576431393148137 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1111 col / rDen col % 65536))) + (1213789275533596693121308 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1121 col / rDen col % 65536))) + (1233449100695598436944420 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1131 col / rDen col % 65536))) + (1043734448549073765530026 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1141 col / rDen col % 65536))) + (788065052078467850167732 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1151 col / rDen col % 65536))) + (1265796252780460831909620 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1161 col / rDen col % 65536))) + (1121963242229962508659376 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1171 col / rDen col % 65536))) + (1238239514717218140476338 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1181 col / rDen col % 65536))) + (1198781322441077617124448 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1191 col / rDen col % 65536))) + (1119093923861657184967414 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1201 col / rDen col % 65536))) + (1246229730209044287701116 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1211 col / rDen col % 65536))) + (1052320899470405342512711 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1221 col / rDen col % 65536))) + (1205702082318228086631271 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1231 col / rDen col % 65536))) + (1215756999299816555002768 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1241 col / rDen col % 65536))) + (1203639053904767595611178 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1251 col / rDen col % 65536))) + (1208113924122506286840109 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1261 col / rDen col % 65536))) + (1184646534475169625913036 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1271 col / rDen col % 65536))) + (1158452382013201851152600 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1281 col / rDen col % 65536))) + (1194858481718248598233568 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1291 col / rDen col % 65536))) + (1253335609962494029817605 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1301 col / rDen col % 65536))) + (954227365183966032531880 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1311 col / rDen col % 65536))) + (1093713868387815857085670 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1321 col / rDen col % 65536))) + (1211506141311099032314168 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1331 col / rDen col % 65536))) + (1259092138537359763197302 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1341 col / rDen col % 65536))) + (1173174133645160330744614 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1351 col / rDen col % 65536))) + (1210849995050310360804076 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1361 col / rDen col % 65536))) + (1203883520958514752995992 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1371 col / rDen col % 65536))) + (1301418276979889982373477 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1381 col / rDen col % 65536))) + (1191258406381979035543564 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1391 col / rDen col % 65536))) + (1187488859529770819093913 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1401 col / rDen col % 65536))) + (1323410265254259629189986 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1411 col / rDen col % 65536))) + (1378189378413190552023916 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1421 col / rDen col % 65536))) + (1193295145993397149092919 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1431 col / rDen col % 65536))) + (1208239123696839653192491 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1441 col / rDen col % 65536))) + (1195035942951607351888800 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1451 col / rDen col % 65536))) + (1144481563169500914673004 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176826610858262639643729617 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_71 (col : Nat) : specialized71 col = jrNat 71 col := by
  rfl

def alphaSpecial71 (b : Nat) : Nat :=
  sumNat (fun j => (specialized71 (20*b+j) - if 71 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_71 (b : Nat) : alphaPart 71 b = alphaSpecial71 b := by
  unfold alphaPart alphaSpecial71
  simp only [specialized_correct_71]

theorem alpha_part_71_0 : alphaPart 71 0 = 6226412736404608066094915 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_1 : alphaPart 71 1 = 7474444407768553460388462 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_2 : alphaPart 71 2 = 10312910108286462210770405 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_3 : alphaPart 71 3 = 6696607154264170550787025 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_4 : alphaPart 71 4 = 6717869582357465049077217 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_5 : alphaPart 71 5 = 7070452873066942379365822 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_6 : alphaPart 71 6 = 7336008122273647529192376 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_7 : alphaPart 71 7 = 6400446631221089429414341 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_8 : alphaPart 71 8 = 6745371928818113898835493 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_9 : alphaPart 71 9 = 5018429341232828488080533 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_10 : alphaPart 71 10 = 5888868920177627129142300 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_11 : alphaPart 71 11 = 7553511791226419028390578 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_12 : alphaPart 71 12 = 4652278975379123992007030 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_13 : alphaPart 71 13 = 6512161631211052525747800 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_14 : alphaPart 71 14 = 5253360610489301357766200 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_15 : alphaPart 71 15 = 7052876409796260952059321 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_16 : alphaPart 71 16 = 6264968002281224457583611 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_17 : alphaPart 71 17 = 8826192439112739159524543 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_18 : alphaPart 71 18 = 6182236209923772300684310 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_19 : alphaPart 71 19 = 5280172400580091386488395 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_20 : alphaPart 71 20 = 6193895757793886990287266 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_21 : alphaPart 71 21 = 7261186269784820879814429 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_22 : alphaPart 71 22 = 6365377431684988796411009 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_23 : alphaPart 71 23 = 5586373165077516364178726 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_24 : alphaPart 71 24 = 5250514518389007803393513 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_25 : alphaPart 71 25 = 7530774907585141194640799 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_26 : alphaPart 71 26 = 6295902440583442625202921 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_27 : alphaPart 71 27 = 7985175992459607120845690 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_28 : alphaPart 71 28 = 6656774148999330557350211 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_29 : alphaPart 71 29 = 7066752311539805826173941 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_30 : alphaPart 71 30 = 7930331542032169273884556 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_31 : alphaPart 71 31 = 7344710911578026417271178 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_32 : alphaPart 71 32 = 7984119824934768940286089 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_33 : alphaPart 71 33 = 5351418779577540628408068 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_34 : alphaPart 71 34 = 5555625430610515316830008 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_35 : alphaPart 71 35 = 7335682753652268735422926 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_36 : alphaPart 71 36 = 8077259449790070953724426 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_37 : alphaPart 71 37 = 5331924300888426023685819 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_38 : alphaPart 71 38 = 6187920089073594533667026 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_39 : alphaPart 71 39 = 5109859964959123078833178 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_40 : alphaPart 71 40 = 6946119002268311413662098 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_41 : alphaPart 71 41 = 6443962988647887154336664 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_42 : alphaPart 71 42 = 5486728946108803945325451 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_43 : alphaPart 71 43 = 7400287286646179881725807 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_44 : alphaPart 71 44 = 7004818145779187100852393 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_45 : alphaPart 71 45 = 5049396163594526000351031 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_46 : alphaPart 71 46 = 7543818427953496220492663 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_47 : alphaPart 71 47 = 7916296537347669493720436 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_48 : alphaPart 71 48 = 5936136360891854014120978 := by
  rw [alpha_special_eq_71]
  decide +kernel
theorem alpha_part_71_49 : alphaPart 71 49 = 5901480321655587593412199 := by
  rw [alpha_special_eq_71]
  decide +kernel

def alphaValues71 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6226412736404608066094915 else (if b < 2 then 7474444407768553460388462 else 10312910108286462210770405)) else (if b < 4 then 6696607154264170550787025 else (if b < 5 then 6717869582357465049077217 else 7070452873066942379365822))) else (if b < 9 then (if b < 7 then 7336008122273647529192376 else (if b < 8 then 6400446631221089429414341 else 6745371928818113898835493)) else (if b < 10 then 5018429341232828488080533 else (if b < 11 then 5888868920177627129142300 else 7553511791226419028390578)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4652278975379123992007030 else (if b < 14 then 6512161631211052525747800 else 5253360610489301357766200)) else (if b < 16 then 7052876409796260952059321 else (if b < 17 then 6264968002281224457583611 else 8826192439112739159524543))) else (if b < 21 then (if b < 19 then 6182236209923772300684310 else (if b < 20 then 5280172400580091386488395 else 6193895757793886990287266)) else (if b < 23 then (if b < 22 then 7261186269784820879814429 else 6365377431684988796411009) else (if b < 24 then 5586373165077516364178726 else 5250514518389007803393513))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7530774907585141194640799 else (if b < 27 then 6295902440583442625202921 else 7985175992459607120845690)) else (if b < 29 then 6656774148999330557350211 else (if b < 30 then 7066752311539805826173941 else 7930331542032169273884556))) else (if b < 34 then (if b < 32 then 7344710911578026417271178 else (if b < 33 then 7984119824934768940286089 else 5351418779577540628408068)) else (if b < 35 then 5555625430610515316830008 else (if b < 36 then 7335682753652268735422926 else 8077259449790070953724426)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5331924300888426023685819 else (if b < 39 then 6187920089073594533667026 else 5109859964959123078833178)) else (if b < 41 then 6946119002268311413662098 else (if b < 42 then 6443962988647887154336664 else 5486728946108803945325451))) else (if b < 46 then (if b < 44 then 7400287286646179881725807 else (if b < 45 then 7004818145779187100852393 else 5049396163594526000351031)) else (if b < 48 then (if b < 47 then 7543818427953496220492663 else 7916296537347669493720436) else (if b < 49 then 5936136360891854014120978 else 5901480321655587593412199))))))

theorem alpha_row_71 : alphaRow 71 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 71 380000000000000000000000000 alphaValues71
  · intro b
    fin_cases b
    · exact alpha_part_71_0
    · exact alpha_part_71_1
    · exact alpha_part_71_2
    · exact alpha_part_71_3
    · exact alpha_part_71_4
    · exact alpha_part_71_5
    · exact alpha_part_71_6
    · exact alpha_part_71_7
    · exact alpha_part_71_8
    · exact alpha_part_71_9
    · exact alpha_part_71_10
    · exact alpha_part_71_11
    · exact alpha_part_71_12
    · exact alpha_part_71_13
    · exact alpha_part_71_14
    · exact alpha_part_71_15
    · exact alpha_part_71_16
    · exact alpha_part_71_17
    · exact alpha_part_71_18
    · exact alpha_part_71_19
    · exact alpha_part_71_20
    · exact alpha_part_71_21
    · exact alpha_part_71_22
    · exact alpha_part_71_23
    · exact alpha_part_71_24
    · exact alpha_part_71_25
    · exact alpha_part_71_26
    · exact alpha_part_71_27
    · exact alpha_part_71_28
    · exact alpha_part_71_29
    · exact alpha_part_71_30
    · exact alpha_part_71_31
    · exact alpha_part_71_32
    · exact alpha_part_71_33
    · exact alpha_part_71_34
    · exact alpha_part_71_35
    · exact alpha_part_71_36
    · exact alpha_part_71_37
    · exact alpha_part_71_38
    · exact alpha_part_71_39
    · exact alpha_part_71_40
    · exact alpha_part_71_41
    · exact alpha_part_71_42
    · exact alpha_part_71_43
    · exact alpha_part_71_44
    · exact alpha_part_71_45
    · exact alpha_part_71_46
    · exact alpha_part_71_47
    · exact alpha_part_71_48
    · exact alpha_part_71_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
