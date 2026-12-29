module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized177 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1173194837210183080317340 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r987 col / rDen col % 65536))) + (1226377679585603405744090 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r997 col / rDen col % 65536))) + (1299132387971749706888041 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1007 col / rDen col % 65536))) + (1221144557446662228012572 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1017 col / rDen col % 65536))) + (1103724982169877850648944 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1027 col / rDen col % 65536))) + (1242801400861818040086004 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1037 col / rDen col % 65536))) + (1253495846591870843136726 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1047 col / rDen col % 65536))) + (1195050011392901009757856 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1057 col / rDen col % 65536))) + (1223637437556119959239206 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1067 col / rDen col % 65536))) + (1213807919362462509475454 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1077 col / rDen col % 65536))) + (1231313380985844746968081 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1087 col / rDen col % 65536))) + (1068755558725205595290276 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1097 col / rDen col % 65536))) + (1420744933001993461400164 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1107 col / rDen col % 65536))) + (1196903503614750441490094 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1117 col / rDen col % 65536))) + (992874490522109112484985 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1127 col / rDen col % 65536))) + (1241577031894617290731764 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1137 col / rDen col % 65536))) + (1354377561295578432391072 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1147 col / rDen col % 65536))) + (1296712168944898769192380 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1157 col / rDen col % 65536))) + (1434235865020890821036938 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1167 col / rDen col % 65536))) + (1119429687471921677228012 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1177 col / rDen col % 65536))) + (1244199491330984474124364 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1187 col / rDen col % 65536))) + (1177870099575154007056692 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1197 col / rDen col % 65536))) + (1222123089604410227572540 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1207 col / rDen col % 65536))) + (1017650901130385453654011 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1217 col / rDen col % 65536))) + (1429275672459519262682539 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1227 col / rDen col % 65536))) + (1209878843974824488041237 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1237 col / rDen col % 65536))) + (1232472484758290649359872 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1247 col / rDen col % 65536))) + (1273580320070573697187270 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1257 col / rDen col % 65536))) + (1205951889221388828880285 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1267 col / rDen col % 65536))) + (1299228942069207564218098 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1277 col / rDen col % 65536))) + (1151973879107324326250232 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1287 col / rDen col % 65536))) + (1204916235482257934156992 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1297 col / rDen col % 65536))) + (1222569010065226952885751 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1307 col / rDen col % 65536))) + (1340796168329360705771344 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1317 col / rDen col % 65536))) + (1215479290015615060581849 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1327 col / rDen col % 65536))) + (1176504875932592601777600 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1337 col / rDen col % 65536))) + (1296248647419069545961234 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1347 col / rDen col % 65536))) + (1010339277928481990701354 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1357 col / rDen col % 65536))) + (1161498429122099823708426 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1367 col / rDen col % 65536))) + (1255808081297116736390650 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1377 col / rDen col % 65536))) + (1231941924284306885864532 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1387 col / rDen col % 65536))) + (1223333776350991720860076 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1397 col / rDen col % 65536))) + (1134846468216830330404764 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1407 col / rDen col % 65536))) + (1158644079581514171393991 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1417 col / rDen col % 65536))) + (1123850638695456857747956 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1427 col / rDen col % 65536))) + (1154405755326199629965681 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1437 col / rDen col % 65536))) + (1246000143744100608823831 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1447 col / rDen col % 65536))) + (1164324846617824623573392 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1457 col / rDen col % 65536))) + (1108364810308563993951371 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177457250145369198533107802 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_177 (col : Nat) : specialized177 col = jrNat 177 col := by
  rfl

def alphaSpecial177 (b : Nat) : Nat :=
  sumNat (fun j => (specialized177 (20*b+j) - if 177 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_177 (b : Nat) : alphaPart 177 b = alphaSpecial177 b := by
  unfold alphaPart alphaSpecial177
  simp only [specialized_correct_177]

theorem alpha_part_177_0 : alphaPart 177 0 = 4428750715507999157200686 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_1 : alphaPart 177 1 = 6748264637078940053741576 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_2 : alphaPart 177 2 = 6575834176974056666913250 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_3 : alphaPart 177 3 = 6274107677955779938439549 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_4 : alphaPart 177 4 = 4853980649754426349493955 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_5 : alphaPart 177 5 = 6363266052458086380696553 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_6 : alphaPart 177 6 = 5383777873554850565338753 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_7 : alphaPart 177 7 = 4368040657421594081030316 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_8 : alphaPart 177 8 = 5360155024529101840911376 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_9 : alphaPart 177 9 = 4844407427028500925731644 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_10 : alphaPart 177 10 = 5945688714913724079728170 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_11 : alphaPart 177 11 = 5908239758098028596982567 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_12 : alphaPart 177 12 = 5521676481707703415341294 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_13 : alphaPart 177 13 = 5769763979905472520508641 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_14 : alphaPart 177 14 = 7337651058003632185853837 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_15 : alphaPart 177 15 = 4431683918341495133705621 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_16 : alphaPart 177 16 = 3768774857542429325414510 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_17 : alphaPart 177 17 = 6302326936086119362416842 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_18 : alphaPart 177 18 = 5433169974182655328652563 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_19 : alphaPart 177 19 = 5843600395558566216785521 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_20 : alphaPart 177 20 = 5002249582698871441361486 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_21 : alphaPart 177 21 = 4319737419486550662413477 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_22 : alphaPart 177 22 = 5640920443258872085696201 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_23 : alphaPart 177 23 = 4864441771518788370815570 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_24 : alphaPart 177 24 = 6031806971417780646843773 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_25 : alphaPart 177 25 = 5217354070268258811511408 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_26 : alphaPart 177 26 = 4775079877374264472724720 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_27 : alphaPart 177 27 = 4884893034269078757041390 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_28 : alphaPart 177 28 = 7475784256506168842369788 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_29 : alphaPart 177 29 = 7497095237473305393445374 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_30 : alphaPart 177 30 = 5501634842903911886987624 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_31 : alphaPart 177 31 = 8339676417696722943926438 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_32 : alphaPart 177 32 = 7590703380611629969179482 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_33 : alphaPart 177 33 = 6867989511025528386756657 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_34 : alphaPart 177 34 = 6295516947054547108393226 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_35 : alphaPart 177 35 = 5419641319871965324678444 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_36 : alphaPart 177 36 = 7807818733185115391860959 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_37 : alphaPart 177 37 = 6786717063135128417803197 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_38 : alphaPart 177 38 = 7967851898267649684017019 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_39 : alphaPart 177 39 = 5996562851188456472542940 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_40 : alphaPart 177 40 = 5733016860441421211118406 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_41 : alphaPart 177 41 = 7753888334241791182755111 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_42 : alphaPart 177 42 = 6998588877262942861377054 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_43 : alphaPart 177 43 = 6141558834867601845938097 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_44 : alphaPart 177 44 = 5901047344214854941541931 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_45 : alphaPart 177 45 = 5399608500381983254682438 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_46 : alphaPart 177 46 = 5190626088566104417990982 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_47 : alphaPart 177 47 = 6691213509860041938655121 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_48 : alphaPart 177 48 = 5486998684278443229959092 := by
  rw [alpha_special_eq_177]
  decide +kernel
theorem alpha_part_177_49 : alphaPart 177 49 = 6759508715831742951215453 := by
  rw [alpha_special_eq_177]
  decide +kernel

def alphaValues177 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4428750715507999157200686 else (if b < 2 then 6748264637078940053741576 else 6575834176974056666913250)) else (if b < 4 then 6274107677955779938439549 else (if b < 5 then 4853980649754426349493955 else 6363266052458086380696553))) else (if b < 9 then (if b < 7 then 5383777873554850565338753 else (if b < 8 then 4368040657421594081030316 else 5360155024529101840911376)) else (if b < 10 then 4844407427028500925731644 else (if b < 11 then 5945688714913724079728170 else 5908239758098028596982567)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5521676481707703415341294 else (if b < 14 then 5769763979905472520508641 else 7337651058003632185853837)) else (if b < 16 then 4431683918341495133705621 else (if b < 17 then 3768774857542429325414510 else 6302326936086119362416842))) else (if b < 21 then (if b < 19 then 5433169974182655328652563 else (if b < 20 then 5843600395558566216785521 else 5002249582698871441361486)) else (if b < 23 then (if b < 22 then 4319737419486550662413477 else 5640920443258872085696201) else (if b < 24 then 4864441771518788370815570 else 6031806971417780646843773))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5217354070268258811511408 else (if b < 27 then 4775079877374264472724720 else 4884893034269078757041390)) else (if b < 29 then 7475784256506168842369788 else (if b < 30 then 7497095237473305393445374 else 5501634842903911886987624))) else (if b < 34 then (if b < 32 then 8339676417696722943926438 else (if b < 33 then 7590703380611629969179482 else 6867989511025528386756657)) else (if b < 35 then 6295516947054547108393226 else (if b < 36 then 5419641319871965324678444 else 7807818733185115391860959)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6786717063135128417803197 else (if b < 39 then 7967851898267649684017019 else 5996562851188456472542940)) else (if b < 41 then 5733016860441421211118406 else (if b < 42 then 7753888334241791182755111 else 6998588877262942861377054))) else (if b < 46 then (if b < 44 then 6141558834867601845938097 else (if b < 45 then 5901047344214854941541931 else 5399608500381983254682438)) else (if b < 48 then (if b < 47 then 5190626088566104417990982 else 6691213509860041938655121) else (if b < 49 then 5486998684278443229959092 else 6759508715831742951215453))))))

