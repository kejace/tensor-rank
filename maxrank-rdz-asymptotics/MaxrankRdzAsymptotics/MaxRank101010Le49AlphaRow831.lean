module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized831 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176721529251747842908189705 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_831 (col : Nat) : specialized831 col = jrNat 831 col := by
  rfl

def alphaSpecial831 (b : Nat) : Nat :=
  sumNat (fun j => (specialized831 (20*b+j) - if 831 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_831 (b : Nat) : alphaPart 831 b = alphaSpecial831 b := by
  unfold alphaPart alphaSpecial831
  simp only [specialized_correct_831]

theorem alpha_part_831_0 : alphaPart 831 0 = 5547122062060105220302306 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_1 : alphaPart 831 1 = 5940189590563412811424486 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_2 : alphaPart 831 2 = 7264827390852788007465112 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_3 : alphaPart 831 3 = 4633809478760565128080224 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_4 : alphaPart 831 4 = 7030130072533330257810066 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_5 : alphaPart 831 5 = 7074426476279107452577348 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_6 : alphaPart 831 6 = 5613325446117674025715293 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_7 : alphaPart 831 7 = 7344604306963804408417319 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_8 : alphaPart 831 8 = 6567966659246157582395899 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_9 : alphaPart 831 9 = 9119258825723368569319070 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_10 : alphaPart 831 10 = 6704173606541894623029696 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_11 : alphaPart 831 11 = 4395172864014221791011653 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_12 : alphaPart 831 12 = 6804695242067380398836125 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_13 : alphaPart 831 13 = 6185727612536006580380803 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_14 : alphaPart 831 14 = 6300836716387407881669819 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_15 : alphaPart 831 15 = 5108128633091275212920803 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_16 : alphaPart 831 16 = 5776647431915371761484038 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_17 : alphaPart 831 17 = 5390477400173496798067578 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_18 : alphaPart 831 18 = 4350558084584589106123981 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_19 : alphaPart 831 19 = 5840946358245970172503113 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_20 : alphaPart 831 20 = 5874827139423061997261724 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_21 : alphaPart 831 21 = 4473660221236183877390169 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_22 : alphaPart 831 22 = 5687948822024252030026287 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_23 : alphaPart 831 23 = 5341709710277433944318932 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_24 : alphaPart 831 24 = 6522818166272778609773098 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_25 : alphaPart 831 25 = 8750777361547616599477677 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_26 : alphaPart 831 26 = 5412892826360940882662440 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_27 : alphaPart 831 27 = 5122661277151994388113993 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_28 : alphaPart 831 28 = 5440835723040440309730228 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_29 : alphaPart 831 29 = 6044164775621044155071400 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_30 : alphaPart 831 30 = 4034171715775421887065664 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_31 : alphaPart 831 31 = 9058751031444181269029397 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_32 : alphaPart 831 32 = 5756216677133464339849701 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_33 : alphaPart 831 33 = 6315132411232504868047314 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_34 : alphaPart 831 34 = 5759279106158329369692264 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_35 : alphaPart 831 35 = 7481207303692764788348070 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_36 : alphaPart 831 36 = 5673822784632102591956176 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_37 : alphaPart 831 37 = 8772826029571054411765358 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_38 : alphaPart 831 38 = 6991353124561516815200440 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_39 : alphaPart 831 39 = 7115765885212796004876399 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_40 : alphaPart 831 40 = 5269482890367161502915303 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_41 : alphaPart 831 41 = 4938466428829945535783425 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_42 : alphaPart 831 42 = 5835285058075285288483173 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_43 : alphaPart 831 43 = 6277466708973140750056772 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_44 : alphaPart 831 44 = 6046200902170670765790538 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_45 : alphaPart 831 45 = 6304438462611867866396149 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_46 : alphaPart 831 46 = 7159985156040791453544087 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_47 : alphaPart 831 47 = 6596808948284461267895591 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_48 : alphaPart 831 48 = 7595724572053634852242351 := by
  rw [alpha_special_eq_831]
  decide +kernel
theorem alpha_part_831_49 : alphaPart 831 49 = 5675411041375601384817726 := by
  rw [alpha_special_eq_831]
  decide +kernel

def alphaValues831 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5547122062060105220302306 else (if b < 2 then 5940189590563412811424486 else 7264827390852788007465112)) else (if b < 4 then 4633809478760565128080224 else (if b < 5 then 7030130072533330257810066 else 7074426476279107452577348))) else (if b < 9 then (if b < 7 then 5613325446117674025715293 else (if b < 8 then 7344604306963804408417319 else 6567966659246157582395899)) else (if b < 10 then 9119258825723368569319070 else (if b < 11 then 6704173606541894623029696 else 4395172864014221791011653)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6804695242067380398836125 else (if b < 14 then 6185727612536006580380803 else 6300836716387407881669819)) else (if b < 16 then 5108128633091275212920803 else (if b < 17 then 5776647431915371761484038 else 5390477400173496798067578))) else (if b < 21 then (if b < 19 then 4350558084584589106123981 else (if b < 20 then 5840946358245970172503113 else 5874827139423061997261724)) else (if b < 23 then (if b < 22 then 4473660221236183877390169 else 5687948822024252030026287) else (if b < 24 then 5341709710277433944318932 else 6522818166272778609773098))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8750777361547616599477677 else (if b < 27 then 5412892826360940882662440 else 5122661277151994388113993)) else (if b < 29 then 5440835723040440309730228 else (if b < 30 then 6044164775621044155071400 else 4034171715775421887065664))) else (if b < 34 then (if b < 32 then 9058751031444181269029397 else (if b < 33 then 5756216677133464339849701 else 6315132411232504868047314)) else (if b < 35 then 5759279106158329369692264 else (if b < 36 then 7481207303692764788348070 else 5673822784632102591956176)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8772826029571054411765358 else (if b < 39 then 6991353124561516815200440 else 7115765885212796004876399)) else (if b < 41 then 5269482890367161502915303 else (if b < 42 then 4938466428829945535783425 else 5835285058075285288483173))) else (if b < 46 then (if b < 44 then 6277466708973140750056772 else (if b < 45 then 6046200902170670765790538 else 6304438462611867866396149)) else (if b < 48 then (if b < 47 then 7159985156040791453544087 else 6596808948284461267895591) else (if b < 49 then 7595724572053634852242351 else 5675411041375601384817726))))))

