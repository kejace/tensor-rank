module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized857 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 175758912642260398706703493 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_857 (col : Nat) : specialized857 col = jrNat 857 col := by
  rfl

def alphaSpecial857 (b : Nat) : Nat :=
  sumNat (fun j => (specialized857 (20*b+j) - if 857 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_857 (b : Nat) : alphaPart 857 b = alphaSpecial857 b := by
  unfold alphaPart alphaSpecial857
  simp only [specialized_correct_857]

theorem alpha_part_857_0 : alphaPart 857 0 = 4317444919696965239273658 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_1 : alphaPart 857 1 = 3920067884957016291159063 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_2 : alphaPart 857 2 = 4266733887874785929156123 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_3 : alphaPart 857 3 = 4712098760902195529353918 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_4 : alphaPart 857 4 = 7255166311392173050491075 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_5 : alphaPart 857 5 = 4524179064936415316486186 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_6 : alphaPart 857 6 = 4545590630792972040428280 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_7 : alphaPart 857 7 = 5674070477401966270383698 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_8 : alphaPart 857 8 = 7238701614999936336515495 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_9 : alphaPart 857 9 = 5079166239833930669604988 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_10 : alphaPart 857 10 = 4674754291426895600652876 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_11 : alphaPart 857 11 = 3772920312714335207991431 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_12 : alphaPart 857 12 = 4870459930828702225445282 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_13 : alphaPart 857 13 = 4401143778893328483740097 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_14 : alphaPart 857 14 = 3321758829961097889492783 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_15 : alphaPart 857 15 = 4279650239487836037341279 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_16 : alphaPart 857 16 = 4007925607913773016117214 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_17 : alphaPart 857 17 = 5522524766992437877918334 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_18 : alphaPart 857 18 = 3676936219678629477472785 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_19 : alphaPart 857 19 = 5552419191188225225848837 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_20 : alphaPart 857 20 = 5095051204266948817279159 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_21 : alphaPart 857 21 = 5760033031803632291977308 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_22 : alphaPart 857 22 = 4399270265777143202509006 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_23 : alphaPart 857 23 = 5404761576385558622827948 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_24 : alphaPart 857 24 = 4770717701862352295995867 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_25 : alphaPart 857 25 = 4247578155215564872400118 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_26 : alphaPart 857 26 = 4774531923021502279888509 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_27 : alphaPart 857 27 = 4292772010693993175247049 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_28 : alphaPart 857 28 = 6072807729444633814641381 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_29 : alphaPart 857 29 = 6285361161378839566751702 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_30 : alphaPart 857 30 = 5053582514110039935599579 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_31 : alphaPart 857 31 = 4339166545946539411460506 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_32 : alphaPart 857 32 = 5243979161320947905249997 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_33 : alphaPart 857 33 = 4572270646518848493037949 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_34 : alphaPart 857 34 = 5057489427235387014552210 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_35 : alphaPart 857 35 = 4955494091653380059330771 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_36 : alphaPart 857 36 = 6506351540576047955617286 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_37 : alphaPart 857 37 = 3570874368213760808209757 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_38 : alphaPart 857 38 = 6330299317490047046141094 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_39 : alphaPart 857 39 = 6027521462389020056489510 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_40 : alphaPart 857 40 = 5846815258993326878482816 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_41 : alphaPart 857 41 = 4400792724038801157700248 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_42 : alphaPart 857 42 = 6030623174407484215320910 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_43 : alphaPart 857 43 = 4295847701334985571625307 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_44 : alphaPart 857 44 = 5678482505372914888501338 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_45 : alphaPart 857 45 = 5820219699444873274950066 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_46 : alphaPart 857 46 = 4090257342131615453998329 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_47 : alphaPart 857 47 = 6331555811451229607062029 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_48 : alphaPart 857 48 = 5330731542630052042163626 := by
  rw [alpha_special_eq_857]
  decide +kernel
theorem alpha_part_857_49 : alphaPart 857 49 = 5502447705879845342703794 := by
  rw [alpha_special_eq_857]
  decide +kernel

def alphaValues857 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4317444919696965239273658 else (if b < 2 then 3920067884957016291159063 else 4266733887874785929156123)) else (if b < 4 then 4712098760902195529353918 else (if b < 5 then 7255166311392173050491075 else 4524179064936415316486186))) else (if b < 9 then (if b < 7 then 4545590630792972040428280 else (if b < 8 then 5674070477401966270383698 else 7238701614999936336515495)) else (if b < 10 then 5079166239833930669604988 else (if b < 11 then 4674754291426895600652876 else 3772920312714335207991431)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4870459930828702225445282 else (if b < 14 then 4401143778893328483740097 else 3321758829961097889492783)) else (if b < 16 then 4279650239487836037341279 else (if b < 17 then 4007925607913773016117214 else 5522524766992437877918334))) else (if b < 21 then (if b < 19 then 3676936219678629477472785 else (if b < 20 then 5552419191188225225848837 else 5095051204266948817279159)) else (if b < 23 then (if b < 22 then 5760033031803632291977308 else 4399270265777143202509006) else (if b < 24 then 5404761576385558622827948 else 4770717701862352295995867))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4247578155215564872400118 else (if b < 27 then 4774531923021502279888509 else 4292772010693993175247049)) else (if b < 29 then 6072807729444633814641381 else (if b < 30 then 6285361161378839566751702 else 5053582514110039935599579))) else (if b < 34 then (if b < 32 then 4339166545946539411460506 else (if b < 33 then 5243979161320947905249997 else 4572270646518848493037949)) else (if b < 35 then 5057489427235387014552210 else (if b < 36 then 4955494091653380059330771 else 6506351540576047955617286)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3570874368213760808209757 else (if b < 39 then 6330299317490047046141094 else 6027521462389020056489510)) else (if b < 41 then 5846815258993326878482816 else (if b < 42 then 4400792724038801157700248 else 6030623174407484215320910))) else (if b < 46 then (if b < 44 then 4295847701334985571625307 else (if b < 45 then 5678482505372914888501338 else 5820219699444873274950066)) else (if b < 48 then (if b < 47 then 4090257342131615453998329 else 6331555811451229607062029) else (if b < 49 then 5330731542630052042163626 else 5502447705879845342703794))))))

