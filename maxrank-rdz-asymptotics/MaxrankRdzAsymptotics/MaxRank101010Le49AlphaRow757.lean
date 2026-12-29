module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized757 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r7 col / rDen col % 65536) + 1292439078789121959141064 * (r495 col / rDen col % 65536) + 1178046281116016014651654 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r17 col / rDen col % 65536) + 1194751977319509703874028 * (r505 col / rDen col % 65536) + 1138890010946744805804924 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r27 col / rDen col % 65536) + 1130191453979620930364996 * (r515 col / rDen col % 65536) + 1314644119395880649820956 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r37 col / rDen col % 65536) + 1213541093951849617609424 * (r525 col / rDen col % 65536) + 1227272881666378044442712 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r47 col / rDen col % 65536) + 1135550484594492850086380 * (r535 col / rDen col % 65536) + 1193588234422176431858196 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r57 col / rDen col % 65536) + 1159191287117446967569516 * (r545 col / rDen col % 65536) + 1273831400483388236652801 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r67 col / rDen col % 65536) + 1026280952735723048860651 * (r555 col / rDen col % 65536) + 1302238767288427960340437 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r77 col / rDen col % 65536) + 1239997225975091858573646 * (r565 col / rDen col % 65536) + 1184255768405412883707302 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r87 col / rDen col % 65536) + 1242189076130440199938736 * (r575 col / rDen col % 65536) + 1275863184117560089250480 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r97 col / rDen col % 65536) + 1209126526366715578138834 * (r585 col / rDen col % 65536) + 1209083357350562239896544 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r107 col / rDen col % 65536) + 1215267227397329429760385 * (r595 col / rDen col % 65536) + 1188955405319836953096076 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r117 col / rDen col % 65536) + 1240450781630751160061678 * (r605 col / rDen col % 65536) + 1196513382795092252879440 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r127 col / rDen col % 65536) + 1207213095549207447518584 * (r615 col / rDen col % 65536) + 1208750714907540453387612 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r137 col / rDen col % 65536) + 1183527277784534643078258 * (r625 col / rDen col % 65536) + 1236116487561256032863519 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r147 col / rDen col % 65536) + 1659328488218396247939281 * (r635 col / rDen col % 65536) + 1096291761887740875857016 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r157 col / rDen col % 65536) + 1201365439846407767474370 * (r645 col / rDen col % 65536) + 1204056233261703570550148 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r167 col / rDen col % 65536) + 1157053821554918487259232 * (r655 col / rDen col % 65536) + 1200747177678134112422403 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r177 col / rDen col % 65536) + 1214280284422212001869244 * (r665 col / rDen col % 65536) + 1211353874714630417534264 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r187 col / rDen col % 65536) + 1442205270055540227179902 * (r675 col / rDen col % 65536) + 1246800141915969334796176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r197 col / rDen col % 65536) + 1058817586521273482434192 * (r685 col / rDen col % 65536) + 1187769485653640920910464 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r207 col / rDen col % 65536) + 1202786473871180836525172 * (r695 col / rDen col % 65536) + 1231760674288436443644851 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r217 col / rDen col % 65536) + 1121276342235415342738928 * (r705 col / rDen col % 65536) + 1220236404194452280163848 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r227 col / rDen col % 65536) + 1181816236243188220619616 * (r715 col / rDen col % 65536) + 1472394605039690111633096 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r237 col / rDen col % 65536) + 755326342155719871957067 * (r725 col / rDen col % 65536) + 1083324921082288862208060 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r247 col / rDen col % 65536) + 1375328270926524551453933 * (r735 col / rDen col % 65536) + 1196848496318635235620367 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r257 col / rDen col % 65536) + 1218804559614748205576344 * (r745 col / rDen col % 65536) + 1231639774567610033998048 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r267 col / rDen col % 65536) + 1218502342786432054535680 * (r755 col / rDen col % 65536) + 1240972569138984950017566 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r277 col / rDen col % 65536) + 1178356118604950046586309 * (r765 col / rDen col % 65536) + 1241340111617873775154294 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r287 col / rDen col % 65536) + 1210429577626214106894937 * (r775 col / rDen col % 65536) + 1232911916263745645468719 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r297 col / rDen col % 65536) + 1257525697648304931911680 * (r785 col / rDen col % 65536) + 1179294838511517745641472 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r307 col / rDen col % 65536) + 1148946894545419356960816 * (r795 col / rDen col % 65536) + 1217856321706351711590416 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r317 col / rDen col % 65536) + 1214565420294518278352818 * (r805 col / rDen col % 65536) + 1263649307150004631138888 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r327 col / rDen col % 65536) + 1144893621147814580974601 * (r815 col / rDen col % 65536) + 1508481887570968697794523 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r337 col / rDen col % 65536) + 1258015384908026198833558 * (r825 col / rDen col % 65536) + 1229948778326720907699850 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r347 col / rDen col % 65536) + 1212545144458053204715440 * (r835 col / rDen col % 65536) + 1263292369937551205713856 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r357 col / rDen col % 65536) + 1175605025164145254075008 * (r845 col / rDen col % 65536) + 1125994752175328123784576 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r367 col / rDen col % 65536) + 1277399076055400650661946 * (r855 col / rDen col % 65536) + 1276214174037650189593136 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r377 col / rDen col % 65536) + 1375243676460499223035444 * (r865 col / rDen col % 65536) + 1127610287395533163155172 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r387 col / rDen col % 65536) + 1150501538950229304083576 * (r875 col / rDen col % 65536) + 1302649385094038977600584 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r397 col / rDen col % 65536) + 1246277980453982860680790 * (r885 col / rDen col % 65536) + 1234891067404792394950112 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r407 col / rDen col % 65536) + 1281010050840165480728704 * (r895 col / rDen col % 65536) + 1035454375439667764306560 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r417 col / rDen col % 65536) + 1086742823656437052731851 * (r905 col / rDen col % 65536) + 936481841850109277667764 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r427 col / rDen col % 65536) + 1262463727342494001281124 * (r915 col / rDen col % 65536) + 1203518389544284370620882 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r437 col / rDen col % 65536) + 1243673949796978641832485 * (r925 col / rDen col % 65536) + 1262605782684579931750078 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r447 col / rDen col % 65536) + 1115403065804931984631759 * (r935 col / rDen col % 65536) + 1209444169259928967642429 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r457 col / rDen col % 65536) + 1206672988506423979154946 * (r945 col / rDen col % 65536) + 1214195777366636526095122 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r467 col / rDen col % 65536) + 1224388731832334307456314 * (r955 col / rDen col % 65536) + 1158158041657121879971678 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r477 col / rDen col % 65536) + 1269795008144292057080522 * (r965 col / rDen col % 65536) + 1157707581647737886384175 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r487 col / rDen col % 65536) + 1301935978468684282297036 * (r975 col / rDen col % 65536) + 1181917196464620230926420 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177391376864543219818958834 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_757 (col : Nat) : specialized757 col = jrNat 757 col := by
  rfl

