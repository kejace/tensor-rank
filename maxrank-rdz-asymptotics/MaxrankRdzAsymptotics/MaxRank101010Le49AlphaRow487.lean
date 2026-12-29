module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized487 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r4 col / rDen col % 65536) + 1255076245464801747794956 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r14 col / rDen col % 65536) + 1168111779656304456434122 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r24 col / rDen col % 65536) + 1254324488182978562477656 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r34 col / rDen col % 65536) + 1203300553789206090086676 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r44 col / rDen col % 65536) + 1236130818378186597828732 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r54 col / rDen col % 65536) + 1247204142285855771056692 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r64 col / rDen col % 65536) + 1310924529841711268215876 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r74 col / rDen col % 65536) + 1212589068418741185110131 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r84 col / rDen col % 65536) + 1219291068442039132194171 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r94 col / rDen col % 65536) + 1200540584829281437232254 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r104 col / rDen col % 65536) + 1294321720837540804149640 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r114 col / rDen col % 65536) + 1305942141490035045300980 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r124 col / rDen col % 65536) + 1321462019130791221258348 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r134 col / rDen col % 65536) + 1173434138152640651832394 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r144 col / rDen col % 65536) + 1059583046841591214447426 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r154 col / rDen col % 65536) + 1190470599476824194850514 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r164 col / rDen col % 65536) + 1192376274976601376412544 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r174 col / rDen col % 65536) + 1169137722325287532415386 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r184 col / rDen col % 65536) + 1252253357060964166519816 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r194 col / rDen col % 65536) + 1011513857324226402978576 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r204 col / rDen col % 65536) + 1220818576620901078235072 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r214 col / rDen col % 65536) + 1517648086540222434275864 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r224 col / rDen col % 65536) + 1204565306503179517767464 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r234 col / rDen col % 65536) + 1350390758276064252602563 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r244 col / rDen col % 65536) + 1270361504951891141868059 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r254 col / rDen col % 65536) + 1213946937396056001613129 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r264 col / rDen col % 65536) + 1188590155952530398601216 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r274 col / rDen col % 65536) + 1109032190195972166250435 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r284 col / rDen col % 65536) + 1191156127665126580466096 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r294 col / rDen col % 65536) + 1203878391216534218643228 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r304 col / rDen col % 65536) + 1126407808160480128428180 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r314 col / rDen col % 65536) + 1203863023694632138483192 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r324 col / rDen col % 65536) + 1179786413442746778157926 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r334 col / rDen col % 65536) + 1162049764945232073523456 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r344 col / rDen col % 65536) + 1208140904555069245082272 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r354 col / rDen col % 65536) + 1158537197864707364941200 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r364 col / rDen col % 65536) + 1416189963787026848958714 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r374 col / rDen col % 65536) + 1266641070320617806355285 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r384 col / rDen col % 65536) + 1040426987566760544822651 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r394 col / rDen col % 65536) + 1499540602604546181312400 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r404 col / rDen col % 65536) + 1173121879532308622282824 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r414 col / rDen col % 65536) + 1242168889525485633325251 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r424 col / rDen col % 65536) + 1334969025801341996549304 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r434 col / rDen col % 65536) + 1189283512912851652047071 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r444 col / rDen col % 65536) + 1239597745307417139659899 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r454 col / rDen col % 65536) + 1310421268653577058036541 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r464 col / rDen col % 65536) + 1274902720861213410279042 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r474 col / rDen col % 65536) + 1323571576004705710200464 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r484 col / rDen col % 65536) + 1283813973813019533076336 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 180169305491693396304893337 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_487 (col : Nat) : specialized487 col = jrNat 487 col := by
  rfl

