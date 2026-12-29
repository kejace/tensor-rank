module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized457 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r4 col / rDen col % 65536) + 1255076245464801747794956 * (r495 col / rDen col % 65536) + 1191861417316663759698481 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r14 col / rDen col % 65536) + 1168111779656304456434122 * (r505 col / rDen col % 65536) + 1007255430318081441302530 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r24 col / rDen col % 65536) + 1254324488182978562477656 * (r515 col / rDen col % 65536) + 1147968066101664876805096 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r34 col / rDen col % 65536) + 1203300553789206090086676 * (r525 col / rDen col % 65536) + 1186563746720219973325926 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r44 col / rDen col % 65536) + 1236130818378186597828732 * (r535 col / rDen col % 65536) + 1214612457857331923757956 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r54 col / rDen col % 65536) + 1247204142285855771056692 * (r545 col / rDen col % 65536) + 1158971056939449440824951 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r64 col / rDen col % 65536) + 1310924529841711268215876 * (r555 col / rDen col % 65536) + 1156814854369025009377468 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r74 col / rDen col % 65536) + 1212589068418741185110131 * (r565 col / rDen col % 65536) + 1206017276160202868588815 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r84 col / rDen col % 65536) + 1219291068442039132194171 * (r575 col / rDen col % 65536) + 1229784343752039560920059 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r94 col / rDen col % 65536) + 1200540584829281437232254 * (r585 col / rDen col % 65536) + 1202344123236112804312864 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r104 col / rDen col % 65536) + 1294321720837540804149640 * (r595 col / rDen col % 65536) + 939996335036912779476576 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r114 col / rDen col % 65536) + 1305942141490035045300980 * (r605 col / rDen col % 65536) + 1170727233835953340014304 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r124 col / rDen col % 65536) + 1321462019130791221258348 * (r615 col / rDen col % 65536) + 1220431244598719245521350 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r134 col / rDen col % 65536) + 1173434138152640651832394 * (r625 col / rDen col % 65536) + 1246921801114516334739283 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r144 col / rDen col % 65536) + 1059583046841591214447426 * (r635 col / rDen col % 65536) + 1246272584325763552136176 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r154 col / rDen col % 65536) + 1190470599476824194850514 * (r645 col / rDen col % 65536) + 1197038944764632740301220 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r164 col / rDen col % 65536) + 1192376274976601376412544 * (r655 col / rDen col % 65536) + 1206316458015512356959132 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r174 col / rDen col % 65536) + 1169137722325287532415386 * (r665 col / rDen col % 65536) + 1190883364203227688046036 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r184 col / rDen col % 65536) + 1252253357060964166519816 * (r675 col / rDen col % 65536) + 1215960305998510367306176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r194 col / rDen col % 65536) + 1011513857324226402978576 * (r685 col / rDen col % 65536) + 1181102472979722661109376 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r204 col / rDen col % 65536) + 1220818576620901078235072 * (r695 col / rDen col % 65536) + 1164691565793864968392976 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r214 col / rDen col % 65536) + 1517648086540222434275864 * (r705 col / rDen col % 65536) + 1169087255642030532265844 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r224 col / rDen col % 65536) + 1204565306503179517767464 * (r715 col / rDen col % 65536) + 1251304157841471103900110 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r234 col / rDen col % 65536) + 1350390758276064252602563 * (r725 col / rDen col % 65536) + 1248097212637911996407964 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r244 col / rDen col % 65536) + 1270361504951891141868059 * (r735 col / rDen col % 65536) + 1204466879088937372959305 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r254 col / rDen col % 65536) + 1213946937396056001613129 * (r745 col / rDen col % 65536) + 1220470757845574207639188 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r264 col / rDen col % 65536) + 1188590155952530398601216 * (r755 col / rDen col % 65536) + 1140874825730996644132576 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r274 col / rDen col % 65536) + 1109032190195972166250435 * (r765 col / rDen col % 65536) + 1314847080415152803668090 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r284 col / rDen col % 65536) + 1191156127665126580466096 * (r775 col / rDen col % 65536) + 925485568429159163613136 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r294 col / rDen col % 65536) + 1203878391216534218643228 * (r785 col / rDen col % 65536) + 1212003198849606401574524 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r304 col / rDen col % 65536) + 1126407808160480128428180 * (r795 col / rDen col % 65536) + 1221212256442993808811740 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r314 col / rDen col % 65536) + 1203863023694632138483192 * (r805 col / rDen col % 65536) + 1159799318440514932611552 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r324 col / rDen col % 65536) + 1179786413442746778157926 * (r815 col / rDen col % 65536) + 1345246079490691773191346 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r334 col / rDen col % 65536) + 1162049764945232073523456 * (r825 col / rDen col % 65536) + 1188850812716308872507136 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r344 col / rDen col % 65536) + 1208140904555069245082272 * (r835 col / rDen col % 65536) + 1197135464802372607981696 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r354 col / rDen col % 65536) + 1158537197864707364941200 * (r845 col / rDen col % 65536) + 1083515178679100443844976 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r364 col / rDen col % 65536) + 1416189963787026848958714 * (r855 col / rDen col % 65536) + 1412603341572708375422000 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r374 col / rDen col % 65536) + 1266641070320617806355285 * (r865 col / rDen col % 65536) + 1180707885489460334737249 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r384 col / rDen col % 65536) + 1040426987566760544822651 * (r875 col / rDen col % 65536) + 1479229726467270058987133 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r394 col / rDen col % 65536) + 1499540602604546181312400 * (r885 col / rDen col % 65536) + 1410945854928556002026752 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r404 col / rDen col % 65536) + 1173121879532308622282824 * (r895 col / rDen col % 65536) + 1295088369837314489330920 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r414 col / rDen col % 65536) + 1242168889525485633325251 * (r905 col / rDen col % 65536) + 1283051307605746914267348 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r424 col / rDen col % 65536) + 1334969025801341996549304 * (r915 col / rDen col % 65536) + 1196195217089757528888092 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r434 col / rDen col % 65536) + 1189283512912851652047071 * (r925 col / rDen col % 65536) + 1178581789797000254624986 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r444 col / rDen col % 65536) + 1239597745307417139659899 * (r935 col / rDen col % 65536) + 1208755820537871131959169 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r454 col / rDen col % 65536) + 1310421268653577058036541 * (r945 col / rDen col % 65536) + 971501573070732426873253 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r464 col / rDen col % 65536) + 1274902720861213410279042 * (r955 col / rDen col % 65536) + 992310693973821671724790 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r474 col / rDen col % 65536) + 1323571576004705710200464 * (r965 col / rDen col % 65536) + 1112457412945799401497048 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r484 col / rDen col % 65536) + 1283813973813019533076336 * (r975 col / rDen col % 65536) + 1187179529101161228282640 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177391862091920149830287701 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_457 (col : Nat) : specialized457 col = jrNat 457 col := by
  rfl

