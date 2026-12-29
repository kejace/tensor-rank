module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized827 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176114610048056989876793160 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_827 (col : Nat) : specialized827 col = jrNat 827 col := by
  rfl

def alphaSpecial827 (b : Nat) : Nat :=
  sumNat (fun j => (specialized827 (20*b+j) - if 827 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_827 (b : Nat) : alphaPart 827 b = alphaSpecial827 b := by
  unfold alphaPart alphaSpecial827
  simp only [specialized_correct_827]

theorem alpha_part_827_0 : alphaPart 827 0 = 5114773773835701767485855 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_1 : alphaPart 827 1 = 5686290714955157328689794 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_2 : alphaPart 827 2 = 5298019652138407168897802 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_3 : alphaPart 827 3 = 6202587611050397784901971 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_4 : alphaPart 827 4 = 9061811371311131580033991 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_5 : alphaPart 827 5 = 5773792149485584657659849 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_6 : alphaPart 827 6 = 7585000721525432772784971 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_7 : alphaPart 827 7 = 5398686318335891627905030 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_8 : alphaPart 827 8 = 6011669539063947061854864 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_9 : alphaPart 827 9 = 7206534695845832742193361 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_10 : alphaPart 827 10 = 5651781989831327842781704 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_11 : alphaPart 827 11 = 5519497882060208235585114 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_12 : alphaPart 827 12 = 6397162133439934363517343 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_13 : alphaPart 827 13 = 6131109971472139184773339 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_14 : alphaPart 827 14 = 6308556705570173904221928 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_15 : alphaPart 827 15 = 5219426695004686814741917 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_16 : alphaPart 827 16 = 5418192492508452810529395 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_17 : alphaPart 827 17 = 6223043282224832097794196 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_18 : alphaPart 827 18 = 3957288421564226478421446 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_19 : alphaPart 827 19 = 6394008782552035107891025 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_20 : alphaPart 827 20 = 6861534414556501965735395 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_21 : alphaPart 827 21 = 6583328386217791240746702 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_22 : alphaPart 827 22 = 4801239099107532910275959 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_23 : alphaPart 827 23 = 7585502008215881080359421 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_24 : alphaPart 827 24 = 5972106137184078356343027 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_25 : alphaPart 827 25 = 6034651377354268053563479 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_26 : alphaPart 827 26 = 4325592039986256813408777 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_27 : alphaPart 827 27 = 5297010339513211197446930 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_28 : alphaPart 827 28 = 7833865290877898555642727 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_29 : alphaPart 827 29 = 5167067969806853831836973 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_30 : alphaPart 827 30 = 4721337885281522694936824 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_31 : alphaPart 827 31 = 6805337859326236444380895 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_32 : alphaPart 827 32 = 6114844586398621716406243 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_33 : alphaPart 827 33 = 7512121169775645693786892 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_34 : alphaPart 827 34 = 6241544842854013963551257 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_35 : alphaPart 827 35 = 6332376770910805645701850 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_36 : alphaPart 827 36 = 4749301557011707402182062 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_37 : alphaPart 827 37 = 6516115132282135786977764 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_38 : alphaPart 827 38 = 4800136346454244541899402 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_39 : alphaPart 827 39 = 5399471301571635824711608 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_40 : alphaPart 827 40 = 5297840434722714438626055 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_41 : alphaPart 827 41 = 5973405645236864050073113 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_42 : alphaPart 827 42 = 6773094783057998617112573 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_43 : alphaPart 827 43 = 6203192261457838612502129 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_44 : alphaPart 827 44 = 5370491761179765282858603 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_45 : alphaPart 827 45 = 6211074403625608117444366 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_46 : alphaPart 827 46 = 3963386906930119575493866 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_47 : alphaPart 827 47 = 5597089571469454063554053 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_48 : alphaPart 827 48 = 6226371784521699564839254 := by
  rw [alpha_special_eq_827]
  decide +kernel
theorem alpha_part_827_49 : alphaPart 827 49 = 5425078994022022295994872 := by
  rw [alpha_special_eq_827]
  decide +kernel

def alphaValues827 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5114773773835701767485855 else (if b < 2 then 5686290714955157328689794 else 5298019652138407168897802)) else (if b < 4 then 6202587611050397784901971 else (if b < 5 then 9061811371311131580033991 else 5773792149485584657659849))) else (if b < 9 then (if b < 7 then 7585000721525432772784971 else (if b < 8 then 5398686318335891627905030 else 6011669539063947061854864)) else (if b < 10 then 7206534695845832742193361 else (if b < 11 then 5651781989831327842781704 else 5519497882060208235585114)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6397162133439934363517343 else (if b < 14 then 6131109971472139184773339 else 6308556705570173904221928)) else (if b < 16 then 5219426695004686814741917 else (if b < 17 then 5418192492508452810529395 else 6223043282224832097794196))) else (if b < 21 then (if b < 19 then 3957288421564226478421446 else (if b < 20 then 6394008782552035107891025 else 6861534414556501965735395)) else (if b < 23 then (if b < 22 then 6583328386217791240746702 else 4801239099107532910275959) else (if b < 24 then 7585502008215881080359421 else 5972106137184078356343027))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6034651377354268053563479 else (if b < 27 then 4325592039986256813408777 else 5297010339513211197446930)) else (if b < 29 then 7833865290877898555642727 else (if b < 30 then 5167067969806853831836973 else 4721337885281522694936824))) else (if b < 34 then (if b < 32 then 6805337859326236444380895 else (if b < 33 then 6114844586398621716406243 else 7512121169775645693786892)) else (if b < 35 then 6241544842854013963551257 else (if b < 36 then 6332376770910805645701850 else 4749301557011707402182062)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6516115132282135786977764 else (if b < 39 then 4800136346454244541899402 else 5399471301571635824711608)) else (if b < 41 then 5297840434722714438626055 else (if b < 42 then 5973405645236864050073113 else 6773094783057998617112573))) else (if b < 46 then (if b < 44 then 6203192261457838612502129 else (if b < 45 then 5370491761179765282858603 else 6211074403625608117444366)) else (if b < 48 then (if b < 47 then 3963386906930119575493866 else 5597089571469454063554053) else (if b < 49 then 6226371784521699564839254 else 5425078994022022295994872))))))