def alphaSpecial487 (b : Nat) : Nat :=
  sumNat (fun j => (specialized487 (20*b+j) - if 487 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_487 (b : Nat) : alphaPart 487 b = alphaSpecial487 b := by
  unfold alphaPart alphaSpecial487
  simp only [specialized_correct_487]

theorem alpha_part_487_0 : alphaPart 487 0 = 6411850965218005088071844 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_1 : alphaPart 487 1 = 4974657964505860724035633 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_2 : alphaPart 487 2 = 5815997280594732020513531 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_3 : alphaPart 487 3 = 4061549681816802835191765 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_4 : alphaPart 487 4 = 4620585795549371961375082 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_5 : alphaPart 487 5 = 7479902390665375896570574 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_6 : alphaPart 487 6 = 5422405775819090139211470 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_7 : alphaPart 487 7 = 5128812160419960179081074 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_8 : alphaPart 487 8 = 4945081467896417656623363 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_9 : alphaPart 487 9 = 4635927085777902945577059 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_10 : alphaPart 487 10 = 6489245653379732019218613 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_11 : alphaPart 487 11 = 4745915754595464822872826 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_12 : alphaPart 487 12 = 5969423578944914929619127 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_13 : alphaPart 487 13 = 4856406630199667196044682 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_14 : alphaPart 487 14 = 6266391717534407191155044 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_15 : alphaPart 487 15 = 6256584995060915735933889 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_16 : alphaPart 487 16 = 4270130016088259414849812 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_17 : alphaPart 487 17 = 4804202569219943528487250 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_18 : alphaPart 487 18 = 4575004466777559359325100 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_19 : alphaPart 487 19 = 5510764651040271107042522 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_20 : alphaPart 487 20 = 5396088492602843695515577 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_21 : alphaPart 487 21 = 5540859165474365141156226 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_22 : alphaPart 487 22 = 5246866313632391740941888 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_23 : alphaPart 487 23 = 5655191740164583658199983 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_24 : alphaPart 487 24 = 6422557413779608479274530 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_25 : alphaPart 487 25 = 4975683702729177266141137 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_26 : alphaPart 487 26 = 6052973755424974681354667 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_27 : alphaPart 487 27 = 5568696334727480612526266 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_28 : alphaPart 487 28 = 6912200005132767463713080 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_29 : alphaPart 487 29 = 5268644183521524662213143 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_30 : alphaPart 487 30 = 5817561854351037982555817 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_31 : alphaPart 487 31 = 4025751973614265918108622 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_32 : alphaPart 487 32 = 6602674787301244269800443 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_33 : alphaPart 487 33 = 4996657846489139953739726 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_34 : alphaPart 487 34 = 5729469684411468250651853 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_35 : alphaPart 487 35 = 4563744994494762382320340 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_36 : alphaPart 487 36 = 3506387691631440680413138 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_37 : alphaPart 487 37 = 6046331172400303901324156 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_38 : alphaPart 487 38 = 6326187193431266764322386 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_39 : alphaPart 487 39 = 5658125939423877268407853 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_40 : alphaPart 487 40 = 5063647954047642157695716 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_41 : alphaPart 487 41 = 5617717798945422697006247 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_42 : alphaPart 487 42 = 6737524321278140093640371 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_43 : alphaPart 487 43 = 7670156118656562632430250 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_44 : alphaPart 487 44 = 5496827093488459051043457 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_45 : alphaPart 487 45 = 4715844556853167517604848 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_46 : alphaPart 487 46 = 4693051888058125574929046 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_47 : alphaPart 487 47 = 4570814736615617182008448 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_48 : alphaPart 487 48 = 5013422876468647363768204 := by
  rw [alpha_special_eq_487]
  decide +kernel
theorem alpha_part_487_49 : alphaPart 487 49 = 5527035262707870430158348 := by
  rw [alpha_special_eq_487]
  decide +kernel

def alphaValues487 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6411850965218005088071844 else (if b < 2 then 4974657964505860724035633 else 5815997280594732020513531)) else (if b < 4 then 4061549681816802835191765 else (if b < 5 then 4620585795549371961375082 else 7479902390665375896570574))) else (if b < 9 then (if b < 7 then 5422405775819090139211470 else (if b < 8 then 5128812160419960179081074 else 4945081467896417656623363)) else (if b < 10 then 4635927085777902945577059 else (if b < 11 then 6489245653379732019218613 else 4745915754595464822872826)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5969423578944914929619127 else (if b < 14 then 4856406630199667196044682 else 6266391717534407191155044)) else (if b < 16 then 6256584995060915735933889 else (if b < 17 then 4270130016088259414849812 else 4804202569219943528487250))) else (if b < 21 then (if b < 19 then 4575004466777559359325100 else (if b < 20 then 5510764651040271107042522 else 5396088492602843695515577)) else (if b < 23 then (if b < 22 then 5540859165474365141156226 else 5246866313632391740941888) else (if b < 24 then 5655191740164583658199983 else 6422557413779608479274530))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4975683702729177266141137 else (if b < 27 then 6052973755424974681354667 else 5568696334727480612526266)) else (if b < 29 then 6912200005132767463713080 else (if b < 30 then 5268644183521524662213143 else 5817561854351037982555817))) else (if b < 34 then (if b < 32 then 4025751973614265918108622 else (if b < 33 then 6602674787301244269800443 else 4996657846489139953739726)) else (if b < 35 then 5729469684411468250651853 else (if b < 36 then 4563744994494762382320340 else 3506387691631440680413138)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6046331172400303901324156 else (if b < 39 then 6326187193431266764322386 else 5658125939423877268407853)) else (if b < 41 then 5063647954047642157695716 else (if b < 42 then 5617717798945422697006247 else 6737524321278140093640371))) else (if b < 46 then (if b < 44 then 7670156118656562632430250 else (if b < 45 then 5496827093488459051043457 else 4715844556853167517604848)) else (if b < 48 then (if b < 47 then 4693051888058125574929046 else 4570814736615617182008448) else (if b < 49 then 5013422876468647363768204 else 5527035262707870430158348))))))