def alphaSpecial457 (b : Nat) : Nat :=
  sumNat (fun j => (specialized457 (20*b+j) - if 457 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_457 (b : Nat) : alphaPart 457 b = alphaSpecial457 b := by
  unfold alphaPart alphaSpecial457
  simp only [specialized_correct_457]

theorem alpha_part_457_0 : alphaPart 457 0 = 4793076437415360884164025 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_1 : alphaPart 457 1 = 5909970692196307147778508 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_2 : alphaPart 457 2 = 6802120295298096721075080 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_3 : alphaPart 457 3 = 5610847137082277641788394 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_4 : alphaPart 457 4 = 4503681798167964080924028 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_5 : alphaPart 457 5 = 5381662699035871423144442 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_6 : alphaPart 457 6 = 5431229885411176870480442 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_7 : alphaPart 457 7 = 5048882628709964633960646 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_8 : alphaPart 457 8 = 5801966546891241318683410 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_9 : alphaPart 457 9 = 4712894350622823435242210 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_10 : alphaPart 457 10 = 4509430261665767575293722 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_11 : alphaPart 457 11 = 6196781112407002157287344 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_12 : alphaPart 457 12 = 5579554229559462422558971 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_13 : alphaPart 457 13 = 5820078912067161625576592 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_14 : alphaPart 457 14 = 6976257867938773271247159 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_15 : alphaPart 457 15 = 5996979292705926787796193 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_16 : alphaPart 457 16 = 5908912241414987740857291 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_17 : alphaPart 457 17 = 5718848367849786736067592 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_18 : alphaPart 457 18 = 5424460329203355879500476 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_19 : alphaPart 457 19 = 4095937892680666819308063 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_20 : alphaPart 457 20 = 5338228492210524867706700 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_21 : alphaPart 457 21 = 4826778950761684255615882 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_22 : alphaPart 457 22 = 5134610532148933060816232 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_23 : alphaPart 457 23 = 4985874062179462720041135 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_24 : alphaPart 457 24 = 5139520559995561443515371 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_25 : alphaPart 457 25 = 6581030297448420349482607 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_26 : alphaPart 457 26 = 5235832570454564333441231 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_27 : alphaPart 457 27 = 7227929415342983361454386 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_28 : alphaPart 457 28 = 3296203386801163883492686 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_29 : alphaPart 457 29 = 4476415447257661361995567 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_30 : alphaPart 457 30 = 4193589508435798210873928 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_31 : alphaPart 457 31 = 5175990530428550358010390 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_32 : alphaPart 457 32 = 7590227103699077521863915 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_33 : alphaPart 457 33 = 6509341539054906992577338 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_34 : alphaPart 457 34 = 5703511871901718665820119 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_35 : alphaPart 457 35 = 5479268532606952897117384 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_36 : alphaPart 457 36 = 5356339787107445587378949 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_37 : alphaPart 457 37 = 6644819561080665634904094 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_38 : alphaPart 457 38 = 5940701811398903785751812 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_39 : alphaPart 457 39 = 4679677523151705037813740 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_40 : alphaPart 457 40 = 4471618537837038309536693 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_41 : alphaPart 457 41 = 5016730717357223410909388 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_42 : alphaPart 457 42 = 6365826619008161485678076 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_43 : alphaPart 457 43 = 5803501316135951612502654 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_44 : alphaPart 457 44 = 3280392828713195433192629 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_45 : alphaPart 457 45 = 5866775625238445074154476 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_46 : alphaPart 457 46 = 7382562258657480093746487 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_47 : alphaPart 457 47 = 5576828341676723837721972 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_48 : alphaPart 457 48 = 4213687229890852314777528 := by
  rw [alpha_special_eq_457]
  decide +kernel
theorem alpha_part_457_49 : alphaPart 457 49 = 6877011125695633546628914 := by
  rw [alpha_special_eq_457]
  decide +kernel

def alphaValues457 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4793076437415360884164025 else (if b < 2 then 5909970692196307147778508 else 6802120295298096721075080)) else (if b < 4 then 5610847137082277641788394 else (if b < 5 then 4503681798167964080924028 else 5381662699035871423144442))) else (if b < 9 then (if b < 7 then 5431229885411176870480442 else (if b < 8 then 5048882628709964633960646 else 5801966546891241318683410)) else (if b < 10 then 4712894350622823435242210 else (if b < 11 then 4509430261665767575293722 else 6196781112407002157287344)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5579554229559462422558971 else (if b < 14 then 5820078912067161625576592 else 6976257867938773271247159)) else (if b < 16 then 5996979292705926787796193 else (if b < 17 then 5908912241414987740857291 else 5718848367849786736067592))) else (if b < 21 then (if b < 19 then 5424460329203355879500476 else (if b < 20 then 4095937892680666819308063 else 5338228492210524867706700)) else (if b < 23 then (if b < 22 then 4826778950761684255615882 else 5134610532148933060816232) else (if b < 24 then 4985874062179462720041135 else 5139520559995561443515371))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6581030297448420349482607 else (if b < 27 then 5235832570454564333441231 else 7227929415342983361454386)) else (if b < 29 then 3296203386801163883492686 else (if b < 30 then 4476415447257661361995567 else 4193589508435798210873928))) else (if b < 34 then (if b < 32 then 5175990530428550358010390 else (if b < 33 then 7590227103699077521863915 else 6509341539054906992577338)) else (if b < 35 then 5703511871901718665820119 else (if b < 36 then 5479268532606952897117384 else 5356339787107445587378949)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6644819561080665634904094 else (if b < 39 then 5940701811398903785751812 else 4679677523151705037813740)) else (if b < 41 then 4471618537837038309536693 else (if b < 42 then 5016730717357223410909388 else 6365826619008161485678076))) else (if b < 46 then (if b < 44 then 5803501316135951612502654 else (if b < 45 then 3280392828713195433192629 else 5866775625238445074154476)) else (if b < 48 then (if b < 47 then 7382562258657480093746487 else 5576828341676723837721972) else (if b < 49 then 4213687229890852314777528 else 6877011125695633546628914))))))