theorem alpha_row_177 : alphaRow 177 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 177 380000000000000000000000000 alphaValues177
  · intro b
    fin_cases b
    · exact alpha_part_177_0
    · exact alpha_part_177_1
    · exact alpha_part_177_2
    · exact alpha_part_177_3
    · exact alpha_part_177_4
    · exact alpha_part_177_5
    · exact alpha_part_177_6
    · exact alpha_part_177_7
    · exact alpha_part_177_8
    · exact alpha_part_177_9
    · exact alpha_part_177_10
    · exact alpha_part_177_11
    · exact alpha_part_177_12
    · exact alpha_part_177_13
    · exact alpha_part_177_14
    · exact alpha_part_177_15
    · exact alpha_part_177_16
    · exact alpha_part_177_17
    · exact alpha_part_177_18
    · exact alpha_part_177_19
    · exact alpha_part_177_20
    · exact alpha_part_177_21
    · exact alpha_part_177_22
    · exact alpha_part_177_23
    · exact alpha_part_177_24
    · exact alpha_part_177_25
    · exact alpha_part_177_26
    · exact alpha_part_177_27
    · exact alpha_part_177_28
    · exact alpha_part_177_29
    · exact alpha_part_177_30
    · exact alpha_part_177_31
    · exact alpha_part_177_32
    · exact alpha_part_177_33
    · exact alpha_part_177_34
    · exact alpha_part_177_35
    · exact alpha_part_177_36
    · exact alpha_part_177_37
    · exact alpha_part_177_38
    · exact alpha_part_177_39
    · exact alpha_part_177_40
    · exact alpha_part_177_41
    · exact alpha_part_177_42
    · exact alpha_part_177_43
    · exact alpha_part_177_44
    · exact alpha_part_177_45
    · exact alpha_part_177_46
    · exact alpha_part_177_47
    · exact alpha_part_177_48
    · exact alpha_part_177_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