theorem alpha_row_831 : alphaRow 831 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 831 380000000000000000000000000 alphaValues831
  · intro b
    fin_cases b
    · exact alpha_part_831_0
    · exact alpha_part_831_1
    · exact alpha_part_831_2
    · exact alpha_part_831_3
    · exact alpha_part_831_4
    · exact alpha_part_831_5
    · exact alpha_part_831_6
    · exact alpha_part_831_7
    · exact alpha_part_831_8
    · exact alpha_part_831_9
    · exact alpha_part_831_10
    · exact alpha_part_831_11
    · exact alpha_part_831_12
    · exact alpha_part_831_13
    · exact alpha_part_831_14
    · exact alpha_part_831_15
    · exact alpha_part_831_16
    · exact alpha_part_831_17
    · exact alpha_part_831_18
    · exact alpha_part_831_19
    · exact alpha_part_831_20
    · exact alpha_part_831_21
    · exact alpha_part_831_22
    · exact alpha_part_831_23
    · exact alpha_part_831_24
    · exact alpha_part_831_25
    · exact alpha_part_831_26
    · exact alpha_part_831_27
    · exact alpha_part_831_28
    · exact alpha_part_831_29
    · exact alpha_part_831_30
    · exact alpha_part_831_31
    · exact alpha_part_831_32
    · exact alpha_part_831_33
    · exact alpha_part_831_34
    · exact alpha_part_831_35
    · exact alpha_part_831_36
    · exact alpha_part_831_37
    · exact alpha_part_831_38
    · exact alpha_part_831_39
    · exact alpha_part_831_40
    · exact alpha_part_831_41
    · exact alpha_part_831_42
    · exact alpha_part_831_43
    · exact alpha_part_831_44
    · exact alpha_part_831_45
    · exact alpha_part_831_46
    · exact alpha_part_831_47
    · exact alpha_part_831_48
    · exact alpha_part_831_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