theorem alpha_row_827 : alphaRow 827 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 827 380000000000000000000000000 alphaValues827
  · intro b
    fin_cases b
    · exact alpha_part_827_0
    · exact alpha_part_827_1
    · exact alpha_part_827_2
    · exact alpha_part_827_3
    · exact alpha_part_827_4
    · exact alpha_part_827_5
    · exact alpha_part_827_6
    · exact alpha_part_827_7
    · exact alpha_part_827_8
    · exact alpha_part_827_9
    · exact alpha_part_827_10
    · exact alpha_part_827_11
    · exact alpha_part_827_12
    · exact alpha_part_827_13
    · exact alpha_part_827_14
    · exact alpha_part_827_15
    · exact alpha_part_827_16
    · exact alpha_part_827_17
    · exact alpha_part_827_18
    · exact alpha_part_827_19
    · exact alpha_part_827_20
    · exact alpha_part_827_21
    · exact alpha_part_827_22
    · exact alpha_part_827_23
    · exact alpha_part_827_24
    · exact alpha_part_827_25
    · exact alpha_part_827_26
    · exact alpha_part_827_27
    · exact alpha_part_827_28
    · exact alpha_part_827_29
    · exact alpha_part_827_30
    · exact alpha_part_827_31
    · exact alpha_part_827_32
    · exact alpha_part_827_33
    · exact alpha_part_827_34
    · exact alpha_part_827_35
    · exact alpha_part_827_36
    · exact alpha_part_827_37
    · exact alpha_part_827_38
    · exact alpha_part_827_39
    · exact alpha_part_827_40
    · exact alpha_part_827_41
    · exact alpha_part_827_42
    · exact alpha_part_827_43
    · exact alpha_part_827_44
    · exact alpha_part_827_45
    · exact alpha_part_827_46
    · exact alpha_part_827_47
    · exact alpha_part_827_48
    · exact alpha_part_827_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
