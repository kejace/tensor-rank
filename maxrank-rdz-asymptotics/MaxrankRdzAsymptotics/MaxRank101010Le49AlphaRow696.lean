module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized696 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r499 col / rDen col % 65536) + 1481513395679091381631714 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r509 col / rDen col % 65536) + 1109198275934841049860320 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r519 col / rDen col % 65536) + 1183113926158540764589114 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r529 col / rDen col % 65536) + 1123031300199152638136224 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r539 col / rDen col % 65536) + 1143656203954285636815436 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r549 col / rDen col % 65536) + 1231788660034926653590598 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r559 col / rDen col % 65536) + 1120142359558872127142999 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r569 col / rDen col % 65536) + 1188405104812911460203010 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r579 col / rDen col % 65536) + 1022857654018769056901986 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r589 col / rDen col % 65536) + 1236687140124362829902299 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r599 col / rDen col % 65536) + 1259322266074163846155976 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r609 col / rDen col % 65536) + 1237853926875454596940124 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r619 col / rDen col % 65536) + 1164386199159206642491646 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r629 col / rDen col % 65536) + 1491921837522808293899748 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r639 col / rDen col % 65536) + 1155492885519971267448365 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r649 col / rDen col % 65536) + 1167887301184844267600631 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r659 col / rDen col % 65536) + 1203283640765054370680752 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r669 col / rDen col % 65536) + 1247377747742457172122920 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r679 col / rDen col % 65536) + 1204166359793364735820276 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r689 col / rDen col % 65536) + 1192401716202375356856256 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r699 col / rDen col % 65536) + 1162564037028713472340639 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r709 col / rDen col % 65536) + 1211473604794206200787900 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r719 col / rDen col % 65536) + 1207808980761214299191952 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r729 col / rDen col % 65536) + 1255228075603353850935145 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r739 col / rDen col % 65536) + 1211366304938641374405628 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r749 col / rDen col % 65536) + 1396163840301560651932726 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r759 col / rDen col % 65536) + 1202227744650362405029369 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r769 col / rDen col % 65536) + 1216261418094788545449076 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r779 col / rDen col % 65536) + 1238061949720118504948839 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r789 col / rDen col % 65536) + 1232593692012953576355117 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r799 col / rDen col % 65536) + 1191140504691149324246436 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r809 col / rDen col % 65536) + 1239373750811407203614917 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r819 col / rDen col % 65536) + 1216303920551274677765680 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r829 col / rDen col % 65536) + 1097418398821207829348126 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r839 col / rDen col % 65536) + 1168365945344404137556081 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r849 col / rDen col % 65536) + 1256690446413658527299776 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r859 col / rDen col % 65536) + 1353727725269172715253728 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r869 col / rDen col % 65536) + 1183087734820766632973956 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r879 col / rDen col % 65536) + 1195059664283629870606864 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r889 col / rDen col % 65536) + 1185080424728607987016162 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r899 col / rDen col % 65536) + 1231339580756754801396628 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r909 col / rDen col % 65536) + 1206854773702686831370585 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r919 col / rDen col % 65536) + 1211104747100319402752788 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r929 col / rDen col % 65536) + 1256211732007788859922056 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r939 col / rDen col % 65536) + 1314502701054513475554612 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r949 col / rDen col % 65536) + 1230304492664836481762321 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r959 col / rDen col % 65536) + 1215753903998270832467736 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r969 col / rDen col % 65536) + 894395143021049752742847 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r979 col / rDen col % 65536) + 1224215075387684666168672 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178712972932057674573669383 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_696 (col : Nat) : specialized696 col = jrNat 696 col := by
  rfl