theorem alpha_row_457 : alphaRow 457 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 457 380000000000000000000000000 alphaValues457
  · intro b
    fin_cases b
    · exact alpha_part_457_0
    · exact alpha_part_457_1
    · exact alpha_part_457_2
    · exact alpha_part_457_3
    · exact alpha_part_457_4
    · exact alpha_part_457_5
    · exact alpha_part_457_6
    · exact alpha_part_457_7
    · exact alpha_part_457_8
    · exact alpha_part_457_9
    · exact alpha_part_457_10
    · exact alpha_part_457_11
    · exact alpha_part_457_12
    · exact alpha_part_457_13
    · exact alpha_part_457_14
    · exact alpha_part_457_15
    · exact alpha_part_457_16
    · exact alpha_part_457_17
    · exact alpha_part_457_18
    · exact alpha_part_457_19
    · exact alpha_part_457_20
    · exact alpha_part_457_21
    · exact alpha_part_457_22
    · exact alpha_part_457_23
    · exact alpha_part_457_24
    · exact alpha_part_457_25
    · exact alpha_part_457_26
    · exact alpha_part_457_27
    · exact alpha_part_457_28
    · exact alpha_part_457_29
    · exact alpha_part_457_30
    · exact alpha_part_457_31
    · exact alpha_part_457_32
    · exact alpha_part_457_33
    · exact alpha_part_457_34
    · exact alpha_part_457_35
    · exact alpha_part_457_36
    · exact alpha_part_457_37
    · exact alpha_part_457_38
    · exact alpha_part_457_39
    · exact alpha_part_457_40
    · exact alpha_part_457_41
    · exact alpha_part_457_42
    · exact alpha_part_457_43
    · exact alpha_part_457_44
    · exact alpha_part_457_45
    · exact alpha_part_457_46
    · exact alpha_part_457_47
    · exact alpha_part_457_48
    · exact alpha_part_457_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
