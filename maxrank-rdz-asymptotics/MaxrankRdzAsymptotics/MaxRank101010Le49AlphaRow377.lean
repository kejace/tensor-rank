module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized377 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1173194837210183080317340 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r987 col / rDen col % 65536))) + (1226377679585603405744090 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r997 col / rDen col % 65536))) + (1299132387971749706888041 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1007 col / rDen col % 65536))) + (1221144557446662228012572 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1017 col / rDen col % 65536))) + (1103724982169877850648944 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1027 col / rDen col % 65536))) + (1242801400861818040086004 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1037 col / rDen col % 65536))) + (1253495846591870843136726 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1047 col / rDen col % 65536))) + (1195050011392901009757856 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1057 col / rDen col % 65536))) + (1223637437556119959239206 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1067 col / rDen col % 65536))) + (1213807919362462509475454 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1077 col / rDen col % 65536))) + (1231313380985844746968081 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1087 col / rDen col % 65536))) + (1068755558725205595290276 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1097 col / rDen col % 65536))) + (1420744933001993461400164 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1107 col / rDen col % 65536))) + (1196903503614750441490094 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1117 col / rDen col % 65536))) + (992874490522109112484985 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1127 col / rDen col % 65536))) + (1241577031894617290731764 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1137 col / rDen col % 65536))) + (1354377561295578432391072 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1147 col / rDen col % 65536))) + (1296712168944898769192380 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1157 col / rDen col % 65536))) + (1434235865020890821036938 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1167 col / rDen col % 65536))) + (1119429687471921677228012 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1177 col / rDen col % 65536))) + (1244199491330984474124364 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1187 col / rDen col % 65536))) + (1177870099575154007056692 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1197 col / rDen col % 65536))) + (1222123089604410227572540 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1207 col / rDen col % 65536))) + (1017650901130385453654011 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1217 col / rDen col % 65536))) + (1429275672459519262682539 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1227 col / rDen col % 65536))) + (1209878843974824488041237 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1237 col / rDen col % 65536))) + (1232472484758290649359872 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1247 col / rDen col % 65536))) + (1273580320070573697187270 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1257 col / rDen col % 65536))) + (1205951889221388828880285 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1267 col / rDen col % 65536))) + (1299228942069207564218098 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1277 col / rDen col % 65536))) + (1151973879107324326250232 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1287 col / rDen col % 65536))) + (1204916235482257934156992 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1297 col / rDen col % 65536))) + (1222569010065226952885751 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1307 col / rDen col % 65536))) + (1340796168329360705771344 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1317 col / rDen col % 65536))) + (1215479290015615060581849 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1327 col / rDen col % 65536))) + (1176504875932592601777600 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1337 col / rDen col % 65536))) + (1296248647419069545961234 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1347 col / rDen col % 65536))) + (1010339277928481990701354 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1357 col / rDen col % 65536))) + (1161498429122099823708426 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1367 col / rDen col % 65536))) + (1255808081297116736390650 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1377 col / rDen col % 65536))) + (1231941924284306885864532 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1387 col / rDen col % 65536))) + (1223333776350991720860076 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1397 col / rDen col % 65536))) + (1134846468216830330404764 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1407 col / rDen col % 65536))) + (1158644079581514171393991 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1417 col / rDen col % 65536))) + (1123850638695456857747956 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1427 col / rDen col % 65536))) + (1154405755326199629965681 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1437 col / rDen col % 65536))) + (1246000143744100608823831 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1447 col / rDen col % 65536))) + (1164324846617824623573392 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1457 col / rDen col % 65536))) + (1108364810308563993951371 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177183197839536966138040961 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_377 (col : Nat) : specialized377 col = jrNat 377 col := by
  rfl

def alphaSpecial377 (b : Nat) : Nat :=
  sumNat (fun j => (specialized377 (20*b+j) - if 377 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_377 (b : Nat) : alphaPart 377 b = alphaSpecial377 b := by
  unfold alphaPart alphaSpecial377
  simp only [specialized_correct_377]

theorem alpha_part_377_0 : alphaPart 377 0 = 6217308411515845120231233 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_1 : alphaPart 377 1 = 4302770776196840328939964 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_2 : alphaPart 377 2 = 5205813925360516425393819 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_3 : alphaPart 377 3 = 3364023351639248467369374 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_4 : alphaPart 377 4 = 4658056477731869582607482 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_5 : alphaPart 377 5 = 4152520286565086385132342 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_6 : alphaPart 377 6 = 4159922909110445815445257 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_7 : alphaPart 377 7 = 5823394868617033422986905 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_8 : alphaPart 377 8 = 3981479862529291130033175 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_9 : alphaPart 377 9 = 4317511282926178562515980 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_10 : alphaPart 377 10 = 5593397716269697419843935 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_11 : alphaPart 377 11 = 5106310033589995075753321 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_12 : alphaPart 377 12 = 5185719868755235233807730 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_13 : alphaPart 377 13 = 5163141062340153077107857 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_14 : alphaPart 377 14 = 5221863295942532293398208 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_15 : alphaPart 377 15 = 4175203877813929238907768 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_16 : alphaPart 377 16 = 5057697181273643568701705 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_17 : alphaPart 377 17 = 3309250596707944812203054 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_18 : alphaPart 377 18 = 4372697838352753085216846 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_19 : alphaPart 377 19 = 3632947078262373765465125 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_20 : alphaPart 377 20 = 5152025223174289338849785 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_21 : alphaPart 377 21 = 4092106157081759061285032 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_22 : alphaPart 377 22 = 6668012167546567272687211 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_23 : alphaPart 377 23 = 5120279344716348499716544 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_24 : alphaPart 377 24 = 4635942229354021329000028 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_25 : alphaPart 377 25 = 6499155310568531577562774 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_26 : alphaPart 377 26 = 5523534295416379104732786 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_27 : alphaPart 377 27 = 3897785298905627927601904 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_28 : alphaPart 377 28 = 5777467380477206615813006 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_29 : alphaPart 377 29 = 5549806828505945275178902 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_30 : alphaPart 377 30 = 3723628556834822988081617 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_31 : alphaPart 377 31 = 4375011243744551786929421 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_32 : alphaPart 377 32 = 3390989894424904834740143 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_33 : alphaPart 377 33 = 6234956392250690251689758 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_34 : alphaPart 377 34 = 5661557453816916039489123 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_35 : alphaPart 377 35 = 5174849120141856999539038 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_36 : alphaPart 377 36 = 5431967455452697342701453 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_37 : alphaPart 377 37 = 4335394598459840129170530 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_38 : alphaPart 377 38 = 5205301358358657367653197 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_39 : alphaPart 377 39 = 4769090389970413490245672 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_40 : alphaPart 377 40 = 4351082894248677076648318 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_41 : alphaPart 377 41 = 5194563525540874150747842 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_42 : alphaPart 377 42 = 5095583434788019711532001 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_43 : alphaPart 377 43 = 5728012445209979476938984 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_44 : alphaPart 377 44 = 4800098604718436732214141 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_45 : alphaPart 377 45 = 5451460304521525175051028 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_46 : alphaPart 377 46 = 3687223318791476526942235 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_47 : alphaPart 377 47 = 4970915604249040081868132 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_48 : alphaPart 377 48 = 5564151132231068443470190 := by
  rw [alpha_special_eq_377]
  decide +kernel
theorem alpha_part_377_49 : alphaPart 377 49 = 5256462829906337821910040 := by
  rw [alpha_special_eq_377]
  decide +kernel

def alphaValues377 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6217308411515845120231233 else (if b < 2 then 4302770776196840328939964 else 5205813925360516425393819)) else (if b < 4 then 3364023351639248467369374 else (if b < 5 then 4658056477731869582607482 else 4152520286565086385132342))) else (if b < 9 then (if b < 7 then 4159922909110445815445257 else (if b < 8 then 5823394868617033422986905 else 3981479862529291130033175)) else (if b < 10 then 4317511282926178562515980 else (if b < 11 then 5593397716269697419843935 else 5106310033589995075753321)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5185719868755235233807730 else (if b < 14 then 5163141062340153077107857 else 5221863295942532293398208)) else (if b < 16 then 4175203877813929238907768 else (if b < 17 then 5057697181273643568701705 else 3309250596707944812203054))) else (if b < 21 then (if b < 19 then 4372697838352753085216846 else (if b < 20 then 3632947078262373765465125 else 5152025223174289338849785)) else (if b < 23 then (if b < 22 then 4092106157081759061285032 else 6668012167546567272687211) else (if b < 24 then 5120279344716348499716544 else 4635942229354021329000028))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6499155310568531577562774 else (if b < 27 then 5523534295416379104732786 else 3897785298905627927601904)) else (if b < 29 then 5777467380477206615813006 else (if b < 30 then 5549806828505945275178902 else 3723628556834822988081617))) else (if b < 34 then (if b < 32 then 4375011243744551786929421 else (if b < 33 then 3390989894424904834740143 else 6234956392250690251689758)) else (if b < 35 then 5661557453816916039489123 else (if b < 36 then 5174849120141856999539038 else 5431967455452697342701453)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4335394598459840129170530 else (if b < 39 then 5205301358358657367653197 else 4769090389970413490245672)) else (if b < 41 then 4351082894248677076648318 else (if b < 42 then 5194563525540874150747842 else 5095583434788019711532001))) else (if b < 46 then (if b < 44 then 5728012445209979476938984 else (if b < 45 then 4800098604718436732214141 else 5451460304521525175051028)) else (if b < 48 then (if b < 47 then 3687223318791476526942235 else 4970915604249040081868132) else (if b < 49 then 5564151132231068443470190 else 5256462829906337821910040))))))