theorem alpha_row_487 : alphaRow 487 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 487 380000000000000000000000000 alphaValues487
  · intro b
    fin_cases b
    · exact alpha_part_487_0
    · exact alpha_part_487_1
    · exact alpha_part_487_2
    · exact alpha_part_487_3
    · exact alpha_part_487_4
    · exact alpha_part_487_5
    · exact alpha_part_487_6
    · exact alpha_part_487_7
    · exact alpha_part_487_8
    · exact alpha_part_487_9
    · exact alpha_part_487_10
    · exact alpha_part_487_11
    · exact alpha_part_487_12
    · exact alpha_part_487_13
    · exact alpha_part_487_14
    · exact alpha_part_487_15
    · exact alpha_part_487_16
    · exact alpha_part_487_17
    · exact alpha_part_487_18
    · exact alpha_part_487_19
    · exact alpha_part_487_20
    · exact alpha_part_487_21
    · exact alpha_part_487_22
    · exact alpha_part_487_23
    · exact alpha_part_487_24
    · exact alpha_part_487_25
    · exact alpha_part_487_26
    · exact alpha_part_487_27
    · exact alpha_part_487_28
    · exact alpha_part_487_29
    · exact alpha_part_487_30
    · exact alpha_part_487_31
    · exact alpha_part_487_32
    · exact alpha_part_487_33
    · exact alpha_part_487_34
    · exact alpha_part_487_35
    · exact alpha_part_487_36
    · exact alpha_part_487_37
    · exact alpha_part_487_38
    · exact alpha_part_487_39
    · exact alpha_part_487_40
    · exact alpha_part_487_41
    · exact alpha_part_487_42
    · exact alpha_part_487_43
    · exact alpha_part_487_44
    · exact alpha_part_487_45
    · exact alpha_part_487_46
    · exact alpha_part_487_47
    · exact alpha_part_487_48
    · exact alpha_part_487_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
