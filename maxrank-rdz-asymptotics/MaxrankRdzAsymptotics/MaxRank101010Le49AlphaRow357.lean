module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized357 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176458668649490335072477918 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_357 (col : Nat) : specialized357 col = jrNat 357 col := by
  rfl

def alphaSpecial357 (b : Nat) : Nat :=
  sumNat (fun j => (specialized357 (20*b+j) - if 357 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_357 (b : Nat) : alphaPart 357 b = alphaSpecial357 b := by
  unfold alphaPart alphaSpecial357
  simp only [specialized_correct_357]

theorem alpha_part_357_0 : alphaPart 357 0 = 5122033536680397473201385 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_1 : alphaPart 357 1 = 6469864263370677108259688 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_2 : alphaPart 357 2 = 5984649165495944586523821 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_3 : alphaPart 357 3 = 5353899333117385834778461 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_4 : alphaPart 357 4 = 6240178920275686785209984 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_5 : alphaPart 357 5 = 4818898964973978368166016 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_6 : alphaPart 357 6 = 5593142092452264065751001 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_7 : alphaPart 357 7 = 5613375105778195601361933 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_8 : alphaPart 357 8 = 5492484192615659627127253 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_9 : alphaPart 357 9 = 6567633746479441252599830 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_10 : alphaPart 357 10 = 5688145905715891695429368 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_11 : alphaPart 357 11 = 5459849090676664101318837 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_12 : alphaPart 357 12 = 4844538932509274849140393 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_13 : alphaPart 357 13 = 5489993414377549586795879 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_14 : alphaPart 357 14 = 6400631404771269020218645 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_15 : alphaPart 357 15 = 6219734461445899534546603 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_16 : alphaPart 357 16 = 5176843439224277274352045 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_17 : alphaPart 357 17 = 5123516187873570584713180 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_18 : alphaPart 357 18 = 7064019939673867179677695 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_19 : alphaPart 357 19 = 4627441272574721110184788 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_20 : alphaPart 357 20 = 6507041351474698303747102 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_21 : alphaPart 357 21 = 4412161264996667933167659 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_22 : alphaPart 357 22 = 6033232390159346421419143 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_23 : alphaPart 357 23 = 4519029838656576461314955 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_24 : alphaPart 357 24 = 5106320898047717636966633 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_25 : alphaPart 357 25 = 6556448948048022972183149 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_26 : alphaPart 357 26 = 5067322895715190288641656 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_27 : alphaPart 357 27 = 6527892701245648940705386 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_28 : alphaPart 357 28 = 4613709215075060112843409 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_29 : alphaPart 357 29 = 4016930882781109504220629 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_30 : alphaPart 357 30 = 6621307729500763707684418 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_31 : alphaPart 357 31 = 5615914466831084992869696 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_32 : alphaPart 357 32 = 4612046209437579770275272 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_33 : alphaPart 357 33 = 4595825565556830869325618 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_34 : alphaPart 357 34 = 6188647539643572262955590 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_35 : alphaPart 357 35 = 4896464253048290736071220 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_36 : alphaPart 357 36 = 6775433884554759922058486 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_37 : alphaPart 357 37 = 5360418633648045842505598 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_38 : alphaPart 357 38 = 6213642430767165629211071 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_39 : alphaPart 357 39 = 4834562255100817766289258 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_40 : alphaPart 357 40 = 5041726950944797748523019 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_41 : alphaPart 357 41 = 4846777668735853010572066 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_42 : alphaPart 357 42 = 6517243501988454223869437 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_43 : alphaPart 357 43 = 6228865362797973910803950 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_44 : alphaPart 357 44 = 4735645090612555632473912 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_45 : alphaPart 357 45 = 6657456327687837321177030 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_46 : alphaPart 357 46 = 6354611936325455995576281 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_47 : alphaPart 357 47 = 6125960711235321758368890 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_48 : alphaPart 357 48 = 6560135468212795034560326 := by
  rw [alpha_special_eq_357]
  decide +kernel
theorem alpha_part_357_49 : alphaPart 357 49 = 4519095477791552959541354 := by
  rw [alpha_special_eq_357]
  decide +kernel

def alphaValues357 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5122033536680397473201385 else (if b < 2 then 6469864263370677108259688 else 5984649165495944586523821)) else (if b < 4 then 5353899333117385834778461 else (if b < 5 then 6240178920275686785209984 else 4818898964973978368166016))) else (if b < 9 then (if b < 7 then 5593142092452264065751001 else (if b < 8 then 5613375105778195601361933 else 5492484192615659627127253)) else (if b < 10 then 6567633746479441252599830 else (if b < 11 then 5688145905715891695429368 else 5459849090676664101318837)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4844538932509274849140393 else (if b < 14 then 5489993414377549586795879 else 6400631404771269020218645)) else (if b < 16 then 6219734461445899534546603 else (if b < 17 then 5176843439224277274352045 else 5123516187873570584713180))) else (if b < 21 then (if b < 19 then 7064019939673867179677695 else (if b < 20 then 4627441272574721110184788 else 6507041351474698303747102)) else (if b < 23 then (if b < 22 then 4412161264996667933167659 else 6033232390159346421419143) else (if b < 24 then 4519029838656576461314955 else 5106320898047717636966633))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6556448948048022972183149 else (if b < 27 then 5067322895715190288641656 else 6527892701245648940705386)) else (if b < 29 then 4613709215075060112843409 else (if b < 30 then 4016930882781109504220629 else 6621307729500763707684418))) else (if b < 34 then (if b < 32 then 5615914466831084992869696 else (if b < 33 then 4612046209437579770275272 else 4595825565556830869325618)) else (if b < 35 then 6188647539643572262955590 else (if b < 36 then 4896464253048290736071220 else 6775433884554759922058486)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5360418633648045842505598 else (if b < 39 then 6213642430767165629211071 else 4834562255100817766289258)) else (if b < 41 then 5041726950944797748523019 else (if b < 42 then 4846777668735853010572066 else 6517243501988454223869437))) else (if b < 46 then (if b < 44 then 6228865362797973910803950 else (if b < 45 then 4735645090612555632473912 else 6657456327687837321177030)) else (if b < 48 then (if b < 47 then 6354611936325455995576281 else 6125960711235321758368890) else (if b < 49 then 6560135468212795034560326 else 4519095477791552959541354))))))

