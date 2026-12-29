module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized867 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177627990951120550514237399 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_867 (col : Nat) : specialized867 col = jrNat 867 col := by
  rfl

def alphaSpecial867 (b : Nat) : Nat :=
  sumNat (fun j => (specialized867 (20*b+j) - if 867 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_867 (b : Nat) : alphaPart 867 b = alphaSpecial867 b := by
  unfold alphaPart alphaSpecial867
  simp only [specialized_correct_867]

theorem alpha_part_867_0 : alphaPart 867 0 = 3870184569069373238158697 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_1 : alphaPart 867 1 = 4695786490303537170265264 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_2 : alphaPart 867 2 = 3559839254863168633760942 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_3 : alphaPart 867 3 = 5176273143733460711891065 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_4 : alphaPart 867 4 = 4281379988825698562060177 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_5 : alphaPart 867 5 = 3389694106840215030627791 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_6 : alphaPart 867 6 = 3921028517358087732801045 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_7 : alphaPart 867 7 = 5331011463127506122909741 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_8 : alphaPart 867 8 = 4303345394112060044694317 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_9 : alphaPart 867 9 = 4571250964725549792565959 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_10 : alphaPart 867 10 = 6154831500480404032548502 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_11 : alphaPart 867 11 = 5758031993888075584513702 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_12 : alphaPart 867 12 = 6623288087423791496044816 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_13 : alphaPart 867 13 = 4305566336263353821351292 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_14 : alphaPart 867 14 = 5711223124135632942196629 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_15 : alphaPart 867 15 = 4444325879576722704452295 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_16 : alphaPart 867 16 = 4291327512437472463203003 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_17 : alphaPart 867 17 = 3746845473699161376387538 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_18 : alphaPart 867 18 = 5048156007416380106950866 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_19 : alphaPart 867 19 = 4925733273524172427618010 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_20 : alphaPart 867 20 = 5836412992028598012125959 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_21 : alphaPart 867 21 = 3727575442217164069114576 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_22 : alphaPart 867 22 = 4125784238515527868667194 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_23 : alphaPart 867 23 = 3236292813959649751398249 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_24 : alphaPart 867 24 = 4197371199078323122003210 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_25 : alphaPart 867 25 = 5722052260310204953460435 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_26 : alphaPart 867 26 = 5685481010808850172246601 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_27 : alphaPart 867 27 = 5733034658490015325712201 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_28 : alphaPart 867 28 = 5545851538562289010608116 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_29 : alphaPart 867 29 = 5083094647602752235393356 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_30 : alphaPart 867 30 = 3970928856443927473513456 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_31 : alphaPart 867 31 = 3844579068125590152887395 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_32 : alphaPart 867 32 = 4504009403851388233260861 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_33 : alphaPart 867 33 = 3845637638195991263511264 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_34 : alphaPart 867 34 = 4649766730960435979094951 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_35 : alphaPart 867 35 = 5518656436936567619802046 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_36 : alphaPart 867 36 = 4970629017530742404255305 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_37 : alphaPart 867 37 = 5142156729260845240432653 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_38 : alphaPart 867 38 = 4288759778933274884899647 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_39 : alphaPart 867 39 = 5359528829990032341954031 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_40 : alphaPart 867 40 = 4026138781687363179156222 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_41 : alphaPart 867 41 = 4524359556411084171164144 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_42 : alphaPart 867 42 = 3592985424408910629382618 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_43 : alphaPart 867 43 = 4786588547052835666170678 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_44 : alphaPart 867 44 = 5173845405580368343861304 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_45 : alphaPart 867 45 = 3173854243272904190977722 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_46 : alphaPart 867 46 = 6226569148116066813206959 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_47 : alphaPart 867 47 = 5169954414821667334511126 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_48 : alphaPart 867 48 = 3455490897347480450923443 := by
  rw [alpha_special_eq_867]
  decide +kernel
theorem alpha_part_867_49 : alphaPart 867 49 = 4757612875722361832657837 := by
  rw [alpha_special_eq_867]
  decide +kernel

def alphaValues867 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3870184569069373238158697 else (if b < 2 then 4695786490303537170265264 else 3559839254863168633760942)) else (if b < 4 then 5176273143733460711891065 else (if b < 5 then 4281379988825698562060177 else 3389694106840215030627791))) else (if b < 9 then (if b < 7 then 3921028517358087732801045 else (if b < 8 then 5331011463127506122909741 else 4303345394112060044694317)) else (if b < 10 then 4571250964725549792565959 else (if b < 11 then 6154831500480404032548502 else 5758031993888075584513702)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6623288087423791496044816 else (if b < 14 then 4305566336263353821351292 else 5711223124135632942196629)) else (if b < 16 then 4444325879576722704452295 else (if b < 17 then 4291327512437472463203003 else 3746845473699161376387538))) else (if b < 21 then (if b < 19 then 5048156007416380106950866 else (if b < 20 then 4925733273524172427618010 else 5836412992028598012125959)) else (if b < 23 then (if b < 22 then 3727575442217164069114576 else 4125784238515527868667194) else (if b < 24 then 3236292813959649751398249 else 4197371199078323122003210))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5722052260310204953460435 else (if b < 27 then 5685481010808850172246601 else 5733034658490015325712201)) else (if b < 29 then 5545851538562289010608116 else (if b < 30 then 5083094647602752235393356 else 3970928856443927473513456))) else (if b < 34 then (if b < 32 then 3844579068125590152887395 else (if b < 33 then 4504009403851388233260861 else 3845637638195991263511264)) else (if b < 35 then 4649766730960435979094951 else (if b < 36 then 5518656436936567619802046 else 4970629017530742404255305)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5142156729260845240432653 else (if b < 39 then 4288759778933274884899647 else 5359528829990032341954031)) else (if b < 41 then 4026138781687363179156222 else (if b < 42 then 4524359556411084171164144 else 3592985424408910629382618))) else (if b < 46 then (if b < 44 then 4786588547052835666170678 else (if b < 45 then 5173845405580368343861304 else 3173854243272904190977722)) else (if b < 48 then (if b < 47 then 6226569148116066813206959 else 5169954414821667334511126) else (if b < 49 then 3455490897347480450923443 else 4757612875722361832657837))))))

