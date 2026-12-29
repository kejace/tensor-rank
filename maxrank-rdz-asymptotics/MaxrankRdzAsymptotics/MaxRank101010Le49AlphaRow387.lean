module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized387 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177749666288307236277210061 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_387 (col : Nat) : specialized387 col = jrNat 387 col := by
  rfl

def alphaSpecial387 (b : Nat) : Nat :=
  sumNat (fun j => (specialized387 (20*b+j) - if 387 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_387 (b : Nat) : alphaPart 387 b = alphaSpecial387 b := by
  unfold alphaPart alphaSpecial387
  simp only [specialized_correct_387]

theorem alpha_part_387_0 : alphaPart 387 0 = 4553528094852949308982326 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_1 : alphaPart 387 1 = 6636048225612536730186472 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_2 : alphaPart 387 2 = 5456447599310823171826267 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_3 : alphaPart 387 3 = 6854785980738095912867463 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_4 : alphaPart 387 4 = 4070977141760907317041781 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_5 : alphaPart 387 5 = 5649958937519471556947890 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_6 : alphaPart 387 6 = 6728535708756319882548132 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_7 : alphaPart 387 7 = 5321117289557833046281766 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_8 : alphaPart 387 8 = 6810880516015851896132216 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_9 : alphaPart 387 9 = 5844361694644243538911993 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_10 : alphaPart 387 10 = 5882397999882045643764285 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_11 : alphaPart 387 11 = 5799451499345935960931004 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_12 : alphaPart 387 12 = 6085505527417138990038345 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_13 : alphaPart 387 13 = 4718026092689445242867126 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_14 : alphaPart 387 14 = 6265507034537899175683603 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_15 : alphaPart 387 15 = 5292638140749715631542351 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_16 : alphaPart 387 16 = 8184090850620604025400343 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_17 : alphaPart 387 17 = 4662186983126409551904845 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_18 : alphaPart 387 18 = 4264388278395087696588960 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_19 : alphaPart 387 19 = 5393557931964567573660885 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_20 : alphaPart 387 20 = 7235491298582503421863060 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_21 : alphaPart 387 21 = 4953235672659123599379849 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_22 : alphaPart 387 22 = 6143775452589847823094325 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_23 : alphaPart 387 23 = 5213106378204688200737866 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_24 : alphaPart 387 24 = 5634549358152116575674391 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_25 : alphaPart 387 25 = 5732400350641495066463899 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_26 : alphaPart 387 26 = 5519696297838513307775769 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_27 : alphaPart 387 27 = 6105214674152002308250140 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_28 : alphaPart 387 28 = 4259227074544278687878814 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_29 : alphaPart 387 29 = 6728873385793666945478116 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_30 : alphaPart 387 30 = 5524323097482800209794063 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_31 : alphaPart 387 31 = 4764038708465009736624369 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_32 : alphaPart 387 32 = 6381387309765112722376218 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_33 : alphaPart 387 33 = 4408201906973442971505294 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_34 : alphaPart 387 34 = 5682972166344192112571303 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_35 : alphaPart 387 35 = 5676992143331210915856383 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_36 : alphaPart 387 36 = 5215090818291353579860992 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_37 : alphaPart 387 37 = 5378131810533337083255203 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_38 : alphaPart 387 38 = 6562805247115502129802601 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_39 : alphaPart 387 39 = 4817103715804216306875272 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_40 : alphaPart 387 40 = 6651904471496144072784818 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_41 : alphaPart 387 41 = 6675877413503610485245200 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_42 : alphaPart 387 42 = 7296385047597875465693604 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_43 : alphaPart 387 43 = 5901305330770323231927479 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_44 : alphaPart 387 44 = 3951248361772663182169745 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_45 : alphaPart 387 45 = 5903174651245936130892598 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_46 : alphaPart 387 46 = 7110845361623163139428087 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_47 : alphaPart 387 47 = 4826010164119351743689978 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_48 : alphaPart 387 48 = 5207998791023204523031568 := by
  rw [alpha_special_eq_387]
  decide +kernel
theorem alpha_part_387_49 : alphaPart 387 49 = 6310375896807661591806230 := by
  rw [alpha_special_eq_387]
  decide +kernel

def alphaValues387 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4553528094852949308982326 else (if b < 2 then 6636048225612536730186472 else 5456447599310823171826267)) else (if b < 4 then 6854785980738095912867463 else (if b < 5 then 4070977141760907317041781 else 5649958937519471556947890))) else (if b < 9 then (if b < 7 then 6728535708756319882548132 else (if b < 8 then 5321117289557833046281766 else 6810880516015851896132216)) else (if b < 10 then 5844361694644243538911993 else (if b < 11 then 5882397999882045643764285 else 5799451499345935960931004)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6085505527417138990038345 else (if b < 14 then 4718026092689445242867126 else 6265507034537899175683603)) else (if b < 16 then 5292638140749715631542351 else (if b < 17 then 8184090850620604025400343 else 4662186983126409551904845))) else (if b < 21 then (if b < 19 then 4264388278395087696588960 else (if b < 20 then 5393557931964567573660885 else 7235491298582503421863060)) else (if b < 23 then (if b < 22 then 4953235672659123599379849 else 6143775452589847823094325) else (if b < 24 then 5213106378204688200737866 else 5634549358152116575674391))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5732400350641495066463899 else (if b < 27 then 5519696297838513307775769 else 6105214674152002308250140)) else (if b < 29 then 4259227074544278687878814 else (if b < 30 then 6728873385793666945478116 else 5524323097482800209794063))) else (if b < 34 then (if b < 32 then 4764038708465009736624369 else (if b < 33 then 6381387309765112722376218 else 4408201906973442971505294)) else (if b < 35 then 5682972166344192112571303 else (if b < 36 then 5676992143331210915856383 else 5215090818291353579860992)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5378131810533337083255203 else (if b < 39 then 6562805247115502129802601 else 4817103715804216306875272)) else (if b < 41 then 6651904471496144072784818 else (if b < 42 then 6675877413503610485245200 else 7296385047597875465693604))) else (if b < 46 then (if b < 44 then 5901305330770323231927479 else (if b < 45 then 3951248361772663182169745 else 5903174651245936130892598)) else (if b < 48 then (if b < 47 then 7110845361623163139428087 else 4826010164119351743689978) else (if b < 49 then 5207998791023204523031568 else 6310375896807661591806230))))))