def alphaSpecial757 (b : Nat) : Nat :=
  sumNat (fun j => (specialized757 (20*b+j) - if 757 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_757 (b : Nat) : alphaPart 757 b = alphaSpecial757 b := by
  unfold alphaPart alphaSpecial757
  simp only [specialized_correct_757]

theorem alpha_part_757_0 : alphaPart 757 0 = 5894306933561569183849317 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_1 : alphaPart 757 1 = 6091023810315222587175542 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_2 : alphaPart 757 2 = 5151470260076839598614567 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_3 : alphaPart 757 3 = 5131998133703298570348270 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_4 : alphaPart 757 4 = 5353025506687893117320958 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_5 : alphaPart 757 5 = 4282676492024946561171802 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_6 : alphaPart 757 6 = 6132974296362089179298548 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_7 : alphaPart 757 7 = 6687928521333233686075237 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_8 : alphaPart 757 8 = 5791840720966069742015532 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_9 : alphaPart 757 9 = 5817270330960616220505048 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_10 : alphaPart 757 10 = 5205070068203782374012199 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_11 : alphaPart 757 11 = 5165722563374774805416836 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_12 : alphaPart 757 12 = 4575950336373373760876672 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_13 : alphaPart 757 13 = 5884400501605934483785621 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_14 : alphaPart 757 14 = 4962896266145182541014776 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_15 : alphaPart 757 15 = 5337518796903925860224986 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_16 : alphaPart 757 16 = 5514282423220757736121018 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_17 : alphaPart 757 17 = 5617680713628858440712338 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_18 : alphaPart 757 18 = 4916078551517173200363395 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_19 : alphaPart 757 19 = 6374269876730578215092570 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_20 : alphaPart 757 20 = 5980797703920693502804368 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_21 : alphaPart 757 21 = 4711157937895297306934806 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_22 : alphaPart 757 22 = 5780718619749892799071069 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_23 : alphaPart 757 23 = 4181238411423535772251560 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_24 : alphaPart 757 24 = 5388878245835618969364701 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_25 : alphaPart 757 25 = 4725061007881946455329813 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_26 : alphaPart 757 26 = 5898777651933626522975805 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_27 : alphaPart 757 27 = 4933637052033864477785001 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_28 : alphaPart 757 28 = 6093681861035996312506816 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_29 : alphaPart 757 29 = 5262554717170753893742384 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_30 : alphaPart 757 30 = 5160646397285248026954811 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_31 : alphaPart 757 31 = 4035333047759820157306266 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_32 : alphaPart 757 32 = 6845027960673025679297745 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_33 : alphaPart 757 33 = 4807520654072930669519774 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_34 : alphaPart 757 34 = 4449619092847096662416264 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_35 : alphaPart 757 35 = 4699497230606816931549882 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_36 : alphaPart 757 36 = 5738437216060396426245733 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_37 : alphaPart 757 37 = 5740823981026544878125788 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_38 : alphaPart 757 38 = 6096021500864487270732688 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_39 : alphaPart 757 39 = 4865401202312717168676594 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_40 : alphaPart 757 40 = 5664011932541210609363380 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_41 : alphaPart 757 41 = 4872441538104192176610348 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_42 : alphaPart 757 42 = 5890981823400278301695005 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_43 : alphaPart 757 43 = 6068420904352695293788506 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_44 : alphaPart 757 44 = 4253969431380367458592674 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_45 : alphaPart 757 45 = 4574176935803526488398492 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_46 : alphaPart 757 46 = 5910775561103309263829226 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_47 : alphaPart 757 47 = 5153229064186684876616463 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_48 : alphaPart 757 48 = 6703774505473995623216834 := by
  rw [alpha_special_eq_757]
  decide +kernel
theorem alpha_part_757_49 : alphaPart 757 49 = 5829119813745737875186314 := by
  rw [alpha_special_eq_757]
  decide +kernel

def alphaValues757 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5894306933561569183849317 else (if b < 2 then 6091023810315222587175542 else 5151470260076839598614567)) else (if b < 4 then 5131998133703298570348270 else (if b < 5 then 5353025506687893117320958 else 4282676492024946561171802))) else (if b < 9 then (if b < 7 then 6132974296362089179298548 else (if b < 8 then 6687928521333233686075237 else 5791840720966069742015532)) else (if b < 10 then 5817270330960616220505048 else (if b < 11 then 5205070068203782374012199 else 5165722563374774805416836)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4575950336373373760876672 else (if b < 14 then 5884400501605934483785621 else 4962896266145182541014776)) else (if b < 16 then 5337518796903925860224986 else (if b < 17 then 5514282423220757736121018 else 5617680713628858440712338))) else (if b < 21 then (if b < 19 then 4916078551517173200363395 else (if b < 20 then 6374269876730578215092570 else 5980797703920693502804368)) else (if b < 23 then (if b < 22 then 4711157937895297306934806 else 5780718619749892799071069) else (if b < 24 then 4181238411423535772251560 else 5388878245835618969364701))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4725061007881946455329813 else (if b < 27 then 5898777651933626522975805 else 4933637052033864477785001)) else (if b < 29 then 6093681861035996312506816 else (if b < 30 then 5262554717170753893742384 else 5160646397285248026954811))) else (if b < 34 then (if b < 32 then 4035333047759820157306266 else (if b < 33 then 6845027960673025679297745 else 4807520654072930669519774)) else (if b < 35 then 4449619092847096662416264 else (if b < 36 then 4699497230606816931549882 else 5738437216060396426245733)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5740823981026544878125788 else (if b < 39 then 6096021500864487270732688 else 4865401202312717168676594)) else (if b < 41 then 5664011932541210609363380 else (if b < 42 then 4872441538104192176610348 else 5890981823400278301695005))) else (if b < 46 then (if b < 44 then 6068420904352695293788506 else (if b < 45 then 4253969431380367458592674 else 4574176935803526488398492)) else (if b < 48 then (if b < 47 then 5910775561103309263829226 else 5153229064186684876616463) else (if b < 49 then 6703774505473995623216834 else 5829119813745737875186314))))))

