module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized57 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176921387824894801090788216 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_57 (col : Nat) : specialized57 col = jrNat 57 col := by
  rfl

def alphaSpecial57 (b : Nat) : Nat :=
  sumNat (fun j => (specialized57 (20*b+j) - if 57 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_57 (b : Nat) : alphaPart 57 b = alphaSpecial57 b := by
  unfold alphaPart alphaSpecial57
  simp only [specialized_correct_57]

theorem alpha_part_57_0 : alphaPart 57 0 = 6645770590641720323725337 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_1 : alphaPart 57 1 = 5820378959683962479861891 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_2 : alphaPart 57 2 = 3474494209169014994343083 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_3 : alphaPart 57 3 = 5281044472165108819356681 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_4 : alphaPart 57 4 = 4885068809850080775550238 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_5 : alphaPart 57 5 = 4307690416701335752059258 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_6 : alphaPart 57 6 = 6846905342900695433496849 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_7 : alphaPart 57 7 = 6710896995429590133393910 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_8 : alphaPart 57 8 = 4851031380069678222518156 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_9 : alphaPart 57 9 = 4839115138195322861732820 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_10 : alphaPart 57 10 = 6129983768882923853688651 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_11 : alphaPart 57 11 = 4886935451783962165531753 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_12 : alphaPart 57 12 = 5143107455001798392083046 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_13 : alphaPart 57 13 = 7594926150483925124074172 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_14 : alphaPart 57 14 = 5162607884449777935059035 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_15 : alphaPart 57 15 = 6617268202344791886244372 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_16 : alphaPart 57 16 = 7693325356061036288285948 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_17 : alphaPart 57 17 = 4847397874201188732671013 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_18 : alphaPart 57 18 = 5275603509303423295387579 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_19 : alphaPart 57 19 = 5132089600004474867837165 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_20 : alphaPart 57 20 = 4928399308140152196073945 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_21 : alphaPart 57 21 = 7232863093670719541129148 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_22 : alphaPart 57 22 = 5472826023956379448126964 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_23 : alphaPart 57 23 = 5188857063667667753569603 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_24 : alphaPart 57 24 = 4964529620101124240568191 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_25 : alphaPart 57 25 = 6348281470749660508257682 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_26 : alphaPart 57 26 = 3237848973588154771110718 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_27 : alphaPart 57 27 = 4872001564340386793965033 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_28 : alphaPart 57 28 = 3887783071430535803009676 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_29 : alphaPart 57 29 = 6447491853796254777225942 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_30 : alphaPart 57 30 = 4527447865222798800974177 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_31 : alphaPart 57 31 = 4148928299337222549602199 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_32 : alphaPart 57 32 = 4446286117927469151028624 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_33 : alphaPart 57 33 = 5476970080896730540663738 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_34 : alphaPart 57 34 = 4840475349589867140352663 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_35 : alphaPart 57 35 = 7052207800536204906548701 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_36 : alphaPart 57 36 = 4144167886733144327375630 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_37 : alphaPart 57 37 = 6345494947870149508675313 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_38 : alphaPart 57 38 = 5588930815238486761567643 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_39 : alphaPart 57 39 = 4511923908130554113310736 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_40 : alphaPart 57 40 = 4780484520580012739083633 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_41 : alphaPart 57 41 = 5544082091176588194398224 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_42 : alphaPart 57 42 = 6290108202487983595564390 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_43 : alphaPart 57 43 = 7830461642975505667179868 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_44 : alphaPart 57 44 = 5346826194408030589551826 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_45 : alphaPart 57 45 = 5430280130712701095059757 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_46 : alphaPart 57 46 = 5718293590491793304788026 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_47 : alphaPart 57 47 = 5328585418650007402724583 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_48 : alphaPart 57 48 = 3887954756078056449199985 := by
  rw [alpha_special_eq_57]
  decide +kernel
theorem alpha_part_57_49 : alphaPart 57 49 = 6279683034756101411064190 := by
  rw [alpha_special_eq_57]
  decide +kernel

def alphaValues57 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6645770590641720323725337 else (if b < 2 then 5820378959683962479861891 else 3474494209169014994343083)) else (if b < 4 then 5281044472165108819356681 else (if b < 5 then 4885068809850080775550238 else 4307690416701335752059258))) else (if b < 9 then (if b < 7 then 6846905342900695433496849 else (if b < 8 then 6710896995429590133393910 else 4851031380069678222518156)) else (if b < 10 then 4839115138195322861732820 else (if b < 11 then 6129983768882923853688651 else 4886935451783962165531753)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5143107455001798392083046 else (if b < 14 then 7594926150483925124074172 else 5162607884449777935059035)) else (if b < 16 then 6617268202344791886244372 else (if b < 17 then 7693325356061036288285948 else 4847397874201188732671013))) else (if b < 21 then (if b < 19 then 5275603509303423295387579 else (if b < 20 then 5132089600004474867837165 else 4928399308140152196073945)) else (if b < 23 then (if b < 22 then 7232863093670719541129148 else 5472826023956379448126964) else (if b < 24 then 5188857063667667753569603 else 4964529620101124240568191))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6348281470749660508257682 else (if b < 27 then 3237848973588154771110718 else 4872001564340386793965033)) else (if b < 29 then 3887783071430535803009676 else (if b < 30 then 6447491853796254777225942 else 4527447865222798800974177))) else (if b < 34 then (if b < 32 then 4148928299337222549602199 else (if b < 33 then 4446286117927469151028624 else 5476970080896730540663738)) else (if b < 35 then 4840475349589867140352663 else (if b < 36 then 7052207800536204906548701 else 4144167886733144327375630)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6345494947870149508675313 else (if b < 39 then 5588930815238486761567643 else 4511923908130554113310736)) else (if b < 41 then 4780484520580012739083633 else (if b < 42 then 5544082091176588194398224 else 6290108202487983595564390))) else (if b < 46 then (if b < 44 then 7830461642975505667179868 else (if b < 45 then 5346826194408030589551826 else 5430280130712701095059757)) else (if b < 48 then (if b < 47 then 5718293590491793304788026 else 5328585418650007402724583) else (if b < 49 then 3887954756078056449199985 else 6279683034756101411064190))))))

