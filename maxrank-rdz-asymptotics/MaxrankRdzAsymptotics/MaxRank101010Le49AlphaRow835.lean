module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized835 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178117656443667528290770543 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_835 (col : Nat) : specialized835 col = jrNat 835 col := by
  rfl

def alphaSpecial835 (b : Nat) : Nat :=
  sumNat (fun j => (specialized835 (20*b+j) - if 835 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_835 (b : Nat) : alphaPart 835 b = alphaSpecial835 b := by
  unfold alphaPart alphaSpecial835
  simp only [specialized_correct_835]

theorem alpha_part_835_0 : alphaPart 835 0 = 7277458265335364480177306 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_1 : alphaPart 835 1 = 5155243430871347928567076 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_2 : alphaPart 835 2 = 6642282269303115741662444 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_3 : alphaPart 835 3 = 3979131000892024735836967 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_4 : alphaPart 835 4 = 5821424733677193924136589 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_5 : alphaPart 835 5 = 5524144910273347773969513 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_6 : alphaPart 835 6 = 6288564715070239116716633 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_7 : alphaPart 835 7 = 5275604043834501526409246 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_8 : alphaPart 835 8 = 5055803195821144747078841 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_9 : alphaPart 835 9 = 7243503049056429216365692 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_10 : alphaPart 835 10 = 6268102645666440568073748 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_11 : alphaPart 835 11 = 7062207739125455762277984 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_12 : alphaPart 835 12 = 5768788140830505665895030 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_13 : alphaPart 835 13 = 4676529185455817611235439 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_14 : alphaPart 835 14 = 4723484523911317179138618 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_15 : alphaPart 835 15 = 7497880719136289255227222 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_16 : alphaPart 835 16 = 5914020336586121942049703 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_17 : alphaPart 835 17 = 5589652522780859961018233 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_18 : alphaPart 835 18 = 5505173385196429977752224 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_19 : alphaPart 835 19 = 4220138006429574628691625 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_20 : alphaPart 835 20 = 6427271052696810625568616 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_21 : alphaPart 835 21 = 5257819897136187812143986 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_22 : alphaPart 835 22 = 6537105105196111466769519 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_23 : alphaPart 835 23 = 5533182426042997368368015 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_24 : alphaPart 835 24 = 4702786119612445668795037 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_25 : alphaPart 835 25 = 5792564739794599284673955 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_26 : alphaPart 835 26 = 7022082191587424710314581 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_27 : alphaPart 835 27 = 5955622207776491962739479 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_28 : alphaPart 835 28 = 6277128518414624302466296 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_29 : alphaPart 835 29 = 5013520754167801157748237 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_30 : alphaPart 835 30 = 5610516032147476369954035 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_31 : alphaPart 835 31 = 5271425949172706455495794 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_32 : alphaPart 835 32 = 8116353296192873328083733 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_33 : alphaPart 835 33 = 8492716538421570785244635 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_34 : alphaPart 835 34 = 7631162136414633909043013 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_35 : alphaPart 835 35 = 4011492606898535508757335 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_36 : alphaPart 835 36 = 5945356587325845541627842 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_37 : alphaPart 835 37 = 5230488914643481983348512 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_38 : alphaPart 835 38 = 4766486353332942866561718 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_39 : alphaPart 835 39 = 6358414417802331796493650 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_40 : alphaPart 835 40 = 5856666575287176758634480 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_41 : alphaPart 835 41 = 7628606338775261823136053 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_42 : alphaPart 835 42 = 5713682636740148307672579 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_43 : alphaPart 835 43 = 6464093285243266878952186 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_44 : alphaPart 835 44 = 5711277248655902277214394 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_45 : alphaPart 835 45 = 5958741951512582510853330 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_46 : alphaPart 835 46 = 5575950699072213867353843 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_47 : alphaPart 835 47 = 5775235177343015700585830 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_48 : alphaPart 835 48 = 3883179345549197372847401 := by
  rw [alpha_special_eq_835]
  decide +kernel
theorem alpha_part_835_49 : alphaPart 835 49 = 5027473121743607447764043 := by
  rw [alpha_special_eq_835]
  decide +kernel

def alphaValues835 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7277458265335364480177306 else (if b < 2 then 5155243430871347928567076 else 6642282269303115741662444)) else (if b < 4 then 3979131000892024735836967 else (if b < 5 then 5821424733677193924136589 else 5524144910273347773969513))) else (if b < 9 then (if b < 7 then 6288564715070239116716633 else (if b < 8 then 5275604043834501526409246 else 5055803195821144747078841)) else (if b < 10 then 7243503049056429216365692 else (if b < 11 then 6268102645666440568073748 else 7062207739125455762277984)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5768788140830505665895030 else (if b < 14 then 4676529185455817611235439 else 4723484523911317179138618)) else (if b < 16 then 7497880719136289255227222 else (if b < 17 then 5914020336586121942049703 else 5589652522780859961018233))) else (if b < 21 then (if b < 19 then 5505173385196429977752224 else (if b < 20 then 4220138006429574628691625 else 6427271052696810625568616)) else (if b < 23 then (if b < 22 then 5257819897136187812143986 else 6537105105196111466769519) else (if b < 24 then 5533182426042997368368015 else 4702786119612445668795037))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5792564739794599284673955 else (if b < 27 then 7022082191587424710314581 else 5955622207776491962739479)) else (if b < 29 then 6277128518414624302466296 else (if b < 30 then 5013520754167801157748237 else 5610516032147476369954035))) else (if b < 34 then (if b < 32 then 5271425949172706455495794 else (if b < 33 then 8116353296192873328083733 else 8492716538421570785244635)) else (if b < 35 then 7631162136414633909043013 else (if b < 36 then 4011492606898535508757335 else 5945356587325845541627842)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5230488914643481983348512 else (if b < 39 then 4766486353332942866561718 else 6358414417802331796493650)) else (if b < 41 then 5856666575287176758634480 else (if b < 42 then 7628606338775261823136053 else 5713682636740148307672579))) else (if b < 46 then (if b < 44 then 6464093285243266878952186 else (if b < 45 then 5711277248655902277214394 else 5958741951512582510853330)) else (if b < 48 then (if b < 47 then 5575950699072213867353843 else 5775235177343015700585830) else (if b < 49 then 3883179345549197372847401 else 5027473121743607447764043))))))

