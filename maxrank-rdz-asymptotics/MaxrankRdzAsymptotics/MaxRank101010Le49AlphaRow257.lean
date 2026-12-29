module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized257 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 175207272952795208563154803 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_257 (col : Nat) : specialized257 col = jrNat 257 col := by
  rfl

def alphaSpecial257 (b : Nat) : Nat :=
  sumNat (fun j => (specialized257 (20*b+j) - if 257 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_257 (b : Nat) : alphaPart 257 b = alphaSpecial257 b := by
  unfold alphaPart alphaSpecial257
  simp only [specialized_correct_257]

theorem alpha_part_257_0 : alphaPart 257 0 = 5340697645222865530111060 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_1 : alphaPart 257 1 = 4684348345791481836434056 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_2 : alphaPart 257 2 = 5370602029594655461735504 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_3 : alphaPart 257 3 = 5658499995648203292503026 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_4 : alphaPart 257 4 = 5850038018951463002073191 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_5 : alphaPart 257 5 = 5165826127053173862971822 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_6 : alphaPart 257 6 = 5830432588211989389139179 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_7 : alphaPart 257 7 = 4892998607603058472646985 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_8 : alphaPart 257 8 = 6091026230578703865622289 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_9 : alphaPart 257 9 = 5266411296539026358647840 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_10 : alphaPart 257 10 = 4956241684279005777312637 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_11 : alphaPart 257 11 = 5704647694789954014440984 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_12 : alphaPart 257 12 = 6011587187837893019888118 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_13 : alphaPart 257 13 = 4742774420040700294502984 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_14 : alphaPart 257 14 = 5949677762180107513709250 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_15 : alphaPart 257 15 = 7153077322065638267310343 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_16 : alphaPart 257 16 = 5062750858578841325624872 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_17 : alphaPart 257 17 = 5641603274319435399086594 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_18 : alphaPart 257 18 = 4240851644454358373931066 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_19 : alphaPart 257 19 = 6356673811796609900424342 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_20 : alphaPart 257 20 = 4934903033044735215225715 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_21 : alphaPart 257 21 = 5405695771853174641092351 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_22 : alphaPart 257 22 = 4276936242324288656527138 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_23 : alphaPart 257 23 = 5117924346043780217723279 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_24 : alphaPart 257 24 = 6062728918131491798113566 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_25 : alphaPart 257 25 = 4500369998606573814308822 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_26 : alphaPart 257 26 = 5211262581749718421870509 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_27 : alphaPart 257 27 = 4706036017766274159305824 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_28 : alphaPart 257 28 = 4789362315626548610236965 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_29 : alphaPart 257 29 = 5947382089616883976698620 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_30 : alphaPart 257 30 = 6728627694432315838433552 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_31 : alphaPart 257 31 = 7021296719528350195917964 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_32 : alphaPart 257 32 = 6133882844433629893852085 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_33 : alphaPart 257 33 = 5786232018710353212491674 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_34 : alphaPart 257 34 = 5316350660863419240647601 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_35 : alphaPart 257 35 = 5185396943469774338029453 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_36 : alphaPart 257 36 = 4988543095498302688336332 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_37 : alphaPart 257 37 = 6386354992260600915699637 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_38 : alphaPart 257 38 = 5127786502466701437256484 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_39 : alphaPart 257 39 = 7008685430354373468508578 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_40 : alphaPart 257 40 = 6553426891340161781535687 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_41 : alphaPart 257 41 = 3186277935975458052645282 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_42 : alphaPart 257 42 = 5534031746845963307343094 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_43 : alphaPart 257 43 = 4213396548270147186273371 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_44 : alphaPart 257 44 = 8124349304647377247793187 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_45 : alphaPart 257 45 = 4981449857473384008068037 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_46 : alphaPart 257 46 = 5628646192906744712621504 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_47 : alphaPart 257 47 = 4700393092914037569556722 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_48 : alphaPart 257 48 = 6664105457142101315822954 := by
  rw [alpha_special_eq_257]
  decide +kernel
theorem alpha_part_257_49 : alphaPart 257 49 = 4843840083573838677388644 := by
  rw [alpha_special_eq_257]
  decide +kernel

def alphaValues257 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5340697645222865530111060 else (if b < 2 then 4684348345791481836434056 else 5370602029594655461735504)) else (if b < 4 then 5658499995648203292503026 else (if b < 5 then 5850038018951463002073191 else 5165826127053173862971822))) else (if b < 9 then (if b < 7 then 5830432588211989389139179 else (if b < 8 then 4892998607603058472646985 else 6091026230578703865622289)) else (if b < 10 then 5266411296539026358647840 else (if b < 11 then 4956241684279005777312637 else 5704647694789954014440984)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6011587187837893019888118 else (if b < 14 then 4742774420040700294502984 else 5949677762180107513709250)) else (if b < 16 then 7153077322065638267310343 else (if b < 17 then 5062750858578841325624872 else 5641603274319435399086594))) else (if b < 21 then (if b < 19 then 4240851644454358373931066 else (if b < 20 then 6356673811796609900424342 else 4934903033044735215225715)) else (if b < 23 then (if b < 22 then 5405695771853174641092351 else 4276936242324288656527138) else (if b < 24 then 5117924346043780217723279 else 6062728918131491798113566))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4500369998606573814308822 else (if b < 27 then 5211262581749718421870509 else 4706036017766274159305824)) else (if b < 29 then 4789362315626548610236965 else (if b < 30 then 5947382089616883976698620 else 6728627694432315838433552))) else (if b < 34 then (if b < 32 then 7021296719528350195917964 else (if b < 33 then 6133882844433629893852085 else 5786232018710353212491674)) else (if b < 35 then 5316350660863419240647601 else (if b < 36 then 5185396943469774338029453 else 4988543095498302688336332)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6386354992260600915699637 else (if b < 39 then 5127786502466701437256484 else 7008685430354373468508578)) else (if b < 41 then 6553426891340161781535687 else (if b < 42 then 3186277935975458052645282 else 5534031746845963307343094))) else (if b < 46 then (if b < 44 then 4213396548270147186273371 else (if b < 45 then 8124349304647377247793187 else 4981449857473384008068037)) else (if b < 48 then (if b < 47 then 5628646192906744712621504 else 4700393092914037569556722) else (if b < 49 then 6664105457142101315822954 else 4843840083573838677388644))))))

