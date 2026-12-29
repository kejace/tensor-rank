module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized885 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178760681149640103241711358 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_885 (col : Nat) : specialized885 col = jrNat 885 col := by
  rfl

def alphaSpecial885 (b : Nat) : Nat :=
  sumNat (fun j => (specialized885 (20*b+j) - if 885 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_885 (b : Nat) : alphaPart 885 b = alphaSpecial885 b := by
  unfold alphaPart alphaSpecial885
  simp only [specialized_correct_885]

theorem alpha_part_885_0 : alphaPart 885 0 = 6095107495152139990890778 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_1 : alphaPart 885 1 = 5223223828219878321617649 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_2 : alphaPart 885 2 = 7674184260210068573108166 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_3 : alphaPart 885 3 = 5646665182311410162501907 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_4 : alphaPart 885 4 = 5155393294843113937986008 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_5 : alphaPart 885 5 = 4870991798555793237189490 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_6 : alphaPart 885 6 = 7169125683553616799552485 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_7 : alphaPart 885 7 = 3415158655369208521441475 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_8 : alphaPart 885 8 = 5734483025870110448967330 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_9 : alphaPart 885 9 = 5306629250211748675911936 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_10 : alphaPart 885 10 = 4937861702932374063792420 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_11 : alphaPart 885 11 = 4123455181065199678181804 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_12 : alphaPart 885 12 = 6367342559473587008706807 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_13 : alphaPart 885 13 = 5403144444829815651718163 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_14 : alphaPart 885 14 = 5301340624870650641456471 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_15 : alphaPart 885 15 = 7719181331248050809010182 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_16 : alphaPart 885 16 = 4961565160189726212172620 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_17 : alphaPart 885 17 = 5872841786085824292062729 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_18 : alphaPart 885 18 = 5745769078126690606866393 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_19 : alphaPart 885 19 = 5537091985961537750257069 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_20 : alphaPart 885 20 = 5026575954528664948938527 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_21 : alphaPart 885 21 = 3940014891116615545752469 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_22 : alphaPart 885 22 = 3715559991681633719117095 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_23 : alphaPart 885 23 = 4876164113881159452059987 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_24 : alphaPart 885 24 = 5150778673898698341812274 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_25 : alphaPart 885 25 = 3669091283274262900725865 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_26 : alphaPart 885 26 = 5812729297982243695560340 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_27 : alphaPart 885 27 = 4001249492819658091759841 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_28 : alphaPart 885 28 = 5760258637946057958064191 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_29 : alphaPart 885 29 = 4916188753688039382575512 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_30 : alphaPart 885 30 = 4769757702691210742369959 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_31 : alphaPart 885 31 = 5094977977897949182949872 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_32 : alphaPart 885 32 = 5900811205077096683611891 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_33 : alphaPart 885 33 = 6022880798812394531006814 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_34 : alphaPart 885 34 = 4970218060907923955783278 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_35 : alphaPart 885 35 = 6077925979191838388870506 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_36 : alphaPart 885 36 = 4904686673456971977636445 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_37 : alphaPart 885 37 = 5336791709578223447809736 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_38 : alphaPart 885 38 = 4255633313571856937107058 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_39 : alphaPart 885 39 = 5928975180542863590462679 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_40 : alphaPart 885 40 = 5325846701415758731113799 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_41 : alphaPart 885 41 = 3256074837552861616434866 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_42 : alphaPart 885 42 = 6082521744542441568765309 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_43 : alphaPart 885 43 = 5076684415713340400053710 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_44 : alphaPart 885 44 = 3757272368311034808126500 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_45 : alphaPart 885 45 = 4790072994571418875475138 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_46 : alphaPart 885 46 = 4355275242263670151718592 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_47 : alphaPart 885 47 = 5161718190041400248110726 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_48 : alphaPart 885 48 = 6247754491666907790785387 := by
  rw [alpha_special_eq_885]
  decide +kernel
theorem alpha_part_885_49 : alphaPart 885 49 = 3735200572553225588206439 := by
  rw [alpha_special_eq_885]
  decide +kernel

def alphaValues885 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6095107495152139990890778 else (if b < 2 then 5223223828219878321617649 else 7674184260210068573108166)) else (if b < 4 then 5646665182311410162501907 else (if b < 5 then 5155393294843113937986008 else 4870991798555793237189490))) else (if b < 9 then (if b < 7 then 7169125683553616799552485 else (if b < 8 then 3415158655369208521441475 else 5734483025870110448967330)) else (if b < 10 then 5306629250211748675911936 else (if b < 11 then 4937861702932374063792420 else 4123455181065199678181804)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6367342559473587008706807 else (if b < 14 then 5403144444829815651718163 else 5301340624870650641456471)) else (if b < 16 then 7719181331248050809010182 else (if b < 17 then 4961565160189726212172620 else 5872841786085824292062729))) else (if b < 21 then (if b < 19 then 5745769078126690606866393 else (if b < 20 then 5537091985961537750257069 else 5026575954528664948938527)) else (if b < 23 then (if b < 22 then 3940014891116615545752469 else 3715559991681633719117095) else (if b < 24 then 4876164113881159452059987 else 5150778673898698341812274))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3669091283274262900725865 else (if b < 27 then 5812729297982243695560340 else 4001249492819658091759841)) else (if b < 29 then 5760258637946057958064191 else (if b < 30 then 4916188753688039382575512 else 4769757702691210742369959))) else (if b < 34 then (if b < 32 then 5094977977897949182949872 else (if b < 33 then 5900811205077096683611891 else 6022880798812394531006814)) else (if b < 35 then 4970218060907923955783278 else (if b < 36 then 6077925979191838388870506 else 4904686673456971977636445)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5336791709578223447809736 else (if b < 39 then 4255633313571856937107058 else 5928975180542863590462679)) else (if b < 41 then 5325846701415758731113799 else (if b < 42 then 3256074837552861616434866 else 6082521744542441568765309))) else (if b < 46 then (if b < 44 then 5076684415713340400053710 else (if b < 45 then 3757272368311034808126500 else 4790072994571418875475138)) else (if b < 48 then (if b < 47 then 4355275242263670151718592 else 5161718190041400248110726) else (if b < 49 then 6247754491666907790785387 else 3735200572553225588206439))))))

