module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized31 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176966560719073512498359563 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_31 (col : Nat) : specialized31 col = jrNat 31 col := by
  rfl

def alphaSpecial31 (b : Nat) : Nat :=
  sumNat (fun j => (specialized31 (20*b+j) - if 31 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_31 (b : Nat) : alphaPart 31 b = alphaSpecial31 b := by
  unfold alphaPart alphaSpecial31
  simp only [specialized_correct_31]

theorem alpha_part_31_0 : alphaPart 31 0 = 5165993532124615999278486 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_1 : alphaPart 31 1 = 5352437225491717002309220 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_2 : alphaPart 31 2 = 5305249692097922205180652 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_3 : alphaPart 31 3 = 5029425268701422332410795 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_4 : alphaPart 31 4 = 5012515410187566182227163 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_5 : alphaPart 31 5 = 6562546005850081825643716 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_6 : alphaPart 31 6 = 5516976323321190378225692 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_7 : alphaPart 31 7 = 4863855995123219763277302 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_8 : alphaPart 31 8 = 7026143432258121415199194 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_9 : alphaPart 31 9 = 5033766510180599626828502 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_10 : alphaPart 31 10 = 4944408879435853545910893 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_11 : alphaPart 31 11 = 5398271001911387753609168 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_12 : alphaPart 31 12 = 7194521147998317156339666 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_13 : alphaPart 31 13 = 6807484266210327195709392 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_14 : alphaPart 31 14 = 4980352401449153896001449 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_15 : alphaPart 31 15 = 4789833597474467444486643 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_16 : alphaPart 31 16 = 6062980269661406045177075 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_17 : alphaPart 31 17 = 7692221763771732683949664 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_18 : alphaPart 31 18 = 6475582476918203794052061 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_19 : alphaPart 31 19 = 6054982307998928387385478 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_20 : alphaPart 31 20 = 5170669040952594382804073 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_21 : alphaPart 31 21 = 5409702075652119108802944 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_22 : alphaPart 31 22 = 6599590836041806118210674 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_23 : alphaPart 31 23 = 5165463933589403580737832 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_24 : alphaPart 31 24 = 6290401119301839091321534 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_25 : alphaPart 31 25 = 5778687378673360765208712 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_26 : alphaPart 31 26 = 3637508532101519116316486 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_27 : alphaPart 31 27 = 4978691912190305946728724 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_28 : alphaPart 31 28 = 7103804465950044532830295 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_29 : alphaPart 31 29 = 7035850893722145633383613 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_30 : alphaPart 31 30 = 6283663736353923867048000 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_31 : alphaPart 31 31 = 5365065962765836338723265 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_32 : alphaPart 31 32 = 8434350596240358355833107 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_33 : alphaPart 31 33 = 6281401084547044829275756 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_34 : alphaPart 31 34 = 6523849739957206111398700 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_35 : alphaPart 31 35 = 5855629955068922472040542 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_36 : alphaPart 31 36 = 5430212682666796594684913 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_37 : alphaPart 31 37 = 5946151908244942759049883 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_38 : alphaPart 31 38 = 4869459758113004878937457 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_39 : alphaPart 31 39 = 4768773376950484968908601 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_40 : alphaPart 31 40 = 5847424967537278891748249 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_41 : alphaPart 31 41 = 5213249169996487573952977 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_42 : alphaPart 31 42 = 4329046310506435290558002 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_43 : alphaPart 31 43 = 6842714668402992209608365 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_44 : alphaPart 31 44 = 7001629627774763589487808 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_45 : alphaPart 31 45 = 7145131273466534423675778 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_46 : alphaPart 31 46 = 5895875989406535513406535 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_47 : alphaPart 31 47 = 7090542809870011617233487 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_48 : alphaPart 31 48 = 7189723878995953957005740 := by
  rw [alpha_special_eq_31]
  decide +kernel
theorem alpha_part_31_49 : alphaPart 31 49 = 6185315628444573513091746 := by
  rw [alpha_special_eq_31]
  decide +kernel

def alphaValues31 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5165993532124615999278486 else (if b < 2 then 5352437225491717002309220 else 5305249692097922205180652)) else (if b < 4 then 5029425268701422332410795 else (if b < 5 then 5012515410187566182227163 else 6562546005850081825643716))) else (if b < 9 then (if b < 7 then 5516976323321190378225692 else (if b < 8 then 4863855995123219763277302 else 7026143432258121415199194)) else (if b < 10 then 5033766510180599626828502 else (if b < 11 then 4944408879435853545910893 else 5398271001911387753609168)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7194521147998317156339666 else (if b < 14 then 6807484266210327195709392 else 4980352401449153896001449)) else (if b < 16 then 4789833597474467444486643 else (if b < 17 then 6062980269661406045177075 else 7692221763771732683949664))) else (if b < 21 then (if b < 19 then 6475582476918203794052061 else (if b < 20 then 6054982307998928387385478 else 5170669040952594382804073)) else (if b < 23 then (if b < 22 then 5409702075652119108802944 else 6599590836041806118210674) else (if b < 24 then 5165463933589403580737832 else 6290401119301839091321534))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5778687378673360765208712 else (if b < 27 then 3637508532101519116316486 else 4978691912190305946728724)) else (if b < 29 then 7103804465950044532830295 else (if b < 30 then 7035850893722145633383613 else 6283663736353923867048000))) else (if b < 34 then (if b < 32 then 5365065962765836338723265 else (if b < 33 then 8434350596240358355833107 else 6281401084547044829275756)) else (if b < 35 then 6523849739957206111398700 else (if b < 36 then 5855629955068922472040542 else 5430212682666796594684913)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5946151908244942759049883 else (if b < 39 then 4869459758113004878937457 else 4768773376950484968908601)) else (if b < 41 then 5847424967537278891748249 else (if b < 42 then 5213249169996487573952977 else 4329046310506435290558002))) else (if b < 46 then (if b < 44 then 6842714668402992209608365 else (if b < 45 then 7001629627774763589487808 else 7145131273466534423675778)) else (if b < 48 then (if b < 47 then 5895875989406535513406535 else 7090542809870011617233487) else (if b < 49 then 7189723878995953957005740 else 6185315628444573513091746))))))