theorem alpha_row_857 : alphaRow 857 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 857 380000000000000000000000000 alphaValues857
  · intro b
    fin_cases b
    · exact alpha_part_857_0
    · exact alpha_part_857_1
    · exact alpha_part_857_2
    · exact alpha_part_857_3
    · exact alpha_part_857_4
    · exact alpha_part_857_5
    · exact alpha_part_857_6
    · exact alpha_part_857_7
    · exact alpha_part_857_8
    · exact alpha_part_857_9
    · exact alpha_part_857_10
    · exact alpha_part_857_11
    · exact alpha_part_857_12
    · exact alpha_part_857_13
    · exact alpha_part_857_14
    · exact alpha_part_857_15
    · exact alpha_part_857_16
    · exact alpha_part_857_17
    · exact alpha_part_857_18
    · exact alpha_part_857_19
    · exact alpha_part_857_20
    · exact alpha_part_857_21
    · exact alpha_part_857_22
    · exact alpha_part_857_23
    · exact alpha_part_857_24
    · exact alpha_part_857_25
    · exact alpha_part_857_26
    · exact alpha_part_857_27
    · exact alpha_part_857_28
    · exact alpha_part_857_29
    · exact alpha_part_857_30
    · exact alpha_part_857_31
    · exact alpha_part_857_32
    · exact alpha_part_857_33
    · exact alpha_part_857_34
    · exact alpha_part_857_35
    · exact alpha_part_857_36
    · exact alpha_part_857_37
    · exact alpha_part_857_38
    · exact alpha_part_857_39
    · exact alpha_part_857_40
    · exact alpha_part_857_41
    · exact alpha_part_857_42
    · exact alpha_part_857_43
    · exact alpha_part_857_44
    · exact alpha_part_857_45
    · exact alpha_part_857_46
    · exact alpha_part_857_47
    · exact alpha_part_857_48
    · exact alpha_part_857_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