theorem alpha_row_357 : alphaRow 357 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 357 380000000000000000000000000 alphaValues357
  · intro b
    fin_cases b
    · exact alpha_part_357_0
    · exact alpha_part_357_1
    · exact alpha_part_357_2
    · exact alpha_part_357_3
    · exact alpha_part_357_4
    · exact alpha_part_357_5
    · exact alpha_part_357_6
    · exact alpha_part_357_7
    · exact alpha_part_357_8
    · exact alpha_part_357_9
    · exact alpha_part_357_10
    · exact alpha_part_357_11
    · exact alpha_part_357_12
    · exact alpha_part_357_13
    · exact alpha_part_357_14
    · exact alpha_part_357_15
    · exact alpha_part_357_16
    · exact alpha_part_357_17
    · exact alpha_part_357_18
    · exact alpha_part_357_19
    · exact alpha_part_357_20
    · exact alpha_part_357_21
    · exact alpha_part_357_22
    · exact alpha_part_357_23
    · exact alpha_part_357_24
    · exact alpha_part_357_25
    · exact alpha_part_357_26
    · exact alpha_part_357_27
    · exact alpha_part_357_28
    · exact alpha_part_357_29
    · exact alpha_part_357_30
    · exact alpha_part_357_31
    · exact alpha_part_357_32
    · exact alpha_part_357_33
    · exact alpha_part_357_34
    · exact alpha_part_357_35
    · exact alpha_part_357_36
    · exact alpha_part_357_37
    · exact alpha_part_357_38
    · exact alpha_part_357_39
    · exact alpha_part_357_40
    · exact alpha_part_357_41
    · exact alpha_part_357_42
    · exact alpha_part_357_43
    · exact alpha_part_357_44
    · exact alpha_part_357_45
    · exact alpha_part_357_46
    · exact alpha_part_357_47
    · exact alpha_part_357_48
    · exact alpha_part_357_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