theorem alpha_row_31 : alphaRow 31 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 31 380000000000000000000000000 alphaValues31
  · intro b
    fin_cases b
    · exact alpha_part_31_0
    · exact alpha_part_31_1
    · exact alpha_part_31_2
    · exact alpha_part_31_3
    · exact alpha_part_31_4
    · exact alpha_part_31_5
    · exact alpha_part_31_6
    · exact alpha_part_31_7
    · exact alpha_part_31_8
    · exact alpha_part_31_9
    · exact alpha_part_31_10
    · exact alpha_part_31_11
    · exact alpha_part_31_12
    · exact alpha_part_31_13
    · exact alpha_part_31_14
    · exact alpha_part_31_15
    · exact alpha_part_31_16
    · exact alpha_part_31_17
    · exact alpha_part_31_18
    · exact alpha_part_31_19
    · exact alpha_part_31_20
    · exact alpha_part_31_21
    · exact alpha_part_31_22
    · exact alpha_part_31_23
    · exact alpha_part_31_24
    · exact alpha_part_31_25
    · exact alpha_part_31_26
    · exact alpha_part_31_27
    · exact alpha_part_31_28
    · exact alpha_part_31_29
    · exact alpha_part_31_30
    · exact alpha_part_31_31
    · exact alpha_part_31_32
    · exact alpha_part_31_33
    · exact alpha_part_31_34
    · exact alpha_part_31_35
    · exact alpha_part_31_36
    · exact alpha_part_31_37
    · exact alpha_part_31_38
    · exact alpha_part_31_39
    · exact alpha_part_31_40
    · exact alpha_part_31_41
    · exact alpha_part_31_42
    · exact alpha_part_31_43
    · exact alpha_part_31_44
    · exact alpha_part_31_45
    · exact alpha_part_31_46
    · exact alpha_part_31_47
    · exact alpha_part_31_48
    · exact alpha_part_31_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
