module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized657 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r6 col / rDen col % 65536) + 1331652956830799266193128 * (r495 col / rDen col % 65536) + 1163546709806772472086238 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r16 col / rDen col % 65536) + 1253116018981058658527952 * (r505 col / rDen col % 65536) + 1427278492332639941485200 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r26 col / rDen col % 65536) + 1257151047794355434883691 * (r515 col / rDen col % 65536) + 1144172784664708055440861 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r36 col / rDen col % 65536) + 1198036587774211314528600 * (r525 col / rDen col % 65536) + 1165637945985789346525044 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r46 col / rDen col % 65536) + 1030992676135127638004656 * (r535 col / rDen col % 65536) + 1171732602766912739818576 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r56 col / rDen col % 65536) + 1268424566938020981055000 * (r545 col / rDen col % 65536) + 1131277542610978533559026 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r66 col / rDen col % 65536) + 1269453414348917429239851 * (r555 col / rDen col % 65536) + 1178002375792875462777749 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r76 col / rDen col % 65536) + 1196214120780854924040366 * (r565 col / rDen col % 65536) + 1219018644430707952979078 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r86 col / rDen col % 65536) + 1245380552669024476131626 * (r575 col / rDen col % 65536) + 1282285556751587177329706 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r96 col / rDen col % 65536) + 1210671941463217332597717 * (r585 col / rDen col % 65536) + 1210296376807301078494512 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r106 col / rDen col % 65536) + 1182304788048000355428526 * (r595 col / rDen col % 65536) + 1292760994319944023291176 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r116 col / rDen col % 65536) + 804915559065626397942044 * (r605 col / rDen col % 65536) + 1367998234386916101038752 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r126 col / rDen col % 65536) + 1297769513953484979003496 * (r615 col / rDen col % 65536) + 1218008980987768763268116 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r136 col / rDen col % 65536) + 1249324585561588088382410 * (r625 col / rDen col % 65536) + 1165676508781528960523667 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r146 col / rDen col % 65536) + 1314508914492752295020619 * (r635 col / rDen col % 65536) + 1182522218498428817649320 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r156 col / rDen col % 65536) + 1195438417421907127785281 * (r645 col / rDen col % 65536) + 1200238680652355983041666 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r166 col / rDen col % 65536) + 1160668960880434582270144 * (r655 col / rDen col % 65536) + 1201317175580661472984582 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r176 col / rDen col % 65536) + 1165736100866241454461460 * (r665 col / rDen col % 65536) + 1189340852555711787087720 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r186 col / rDen col % 65536) + 1371936370745681617749826 * (r675 col / rDen col % 65536) + 1235391563341252034456176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r196 col / rDen col % 65536) + 1197333174720080187240320 * (r685 col / rDen col % 65536) + 1207291946096661026720768 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r206 col / rDen col % 65536) + 1239531480666453994894788 * (r695 col / rDen col % 65536) + 1095090265873412508245151 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r216 col / rDen col % 65536) + 1282409997661271824721712 * (r705 col / rDen col % 65536) + 1199443173101183564455272 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r226 col / rDen col % 65536) + 1208473744153013601545168 * (r715 col / rDen col % 65536) + 1213319386685003443193532 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r236 col / rDen col % 65536) + 1108134428785353425569687 * (r725 col / rDen col % 65536) + 1181016860540424513920940 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r246 col / rDen col % 65536) + 1241090667527597769773482 * (r735 col / rDen col % 65536) + 1206591327160048200765454 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r256 col / rDen col % 65536) + 1187733851210661548174506 * (r745 col / rDen col % 65536) + 1160199624200344111551496 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r266 col / rDen col % 65536) + 1207062346021832227362304 * (r755 col / rDen col % 65536) + 1202689916416540579059406 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r276 col / rDen col % 65536) + 1219093151793035682686326 * (r765 col / rDen col % 65536) + 1198144985545610818893076 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r286 col / rDen col % 65536) + 1212712689016276628827015 * (r775 col / rDen col % 65536) + 1269329298609073417608433 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r296 col / rDen col % 65536) + 1086567505228621657568762 * (r785 col / rDen col % 65536) + 1283526766120464286033290 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r306 col / rDen col % 65536) + 1201653882700649503077416 * (r795 col / rDen col % 65536) + 1210008567392223271481016 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r316 col / rDen col % 65536) + 1203820518179286616570618 * (r805 col / rDen col % 65536) + 1159386869018787237219688 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r326 col / rDen col % 65536) + 1216149499106667024844076 * (r815 col / rDen col % 65536) + 1175131930342918937431172 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r336 col / rDen col % 65536) + 1107835104922683844525116 * (r825 col / rDen col % 65536) + 1165632995397453364778756 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r346 col / rDen col % 65536) + 1202985000904633095770329 * (r835 col / rDen col % 65536) + 1119687678986499068134036 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r356 col / rDen col % 65536) + 1187258540554480706900992 * (r845 col / rDen col % 65536) + 1154998816654553242725376 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r366 col / rDen col % 65536) + 817933823463503009722354 * (r855 col / rDen col % 65536) + 824699781871870627396720 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r376 col / rDen col % 65536) + 1342597442392095023736436 * (r865 col / rDen col % 65536) + 1143571567492363552591396 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r386 col / rDen col % 65536) + 1168205525633257264090201 * (r875 col / rDen col % 65536) + 1274248851338825233929679 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r396 col / rDen col % 65536) + 1267473555997066359113962 * (r885 col / rDen col % 65536) + 1249625111129819608759840 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r406 col / rDen col % 65536) + 1203697497230904590561308 * (r895 col / rDen col % 65536) + 1221507831229336973229772 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r416 col / rDen col % 65536) + 1227496131235363781332351 * (r905 col / rDen col % 65536) + 1250333951135735521868644 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r426 col / rDen col % 65536) + 1359622517147393357317264 * (r915 col / rDen col % 65536) + 1193705167775143787712712 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r436 col / rDen col % 65536) + 1175811513015916724840916 * (r925 col / rDen col % 65536) + 1157769836660218541963896 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r446 col / rDen col % 65536) + 1052265432802548487366852 * (r935 col / rDen col % 65536) + 1209794109443880870798092 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r456 col / rDen col % 65536) + 1199005068109908952654851 * (r945 col / rDen col % 65536) + 1232133037016599155105691 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r466 col / rDen col % 65536) + 1192622132534926235890796 * (r955 col / rDen col % 65536) + 1262454026584808784445156 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r476 col / rDen col % 65536) + 1034589892537409025710058 * (r965 col / rDen col % 65536) + 1355620382412493392392159 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r486 col / rDen col % 65536) + 1175000152504500387687546 * (r975 col / rDen col % 65536) + 1218777276373539684438774 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176008610859603548063208826 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_657 (col : Nat) : specialized657 col = jrNat 657 col := by
  rfl