theorem alpha_row_257 : alphaRow 257 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 257 380000000000000000000000000 alphaValues257
  · intro b
    fin_cases b
    · exact alpha_part_257_0
    · exact alpha_part_257_1
    · exact alpha_part_257_2
    · exact alpha_part_257_3
    · exact alpha_part_257_4
    · exact alpha_part_257_5
    · exact alpha_part_257_6
    · exact alpha_part_257_7
    · exact alpha_part_257_8
    · exact alpha_part_257_9
    · exact alpha_part_257_10
    · exact alpha_part_257_11
    · exact alpha_part_257_12
    · exact alpha_part_257_13
    · exact alpha_part_257_14
    · exact alpha_part_257_15
    · exact alpha_part_257_16
    · exact alpha_part_257_17
    · exact alpha_part_257_18
    · exact alpha_part_257_19
    · exact alpha_part_257_20
    · exact alpha_part_257_21
    · exact alpha_part_257_22
    · exact alpha_part_257_23
    · exact alpha_part_257_24
    · exact alpha_part_257_25
    · exact alpha_part_257_26
    · exact alpha_part_257_27
    · exact alpha_part_257_28
    · exact alpha_part_257_29
    · exact alpha_part_257_30
    · exact alpha_part_257_31
    · exact alpha_part_257_32
    · exact alpha_part_257_33
    · exact alpha_part_257_34
    · exact alpha_part_257_35
    · exact alpha_part_257_36
    · exact alpha_part_257_37
    · exact alpha_part_257_38
    · exact alpha_part_257_39
    · exact alpha_part_257_40
    · exact alpha_part_257_41
    · exact alpha_part_257_42
    · exact alpha_part_257_43
    · exact alpha_part_257_44
    · exact alpha_part_257_45
    · exact alpha_part_257_46
    · exact alpha_part_257_47
    · exact alpha_part_257_48
    · exact alpha_part_257_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