def alphaSpecial696 (b : Nat) : Nat :=
  sumNat (fun j => (specialized696 (20*b+j) - if 696 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_696 (b : Nat) : alphaPart 696 b = alphaSpecial696 b := by
  unfold alphaPart alphaSpecial696
  simp only [specialized_correct_696]

theorem alpha_part_696_0 : alphaPart 696 0 = 3954412244178246354172862 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_1 : alphaPart 696 1 = 4831322399121011293330185 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_2 : alphaPart 696 2 = 4207140260308636966706443 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_3 : alphaPart 696 3 = 4593076974109426075136409 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_4 : alphaPart 696 4 = 3711331707018613290493722 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_5 : alphaPart 696 5 = 5000782304000977730933032 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_6 : alphaPart 696 6 = 4934259911402772005960917 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_7 : alphaPart 696 7 = 4873599505769720934329441 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_8 : alphaPart 696 8 = 5073572002062792619072359 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_9 : alphaPart 696 9 = 4920117961131112904800326 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_10 : alphaPart 696 10 = 5283448500995201466487586 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_11 : alphaPart 696 11 = 3506444669909326595939510 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_12 : alphaPart 696 12 = 6339440449333436251733377 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_13 : alphaPart 696 13 = 4862952266863758975347131 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_14 : alphaPart 696 14 = 5358416154576551321053735 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_15 : alphaPart 696 15 = 5169451273539330374574740 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_16 : alphaPart 696 16 = 4721251704790454325271518 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_17 : alphaPart 696 17 = 5954814132765137567010017 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_18 : alphaPart 696 18 = 6857460749230626788580027 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_19 : alphaPart 696 19 = 6443592439330014236548662 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_20 : alphaPart 696 20 = 4446322366837639838170339 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_21 : alphaPart 696 21 = 4652136480802002159113894 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_22 : alphaPart 696 22 = 4822027312866808690373483 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_23 : alphaPart 696 23 = 5514344838569282196373427 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_24 : alphaPart 696 24 = 4392853350723742233154528 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_25 : alphaPart 696 25 = 5418393347713278132509501 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_26 : alphaPart 696 26 = 4172703940055601312628023 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_27 : alphaPart 696 27 = 6672777483031008959479504 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_28 : alphaPart 696 28 = 4123814503721475123455979 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_29 : alphaPart 696 29 = 4141498015009546624119459 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_30 : alphaPart 696 30 = 4104602036195497749852312 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_31 : alphaPart 696 31 = 4973236931335429263309538 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_32 : alphaPart 696 32 = 6344956514132456445328928 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_33 : alphaPart 696 33 = 3869680200300290840174884 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_34 : alphaPart 696 34 = 6014676639805812480114518 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_35 : alphaPart 696 35 = 4586796989858665643887461 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_36 : alphaPart 696 36 = 2762364045550816198613656 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_37 : alphaPart 696 37 = 4476710520134136421729971 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_38 : alphaPart 696 38 = 5567037286033032896579578 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_39 : alphaPart 696 39 = 5068996636289168021751037 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_40 : alphaPart 696 40 = 3470821684076200856223774 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_41 : alphaPart 696 41 = 5363393390297186141059818 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_42 : alphaPart 696 42 = 4870225541832259054757470 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_43 : alphaPart 696 43 = 3788856000085183085576504 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_44 : alphaPart 696 44 = 5765109379712157312663165 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_45 : alphaPart 696 45 = 3635073134330618038046112 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_46 : alphaPart 696 46 = 4191414861098819181827597 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_47 : alphaPart 696 47 = 6120080169412234065943745 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_48 : alphaPart 696 48 = 4369025088077359907272453 := by
  rw [alpha_special_eq_696]
  decide +kernel
theorem alpha_part_696_49 : alphaPart 696 49 = 5911758168625834421430207 := by
  rw [alpha_special_eq_696]
  decide +kernel

def alphaValues696 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3954412244178246354172862 else (if b < 2 then 4831322399121011293330185 else 4207140260308636966706443)) else (if b < 4 then 4593076974109426075136409 else (if b < 5 then 3711331707018613290493722 else 5000782304000977730933032))) else (if b < 9 then (if b < 7 then 4934259911402772005960917 else (if b < 8 then 4873599505769720934329441 else 5073572002062792619072359)) else (if b < 10 then 4920117961131112904800326 else (if b < 11 then 5283448500995201466487586 else 3506444669909326595939510)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6339440449333436251733377 else (if b < 14 then 4862952266863758975347131 else 5358416154576551321053735)) else (if b < 16 then 5169451273539330374574740 else (if b < 17 then 4721251704790454325271518 else 5954814132765137567010017))) else (if b < 21 then (if b < 19 then 6857460749230626788580027 else (if b < 20 then 6443592439330014236548662 else 4446322366837639838170339)) else (if b < 23 then (if b < 22 then 4652136480802002159113894 else 4822027312866808690373483) else (if b < 24 then 5514344838569282196373427 else 4392853350723742233154528))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5418393347713278132509501 else (if b < 27 then 4172703940055601312628023 else 6672777483031008959479504)) else (if b < 29 then 4123814503721475123455979 else (if b < 30 then 4141498015009546624119459 else 4104602036195497749852312))) else (if b < 34 then (if b < 32 then 4973236931335429263309538 else (if b < 33 then 6344956514132456445328928 else 3869680200300290840174884)) else (if b < 35 then 6014676639805812480114518 else (if b < 36 then 4586796989858665643887461 else 2762364045550816198613656)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4476710520134136421729971 else (if b < 39 then 5567037286033032896579578 else 5068996636289168021751037)) else (if b < 41 then 3470821684076200856223774 else (if b < 42 then 5363393390297186141059818 else 4870225541832259054757470))) else (if b < 46 then (if b < 44 then 3788856000085183085576504 else (if b < 45 then 5765109379712157312663165 else 3635073134330618038046112)) else (if b < 48 then (if b < 47 then 4191414861098819181827597 else 6120080169412234065943745) else (if b < 49 then 4369025088077359907272453 else 5911758168625834421430207))))))