def alphaSpecial657 (b : Nat) : Nat :=
  sumNat (fun j => (specialized657 (20*b+j) - if 657 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_657 (b : Nat) : alphaPart 657 b = alphaSpecial657 b := by
  unfold alphaPart alphaSpecial657
  simp only [specialized_correct_657]

theorem alpha_part_657_0 : alphaPart 657 0 = 4975185826899107038631203 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_1 : alphaPart 657 1 = 5108582320819688965983241 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_2 : alphaPart 657 2 = 6868430425778749267677009 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_3 : alphaPart 657 3 = 5590700629429040587839473 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_4 : alphaPart 657 4 = 4259902133423039574727522 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_5 : alphaPart 657 5 = 4528689807392932549813394 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_6 : alphaPart 657 6 = 5129656509786136691031278 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_7 : alphaPart 657 7 = 5553310638238333946323282 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_8 : alphaPart 657 8 = 5823364271173754834182944 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_9 : alphaPart 657 9 = 5634124020950915330735207 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_10 : alphaPart 657 10 = 6636584022101702079821966 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_11 : alphaPart 657 11 = 4910984064237387025866700 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_12 : alphaPart 657 12 = 7623497534818865490747107 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_13 : alphaPart 657 13 = 5652833375008553587869547 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_14 : alphaPart 657 14 = 6348762645121435662475736 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_15 : alphaPart 657 15 = 6687623325480995278178370 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_16 : alphaPart 657 16 = 6461587154950103686177658 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_17 : alphaPart 657 17 = 5597856504205696980170879 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_18 : alphaPart 657 18 = 5578211994714170207569517 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_19 : alphaPart 657 19 = 5107112123398823146177999 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_20 : alphaPart 657 20 = 5843462622756983290290362 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_21 : alphaPart 657 21 = 5924487013741555894419183 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_22 : alphaPart 657 22 = 4879837483273600008170924 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_23 : alphaPart 657 23 = 3774995037841730338224260 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_24 : alphaPart 657 24 = 5699902919253194525842476 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_25 : alphaPart 657 25 = 5119269738082082675145841 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_26 : alphaPart 657 26 = 5334531853651160395585864 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_27 : alphaPart 657 27 = 4497227753890141744180682 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_28 : alphaPart 657 28 = 6209306620936042592780127 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_29 : alphaPart 657 29 = 4542865131370574842270993 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_30 : alphaPart 657 30 = 5034134259213151091525855 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_31 : alphaPart 657 31 = 5358182503304440857015287 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_32 : alphaPart 657 32 = 5364985720692120269641278 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_33 : alphaPart 657 33 = 6447482566034400669785029 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_34 : alphaPart 657 34 = 5943534822013799131234496 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_35 : alphaPart 657 35 = 4606042891032995614579999 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_36 : alphaPart 657 36 = 5507492453526195411914270 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_37 : alphaPart 657 37 = 4778384120326976962609035 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_38 : alphaPart 657 38 = 7606522559557556302071881 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_39 : alphaPart 657 39 = 5493112618239335109328243 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_40 : alphaPart 657 40 = 4550239965835803269204925 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_41 : alphaPart 657 41 = 4488627681810769729026812 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_42 : alphaPart 657 42 = 4165879438550859361933641 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_43 : alphaPart 657 43 = 5304188996489249118141510 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_44 : alphaPart 657 44 = 5960078260160967083833650 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_45 : alphaPart 657 45 = 3915402906673808016137066 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_46 : alphaPart 657 46 = 5464618150468185948654587 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_47 : alphaPart 657 47 = 5991664259861072983993756 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_48 : alphaPart 657 48 = 3773003941138513136688867 := by
  rw [alpha_special_eq_657]
  decide +kernel
theorem alpha_part_657_49 : alphaPart 657 49 = 3929489300501440021854406 := by
  rw [alpha_special_eq_657]
  decide +kernel

def alphaValues657 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4975185826899107038631203 else (if b < 2 then 5108582320819688965983241 else 6868430425778749267677009)) else (if b < 4 then 5590700629429040587839473 else (if b < 5 then 4259902133423039574727522 else 4528689807392932549813394))) else (if b < 9 then (if b < 7 then 5129656509786136691031278 else (if b < 8 then 5553310638238333946323282 else 5823364271173754834182944)) else (if b < 10 then 5634124020950915330735207 else (if b < 11 then 6636584022101702079821966 else 4910984064237387025866700)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7623497534818865490747107 else (if b < 14 then 5652833375008553587869547 else 6348762645121435662475736)) else (if b < 16 then 6687623325480995278178370 else (if b < 17 then 6461587154950103686177658 else 5597856504205696980170879))) else (if b < 21 then (if b < 19 then 5578211994714170207569517 else (if b < 20 then 5107112123398823146177999 else 5843462622756983290290362)) else (if b < 23 then (if b < 22 then 5924487013741555894419183 else 4879837483273600008170924) else (if b < 24 then 3774995037841730338224260 else 5699902919253194525842476))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5119269738082082675145841 else (if b < 27 then 5334531853651160395585864 else 4497227753890141744180682)) else (if b < 29 then 6209306620936042592780127 else (if b < 30 then 4542865131370574842270993 else 5034134259213151091525855))) else (if b < 34 then (if b < 32 then 5358182503304440857015287 else (if b < 33 then 5364985720692120269641278 else 6447482566034400669785029)) else (if b < 35 then 5943534822013799131234496 else (if b < 36 then 4606042891032995614579999 else 5507492453526195411914270)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4778384120326976962609035 else (if b < 39 then 7606522559557556302071881 else 5493112618239335109328243)) else (if b < 41 then 4550239965835803269204925 else (if b < 42 then 4488627681810769729026812 else 4165879438550859361933641))) else (if b < 46 then (if b < 44 then 5304188996489249118141510 else (if b < 45 then 5960078260160967083833650 else 3915402906673808016137066)) else (if b < 48 then (if b < 47 then 5464618150468185948654587 else 5991664259861072983993756) else (if b < 49 then 3773003941138513136688867 else 3929489300501440021854406))))))