theorem alpha_row_757 : alphaRow 757 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 757 380000000000000000000000000 alphaValues757
  · intro b
    fin_cases b
    · exact alpha_part_757_0
    · exact alpha_part_757_1
    · exact alpha_part_757_2
    · exact alpha_part_757_3
    · exact alpha_part_757_4
    · exact alpha_part_757_5
    · exact alpha_part_757_6
    · exact alpha_part_757_7
    · exact alpha_part_757_8
    · exact alpha_part_757_9
    · exact alpha_part_757_10
    · exact alpha_part_757_11
    · exact alpha_part_757_12
    · exact alpha_part_757_13
    · exact alpha_part_757_14
    · exact alpha_part_757_15
    · exact alpha_part_757_16
    · exact alpha_part_757_17
    · exact alpha_part_757_18
    · exact alpha_part_757_19
    · exact alpha_part_757_20
    · exact alpha_part_757_21
    · exact alpha_part_757_22
    · exact alpha_part_757_23
    · exact alpha_part_757_24
    · exact alpha_part_757_25
    · exact alpha_part_757_26
    · exact alpha_part_757_27
    · exact alpha_part_757_28
    · exact alpha_part_757_29
    · exact alpha_part_757_30
    · exact alpha_part_757_31
    · exact alpha_part_757_32
    · exact alpha_part_757_33
    · exact alpha_part_757_34
    · exact alpha_part_757_35
    · exact alpha_part_757_36
    · exact alpha_part_757_37
    · exact alpha_part_757_38
    · exact alpha_part_757_39
    · exact alpha_part_757_40
    · exact alpha_part_757_41
    · exact alpha_part_757_42
    · exact alpha_part_757_43
    · exact alpha_part_757_44
    · exact alpha_part_757_45
    · exact alpha_part_757_46
    · exact alpha_part_757_47
    · exact alpha_part_757_48
    · exact alpha_part_757_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