theorem alpha_row_696 : alphaRow 696 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 696 380000000000000000000000000 alphaValues696
  · intro b
    fin_cases b
    · exact alpha_part_696_0
    · exact alpha_part_696_1
    · exact alpha_part_696_2
    · exact alpha_part_696_3
    · exact alpha_part_696_4
    · exact alpha_part_696_5
    · exact alpha_part_696_6
    · exact alpha_part_696_7
    · exact alpha_part_696_8
    · exact alpha_part_696_9
    · exact alpha_part_696_10
    · exact alpha_part_696_11
    · exact alpha_part_696_12
    · exact alpha_part_696_13
    · exact alpha_part_696_14
    · exact alpha_part_696_15
    · exact alpha_part_696_16
    · exact alpha_part_696_17
    · exact alpha_part_696_18
    · exact alpha_part_696_19
    · exact alpha_part_696_20
    · exact alpha_part_696_21
    · exact alpha_part_696_22
    · exact alpha_part_696_23
    · exact alpha_part_696_24
    · exact alpha_part_696_25
    · exact alpha_part_696_26
    · exact alpha_part_696_27
    · exact alpha_part_696_28
    · exact alpha_part_696_29
    · exact alpha_part_696_30
    · exact alpha_part_696_31
    · exact alpha_part_696_32
    · exact alpha_part_696_33
    · exact alpha_part_696_34
    · exact alpha_part_696_35
    · exact alpha_part_696_36
    · exact alpha_part_696_37
    · exact alpha_part_696_38
    · exact alpha_part_696_39
    · exact alpha_part_696_40
    · exact alpha_part_696_41
    · exact alpha_part_696_42
    · exact alpha_part_696_43
    · exact alpha_part_696_44
    · exact alpha_part_696_45
    · exact alpha_part_696_46
    · exact alpha_part_696_47
    · exact alpha_part_696_48
    · exact alpha_part_696_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