theorem alpha_row_657 : alphaRow 657 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 657 380000000000000000000000000 alphaValues657
  · intro b
    fin_cases b
    · exact alpha_part_657_0
    · exact alpha_part_657_1
    · exact alpha_part_657_2
    · exact alpha_part_657_3
    · exact alpha_part_657_4
    · exact alpha_part_657_5
    · exact alpha_part_657_6
    · exact alpha_part_657_7
    · exact alpha_part_657_8
    · exact alpha_part_657_9
    · exact alpha_part_657_10
    · exact alpha_part_657_11
    · exact alpha_part_657_12
    · exact alpha_part_657_13
    · exact alpha_part_657_14
    · exact alpha_part_657_15
    · exact alpha_part_657_16
    · exact alpha_part_657_17
    · exact alpha_part_657_18
    · exact alpha_part_657_19
    · exact alpha_part_657_20
    · exact alpha_part_657_21
    · exact alpha_part_657_22
    · exact alpha_part_657_23
    · exact alpha_part_657_24
    · exact alpha_part_657_25
    · exact alpha_part_657_26
    · exact alpha_part_657_27
    · exact alpha_part_657_28
    · exact alpha_part_657_29
    · exact alpha_part_657_30
    · exact alpha_part_657_31
    · exact alpha_part_657_32
    · exact alpha_part_657_33
    · exact alpha_part_657_34
    · exact alpha_part_657_35
    · exact alpha_part_657_36
    · exact alpha_part_657_37
    · exact alpha_part_657_38
    · exact alpha_part_657_39
    · exact alpha_part_657_40
    · exact alpha_part_657_41
    · exact alpha_part_657_42
    · exact alpha_part_657_43
    · exact alpha_part_657_44
    · exact alpha_part_657_45
    · exact alpha_part_657_46
    · exact alpha_part_657_47
    · exact alpha_part_657_48
    · exact alpha_part_657_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