theorem alpha_row_885 : alphaRow 885 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 885 380000000000000000000000000 alphaValues885
  · intro b
    fin_cases b
    · exact alpha_part_885_0
    · exact alpha_part_885_1
    · exact alpha_part_885_2
    · exact alpha_part_885_3
    · exact alpha_part_885_4
    · exact alpha_part_885_5
    · exact alpha_part_885_6
    · exact alpha_part_885_7
    · exact alpha_part_885_8
    · exact alpha_part_885_9
    · exact alpha_part_885_10
    · exact alpha_part_885_11
    · exact alpha_part_885_12
    · exact alpha_part_885_13
    · exact alpha_part_885_14
    · exact alpha_part_885_15
    · exact alpha_part_885_16
    · exact alpha_part_885_17
    · exact alpha_part_885_18
    · exact alpha_part_885_19
    · exact alpha_part_885_20
    · exact alpha_part_885_21
    · exact alpha_part_885_22
    · exact alpha_part_885_23
    · exact alpha_part_885_24
    · exact alpha_part_885_25
    · exact alpha_part_885_26
    · exact alpha_part_885_27
    · exact alpha_part_885_28
    · exact alpha_part_885_29
    · exact alpha_part_885_30
    · exact alpha_part_885_31
    · exact alpha_part_885_32
    · exact alpha_part_885_33
    · exact alpha_part_885_34
    · exact alpha_part_885_35
    · exact alpha_part_885_36
    · exact alpha_part_885_37
    · exact alpha_part_885_38
    · exact alpha_part_885_39
    · exact alpha_part_885_40
    · exact alpha_part_885_41
    · exact alpha_part_885_42
    · exact alpha_part_885_43
    · exact alpha_part_885_44
    · exact alpha_part_885_45
    · exact alpha_part_885_46
    · exact alpha_part_885_47
    · exact alpha_part_885_48
    · exact alpha_part_885_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