theorem alpha_row_867 : alphaRow 867 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 867 380000000000000000000000000 alphaValues867
  · intro b
    fin_cases b
    · exact alpha_part_867_0
    · exact alpha_part_867_1
    · exact alpha_part_867_2
    · exact alpha_part_867_3
    · exact alpha_part_867_4
    · exact alpha_part_867_5
    · exact alpha_part_867_6
    · exact alpha_part_867_7
    · exact alpha_part_867_8
    · exact alpha_part_867_9
    · exact alpha_part_867_10
    · exact alpha_part_867_11
    · exact alpha_part_867_12
    · exact alpha_part_867_13
    · exact alpha_part_867_14
    · exact alpha_part_867_15
    · exact alpha_part_867_16
    · exact alpha_part_867_17
    · exact alpha_part_867_18
    · exact alpha_part_867_19
    · exact alpha_part_867_20
    · exact alpha_part_867_21
    · exact alpha_part_867_22
    · exact alpha_part_867_23
    · exact alpha_part_867_24
    · exact alpha_part_867_25
    · exact alpha_part_867_26
    · exact alpha_part_867_27
    · exact alpha_part_867_28
    · exact alpha_part_867_29
    · exact alpha_part_867_30
    · exact alpha_part_867_31
    · exact alpha_part_867_32
    · exact alpha_part_867_33
    · exact alpha_part_867_34
    · exact alpha_part_867_35
    · exact alpha_part_867_36
    · exact alpha_part_867_37
    · exact alpha_part_867_38
    · exact alpha_part_867_39
    · exact alpha_part_867_40
    · exact alpha_part_867_41
    · exact alpha_part_867_42
    · exact alpha_part_867_43
    · exact alpha_part_867_44
    · exact alpha_part_867_45
    · exact alpha_part_867_46
    · exact alpha_part_867_47
    · exact alpha_part_867_48
    · exact alpha_part_867_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
