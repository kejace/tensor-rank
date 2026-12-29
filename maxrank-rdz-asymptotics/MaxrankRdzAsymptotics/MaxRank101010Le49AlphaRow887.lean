module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized887 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176755454583959785973806886 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_887 (col : Nat) : specialized887 col = jrNat 887 col := by
  rfl

def alphaSpecial887 (b : Nat) : Nat :=
  sumNat (fun j => (specialized887 (20*b+j) - if 887 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_887 (b : Nat) : alphaPart 887 b = alphaSpecial887 b := by
  unfold alphaPart alphaSpecial887
  simp only [specialized_correct_887]

theorem alpha_part_887_0 : alphaPart 887 0 = 4784976288487525881694664 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_1 : alphaPart 887 1 = 5755506427305752171249492 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_2 : alphaPart 887 2 = 5196313039155048992102106 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_3 : alphaPart 887 3 = 5863241166555765674441736 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_4 : alphaPart 887 4 = 3787456562062161373433116 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_5 : alphaPart 887 5 = 4748623647233109338788862 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_6 : alphaPart 887 6 = 5903575895484644899168643 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_7 : alphaPart 887 7 = 6552001460515352207710566 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_8 : alphaPart 887 8 = 5987191652873058406483240 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_9 : alphaPart 887 9 = 4474988217765125268330583 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_10 : alphaPart 887 10 = 6159172003495842457579673 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_11 : alphaPart 887 11 = 5049040542714743802323745 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_12 : alphaPart 887 12 = 4454683760447076086528512 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_13 : alphaPart 887 13 = 4078100705595147385831044 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_14 : alphaPart 887 14 = 4068827187471563072741535 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_15 : alphaPart 887 15 = 4642536553944780657769648 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_16 : alphaPart 887 16 = 3505837711331813578552785 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_17 : alphaPart 887 17 = 4515802017787937029513989 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_18 : alphaPart 887 18 = 2965333757158198900317929 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_19 : alphaPart 887 19 = 6109008253035175866063264 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_20 : alphaPart 887 20 = 4386060708504771129237249 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_21 : alphaPart 887 21 = 5405808052993359390479265 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_22 : alphaPart 887 22 = 5932603963364646981756574 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_23 : alphaPart 887 23 = 4400857792519042342238371 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_24 : alphaPart 887 24 = 3980532367219940510411702 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_25 : alphaPart 887 25 = 4888884681716953024497055 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_26 : alphaPart 887 26 = 6326837889736727965545355 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_27 : alphaPart 887 27 = 5225047760147400246531783 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_28 : alphaPart 887 28 = 4838877497751443515540446 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_29 : alphaPart 887 29 = 3690891316542192142726912 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_30 : alphaPart 887 30 = 6345004203338364755818590 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_31 : alphaPart 887 31 = 4866273892049595282842510 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_32 : alphaPart 887 32 = 5657357809856946747652780 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_33 : alphaPart 887 33 = 4420880833404262709090307 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_34 : alphaPart 887 34 = 5750820186068482035875549 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_35 : alphaPart 887 35 = 4718884046629172519785886 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_36 : alphaPart 887 36 = 4688901418054992348544291 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_37 : alphaPart 887 37 = 4611764077835455915130734 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_38 : alphaPart 887 38 = 5244229609057697428305641 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_39 : alphaPart 887 39 = 5395331228824593373577993 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_40 : alphaPart 887 40 = 6710345001938693578798846 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_41 : alphaPart 887 41 = 4290653660083637894590181 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_42 : alphaPart 887 42 = 4619072126575973977771728 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_43 : alphaPart 887 43 = 6093254201212341582972878 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_44 : alphaPart 887 44 = 5373197042220300220205051 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_45 : alphaPart 887 45 = 8156671819820483644021363 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_46 : alphaPart 887 46 = 5458325360408594313083431 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_47 : alphaPart 887 47 = 4559457371111209646831830 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_48 : alphaPart 887 48 = 6070207432793026279576210 := by
  rw [alpha_special_eq_887]
  decide +kernel
theorem alpha_part_887_49 : alphaPart 887 49 = 4604806681902648747314339 := by
  rw [alpha_special_eq_887]
  decide +kernel

def alphaValues887 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4784976288487525881694664 else (if b < 2 then 5755506427305752171249492 else 5196313039155048992102106)) else (if b < 4 then 5863241166555765674441736 else (if b < 5 then 3787456562062161373433116 else 4748623647233109338788862))) else (if b < 9 then (if b < 7 then 5903575895484644899168643 else (if b < 8 then 6552001460515352207710566 else 5987191652873058406483240)) else (if b < 10 then 4474988217765125268330583 else (if b < 11 then 6159172003495842457579673 else 5049040542714743802323745)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4454683760447076086528512 else (if b < 14 then 4078100705595147385831044 else 4068827187471563072741535)) else (if b < 16 then 4642536553944780657769648 else (if b < 17 then 3505837711331813578552785 else 4515802017787937029513989))) else (if b < 21 then (if b < 19 then 2965333757158198900317929 else (if b < 20 then 6109008253035175866063264 else 4386060708504771129237249)) else (if b < 23 then (if b < 22 then 5405808052993359390479265 else 5932603963364646981756574) else (if b < 24 then 4400857792519042342238371 else 3980532367219940510411702))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4888884681716953024497055 else (if b < 27 then 6326837889736727965545355 else 5225047760147400246531783)) else (if b < 29 then 4838877497751443515540446 else (if b < 30 then 3690891316542192142726912 else 6345004203338364755818590))) else (if b < 34 then (if b < 32 then 4866273892049595282842510 else (if b < 33 then 5657357809856946747652780 else 4420880833404262709090307)) else (if b < 35 then 5750820186068482035875549 else (if b < 36 then 4718884046629172519785886 else 4688901418054992348544291)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4611764077835455915130734 else (if b < 39 then 5244229609057697428305641 else 5395331228824593373577993)) else (if b < 41 then 6710345001938693578798846 else (if b < 42 then 4290653660083637894590181 else 4619072126575973977771728))) else (if b < 46 then (if b < 44 then 6093254201212341582972878 else (if b < 45 then 5373197042220300220205051 else 8156671819820483644021363)) else (if b < 48 then (if b < 47 then 5458325360408594313083431 else 4559457371111209646831830) else (if b < 49 then 6070207432793026279576210 else 4604806681902648747314339))))))