theorem alpha_row_57 : alphaRow 57 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 57 380000000000000000000000000 alphaValues57
  · intro b
    fin_cases b
    · exact alpha_part_57_0
    · exact alpha_part_57_1
    · exact alpha_part_57_2
    · exact alpha_part_57_3
    · exact alpha_part_57_4
    · exact alpha_part_57_5
    · exact alpha_part_57_6
    · exact alpha_part_57_7
    · exact alpha_part_57_8
    · exact alpha_part_57_9
    · exact alpha_part_57_10
    · exact alpha_part_57_11
    · exact alpha_part_57_12
    · exact alpha_part_57_13
    · exact alpha_part_57_14
    · exact alpha_part_57_15
    · exact alpha_part_57_16
    · exact alpha_part_57_17
    · exact alpha_part_57_18
    · exact alpha_part_57_19
    · exact alpha_part_57_20
    · exact alpha_part_57_21
    · exact alpha_part_57_22
    · exact alpha_part_57_23
    · exact alpha_part_57_24
    · exact alpha_part_57_25
    · exact alpha_part_57_26
    · exact alpha_part_57_27
    · exact alpha_part_57_28
    · exact alpha_part_57_29
    · exact alpha_part_57_30
    · exact alpha_part_57_31
    · exact alpha_part_57_32
    · exact alpha_part_57_33
    · exact alpha_part_57_34
    · exact alpha_part_57_35
    · exact alpha_part_57_36
    · exact alpha_part_57_37
    · exact alpha_part_57_38
    · exact alpha_part_57_39
    · exact alpha_part_57_40
    · exact alpha_part_57_41
    · exact alpha_part_57_42
    · exact alpha_part_57_43
    · exact alpha_part_57_44
    · exact alpha_part_57_45
    · exact alpha_part_57_46
    · exact alpha_part_57_47
    · exact alpha_part_57_48
    · exact alpha_part_57_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
