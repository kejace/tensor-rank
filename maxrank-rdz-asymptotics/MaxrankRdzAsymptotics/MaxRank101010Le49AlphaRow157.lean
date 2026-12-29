module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized157 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177688341849058952852650157 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_157 (col : Nat) : specialized157 col = jrNat 157 col := by
  rfl

def alphaSpecial157 (b : Nat) : Nat :=
  sumNat (fun j => (specialized157 (20*b+j) - if 157 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_157 (b : Nat) : alphaPart 157 b = alphaSpecial157 b := by
  unfold alphaPart alphaSpecial157
  simp only [specialized_correct_157]

theorem alpha_part_157_0 : alphaPart 157 0 = 4941261046949263333610227 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_1 : alphaPart 157 1 = 6420062052273226428690961 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_2 : alphaPart 157 2 = 4825658231121226914188454 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_3 : alphaPart 157 3 = 4594889162526691242016207 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_4 : alphaPart 157 4 = 4638829469670612911825970 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_5 : alphaPart 157 5 = 3768289046090962079412233 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_6 : alphaPart 157 6 = 4684406006426058190442368 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_7 : alphaPart 157 7 = 4011482768471078874547127 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_8 : alphaPart 157 8 = 4956934662453610394875024 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_9 : alphaPart 157 9 = 5001252612239967829246056 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_10 : alphaPart 157 10 = 5053997169504550932657007 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_11 : alphaPart 157 11 = 4088515783110178939516958 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_12 : alphaPart 157 12 = 4463161285634516522934015 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_13 : alphaPart 157 13 = 4174934978795418235767793 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_14 : alphaPart 157 14 = 5908015926475550175134251 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_15 : alphaPart 157 15 = 4329473125620714379505729 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_16 : alphaPart 157 16 = 4812893302990339597848084 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_17 : alphaPart 157 17 = 4277416486826265934258679 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_18 : alphaPart 157 18 = 3155778141542501167960626 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_19 : alphaPart 157 19 = 5730192266621868717911899 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_20 : alphaPart 157 20 = 7294596772677746282312544 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_21 : alphaPart 157 21 = 5514396082050954020236381 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_22 : alphaPart 157 22 = 5948754542975283733204059 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_23 : alphaPart 157 23 = 5135259723890124188449177 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_24 : alphaPart 157 24 = 3857151137754464701477450 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_25 : alphaPart 157 25 = 5234112456531186776016040 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_26 : alphaPart 157 26 = 4525288394781564497306871 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_27 : alphaPart 157 27 = 5702190618840865284422297 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_28 : alphaPart 157 28 = 4566865589191850109062245 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_29 : alphaPart 157 29 = 3214482693276184840948795 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_30 : alphaPart 157 30 = 4379408967692680580852170 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_31 : alphaPart 157 31 = 4693370208417469154118456 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_32 : alphaPart 157 32 = 4805906612054725603778063 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_33 : alphaPart 157 33 = 3716653361330961541437261 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_34 : alphaPart 157 34 = 4115741668896068905199981 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_35 : alphaPart 157 35 = 4391837323982386727407006 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_36 : alphaPart 157 36 = 4163875100145675098101316 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_37 : alphaPart 157 37 = 5938137892524068939146809 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_38 : alphaPart 157 38 = 4270343021953599000325926 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_39 : alphaPart 157 39 = 4442192655743486360128869 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_40 : alphaPart 157 40 = 6488736504934109943290106 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_41 : alphaPart 157 41 = 5566189460473346582118510 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_42 : alphaPart 157 42 = 6543291232444211241347641 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_43 : alphaPart 157 43 = 5760386983675516184343384 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_44 : alphaPart 157 44 = 6490404711203839687588994 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_45 : alphaPart 157 45 = 3586587769826189134715800 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_46 : alphaPart 157 46 = 5381274029811767424872831 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_47 : alphaPart 157 47 = 4036223381139496996476923 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_48 : alphaPart 157 48 = 4534388795009690178346117 := by
  rw [alpha_special_eq_157]
  decide +kernel
theorem alpha_part_157_49 : alphaPart 157 49 = 4745963036190857529229668 := by
  rw [alpha_special_eq_157]
  decide +kernel

def alphaValues157 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4941261046949263333610227 else (if b < 2 then 6420062052273226428690961 else 4825658231121226914188454)) else (if b < 4 then 4594889162526691242016207 else (if b < 5 then 4638829469670612911825970 else 3768289046090962079412233))) else (if b < 9 then (if b < 7 then 4684406006426058190442368 else (if b < 8 then 4011482768471078874547127 else 4956934662453610394875024)) else (if b < 10 then 5001252612239967829246056 else (if b < 11 then 5053997169504550932657007 else 4088515783110178939516958)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4463161285634516522934015 else (if b < 14 then 4174934978795418235767793 else 5908015926475550175134251)) else (if b < 16 then 4329473125620714379505729 else (if b < 17 then 4812893302990339597848084 else 4277416486826265934258679))) else (if b < 21 then (if b < 19 then 3155778141542501167960626 else (if b < 20 then 5730192266621868717911899 else 7294596772677746282312544)) else (if b < 23 then (if b < 22 then 5514396082050954020236381 else 5948754542975283733204059) else (if b < 24 then 5135259723890124188449177 else 3857151137754464701477450))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5234112456531186776016040 else (if b < 27 then 4525288394781564497306871 else 5702190618840865284422297)) else (if b < 29 then 4566865589191850109062245 else (if b < 30 then 3214482693276184840948795 else 4379408967692680580852170))) else (if b < 34 then (if b < 32 then 4693370208417469154118456 else (if b < 33 then 4805906612054725603778063 else 3716653361330961541437261)) else (if b < 35 then 4115741668896068905199981 else (if b < 36 then 4391837323982386727407006 else 4163875100145675098101316)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5938137892524068939146809 else (if b < 39 then 4270343021953599000325926 else 4442192655743486360128869)) else (if b < 41 then 6488736504934109943290106 else (if b < 42 then 5566189460473346582118510 else 6543291232444211241347641))) else (if b < 46 then (if b < 44 then 5760386983675516184343384 else (if b < 45 then 6490404711203839687588994 else 3586587769826189134715800)) else (if b < 48 then (if b < 47 then 5381274029811767424872831 else 4036223381139496996476923) else (if b < 49 then 4534388795009690178346117 else 4745963036190857529229668))))))