theorem alpha_row_387 : alphaRow 387 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 387 380000000000000000000000000 alphaValues387
  · intro b
    fin_cases b
    · exact alpha_part_387_0
    · exact alpha_part_387_1
    · exact alpha_part_387_2
    · exact alpha_part_387_3
    · exact alpha_part_387_4
    · exact alpha_part_387_5
    · exact alpha_part_387_6
    · exact alpha_part_387_7
    · exact alpha_part_387_8
    · exact alpha_part_387_9
    · exact alpha_part_387_10
    · exact alpha_part_387_11
    · exact alpha_part_387_12
    · exact alpha_part_387_13
    · exact alpha_part_387_14
    · exact alpha_part_387_15
    · exact alpha_part_387_16
    · exact alpha_part_387_17
    · exact alpha_part_387_18
    · exact alpha_part_387_19
    · exact alpha_part_387_20
    · exact alpha_part_387_21
    · exact alpha_part_387_22
    · exact alpha_part_387_23
    · exact alpha_part_387_24
    · exact alpha_part_387_25
    · exact alpha_part_387_26
    · exact alpha_part_387_27
    · exact alpha_part_387_28
    · exact alpha_part_387_29
    · exact alpha_part_387_30
    · exact alpha_part_387_31
    · exact alpha_part_387_32
    · exact alpha_part_387_33
    · exact alpha_part_387_34
    · exact alpha_part_387_35
    · exact alpha_part_387_36
    · exact alpha_part_387_37
    · exact alpha_part_387_38
    · exact alpha_part_387_39
    · exact alpha_part_387_40
    · exact alpha_part_387_41
    · exact alpha_part_387_42
    · exact alpha_part_387_43
    · exact alpha_part_387_44
    · exact alpha_part_387_45
    · exact alpha_part_387_46
    · exact alpha_part_387_47
    · exact alpha_part_387_48
    · exact alpha_part_387_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