theorem alpha_row_377 : alphaRow 377 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 377 380000000000000000000000000 alphaValues377
  · intro b
    fin_cases b
    · exact alpha_part_377_0
    · exact alpha_part_377_1
    · exact alpha_part_377_2
    · exact alpha_part_377_3
    · exact alpha_part_377_4
    · exact alpha_part_377_5
    · exact alpha_part_377_6
    · exact alpha_part_377_7
    · exact alpha_part_377_8
    · exact alpha_part_377_9
    · exact alpha_part_377_10
    · exact alpha_part_377_11
    · exact alpha_part_377_12
    · exact alpha_part_377_13
    · exact alpha_part_377_14
    · exact alpha_part_377_15
    · exact alpha_part_377_16
    · exact alpha_part_377_17
    · exact alpha_part_377_18
    · exact alpha_part_377_19
    · exact alpha_part_377_20
    · exact alpha_part_377_21
    · exact alpha_part_377_22
    · exact alpha_part_377_23
    · exact alpha_part_377_24
    · exact alpha_part_377_25
    · exact alpha_part_377_26
    · exact alpha_part_377_27
    · exact alpha_part_377_28
    · exact alpha_part_377_29
    · exact alpha_part_377_30
    · exact alpha_part_377_31
    · exact alpha_part_377_32
    · exact alpha_part_377_33
    · exact alpha_part_377_34
    · exact alpha_part_377_35
    · exact alpha_part_377_36
    · exact alpha_part_377_37
    · exact alpha_part_377_38
    · exact alpha_part_377_39
    · exact alpha_part_377_40
    · exact alpha_part_377_41
    · exact alpha_part_377_42
    · exact alpha_part_377_43
    · exact alpha_part_377_44
    · exact alpha_part_377_45
    · exact alpha_part_377_46
    · exact alpha_part_377_47
    · exact alpha_part_377_48
    · exact alpha_part_377_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