theorem alpha_row_887 : alphaRow 887 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 887 380000000000000000000000000 alphaValues887
  · intro b
    fin_cases b
    · exact alpha_part_887_0
    · exact alpha_part_887_1
    · exact alpha_part_887_2
    · exact alpha_part_887_3
    · exact alpha_part_887_4
    · exact alpha_part_887_5
    · exact alpha_part_887_6
    · exact alpha_part_887_7
    · exact alpha_part_887_8
    · exact alpha_part_887_9
    · exact alpha_part_887_10
    · exact alpha_part_887_11
    · exact alpha_part_887_12
    · exact alpha_part_887_13
    · exact alpha_part_887_14
    · exact alpha_part_887_15
    · exact alpha_part_887_16
    · exact alpha_part_887_17
    · exact alpha_part_887_18
    · exact alpha_part_887_19
    · exact alpha_part_887_20
    · exact alpha_part_887_21
    · exact alpha_part_887_22
    · exact alpha_part_887_23
    · exact alpha_part_887_24
    · exact alpha_part_887_25
    · exact alpha_part_887_26
    · exact alpha_part_887_27
    · exact alpha_part_887_28
    · exact alpha_part_887_29
    · exact alpha_part_887_30
    · exact alpha_part_887_31
    · exact alpha_part_887_32
    · exact alpha_part_887_33
    · exact alpha_part_887_34
    · exact alpha_part_887_35
    · exact alpha_part_887_36
    · exact alpha_part_887_37
    · exact alpha_part_887_38
    · exact alpha_part_887_39
    · exact alpha_part_887_40
    · exact alpha_part_887_41
    · exact alpha_part_887_42
    · exact alpha_part_887_43
    · exact alpha_part_887_44
    · exact alpha_part_887_45
    · exact alpha_part_887_46
    · exact alpha_part_887_47
    · exact alpha_part_887_48
    · exact alpha_part_887_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