theorem alpha_row_157 : alphaRow 157 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 157 380000000000000000000000000 alphaValues157
  · intro b
    fin_cases b
    · exact alpha_part_157_0
    · exact alpha_part_157_1
    · exact alpha_part_157_2
    · exact alpha_part_157_3
    · exact alpha_part_157_4
    · exact alpha_part_157_5
    · exact alpha_part_157_6
    · exact alpha_part_157_7
    · exact alpha_part_157_8
    · exact alpha_part_157_9
    · exact alpha_part_157_10
    · exact alpha_part_157_11
    · exact alpha_part_157_12
    · exact alpha_part_157_13
    · exact alpha_part_157_14
    · exact alpha_part_157_15
    · exact alpha_part_157_16
    · exact alpha_part_157_17
    · exact alpha_part_157_18
    · exact alpha_part_157_19
    · exact alpha_part_157_20
    · exact alpha_part_157_21
    · exact alpha_part_157_22
    · exact alpha_part_157_23
    · exact alpha_part_157_24
    · exact alpha_part_157_25
    · exact alpha_part_157_26
    · exact alpha_part_157_27
    · exact alpha_part_157_28
    · exact alpha_part_157_29
    · exact alpha_part_157_30
    · exact alpha_part_157_31
    · exact alpha_part_157_32
    · exact alpha_part_157_33
    · exact alpha_part_157_34
    · exact alpha_part_157_35
    · exact alpha_part_157_36
    · exact alpha_part_157_37
    · exact alpha_part_157_38
    · exact alpha_part_157_39
    · exact alpha_part_157_40
    · exact alpha_part_157_41
    · exact alpha_part_157_42
    · exact alpha_part_157_43
    · exact alpha_part_157_44
    · exact alpha_part_157_45
    · exact alpha_part_157_46
    · exact alpha_part_157_47
    · exact alpha_part_157_48
    · exact alpha_part_157_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