theorem alpha_row_835 : alphaRow 835 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 835 380000000000000000000000000 alphaValues835
  · intro b
    fin_cases b
    · exact alpha_part_835_0
    · exact alpha_part_835_1
    · exact alpha_part_835_2
    · exact alpha_part_835_3
    · exact alpha_part_835_4
    · exact alpha_part_835_5
    · exact alpha_part_835_6
    · exact alpha_part_835_7
    · exact alpha_part_835_8
    · exact alpha_part_835_9
    · exact alpha_part_835_10
    · exact alpha_part_835_11
    · exact alpha_part_835_12
    · exact alpha_part_835_13
    · exact alpha_part_835_14
    · exact alpha_part_835_15
    · exact alpha_part_835_16
    · exact alpha_part_835_17
    · exact alpha_part_835_18
    · exact alpha_part_835_19
    · exact alpha_part_835_20
    · exact alpha_part_835_21
    · exact alpha_part_835_22
    · exact alpha_part_835_23
    · exact alpha_part_835_24
    · exact alpha_part_835_25
    · exact alpha_part_835_26
    · exact alpha_part_835_27
    · exact alpha_part_835_28
    · exact alpha_part_835_29
    · exact alpha_part_835_30
    · exact alpha_part_835_31
    · exact alpha_part_835_32
    · exact alpha_part_835_33
    · exact alpha_part_835_34
    · exact alpha_part_835_35
    · exact alpha_part_835_36
    · exact alpha_part_835_37
    · exact alpha_part_835_38
    · exact alpha_part_835_39
    · exact alpha_part_835_40
    · exact alpha_part_835_41
    · exact alpha_part_835_42
    · exact alpha_part_835_43
    · exact alpha_part_835_44
    · exact alpha_part_835_45
    · exact alpha_part_835_46
    · exact alpha_part_835_47
    · exact alpha_part_835_48
    · exact alpha_part_835_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
