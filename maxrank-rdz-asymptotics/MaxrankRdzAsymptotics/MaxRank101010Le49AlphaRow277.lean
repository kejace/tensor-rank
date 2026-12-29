module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized277 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1173194837210183080317340 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r987 col / rDen col % 65536))) + (1226377679585603405744090 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r997 col / rDen col % 65536))) + (1299132387971749706888041 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1007 col / rDen col % 65536))) + (1221144557446662228012572 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1017 col / rDen col % 65536))) + (1103724982169877850648944 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1027 col / rDen col % 65536))) + (1242801400861818040086004 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1037 col / rDen col % 65536))) + (1253495846591870843136726 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1047 col / rDen col % 65536))) + (1195050011392901009757856 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1057 col / rDen col % 65536))) + (1223637437556119959239206 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1067 col / rDen col % 65536))) + (1213807919362462509475454 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1077 col / rDen col % 65536))) + (1231313380985844746968081 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1087 col / rDen col % 65536))) + (1068755558725205595290276 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1097 col / rDen col % 65536))) + (1420744933001993461400164 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1107 col / rDen col % 65536))) + (1196903503614750441490094 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1117 col / rDen col % 65536))) + (992874490522109112484985 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1127 col / rDen col % 65536))) + (1241577031894617290731764 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1137 col / rDen col % 65536))) + (1354377561295578432391072 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1147 col / rDen col % 65536))) + (1296712168944898769192380 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1157 col / rDen col % 65536))) + (1434235865020890821036938 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1167 col / rDen col % 65536))) + (1119429687471921677228012 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1177 col / rDen col % 65536))) + (1244199491330984474124364 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1187 col / rDen col % 65536))) + (1177870099575154007056692 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1197 col / rDen col % 65536))) + (1222123089604410227572540 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1207 col / rDen col % 65536))) + (1017650901130385453654011 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1217 col / rDen col % 65536))) + (1429275672459519262682539 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1227 col / rDen col % 65536))) + (1209878843974824488041237 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1237 col / rDen col % 65536))) + (1232472484758290649359872 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1247 col / rDen col % 65536))) + (1273580320070573697187270 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1257 col / rDen col % 65536))) + (1205951889221388828880285 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1267 col / rDen col % 65536))) + (1299228942069207564218098 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1277 col / rDen col % 65536))) + (1151973879107324326250232 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1287 col / rDen col % 65536))) + (1204916235482257934156992 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1297 col / rDen col % 65536))) + (1222569010065226952885751 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1307 col / rDen col % 65536))) + (1340796168329360705771344 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1317 col / rDen col % 65536))) + (1215479290015615060581849 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1327 col / rDen col % 65536))) + (1176504875932592601777600 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1337 col / rDen col % 65536))) + (1296248647419069545961234 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1347 col / rDen col % 65536))) + (1010339277928481990701354 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1357 col / rDen col % 65536))) + (1161498429122099823708426 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1367 col / rDen col % 65536))) + (1255808081297116736390650 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1377 col / rDen col % 65536))) + (1231941924284306885864532 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1387 col / rDen col % 65536))) + (1223333776350991720860076 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1397 col / rDen col % 65536))) + (1134846468216830330404764 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1407 col / rDen col % 65536))) + (1158644079581514171393991 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1417 col / rDen col % 65536))) + (1123850638695456857747956 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1427 col / rDen col % 65536))) + (1154405755326199629965681 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1437 col / rDen col % 65536))) + (1246000143744100608823831 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1447 col / rDen col % 65536))) + (1164324846617824623573392 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1457 col / rDen col % 65536))) + (1108364810308563993951371 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177458744548894040255783523 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_277 (col : Nat) : specialized277 col = jrNat 277 col := by
  rfl

def alphaSpecial277 (b : Nat) : Nat :=
  sumNat (fun j => (specialized277 (20*b+j) - if 277 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_277 (b : Nat) : alphaPart 277 b = alphaSpecial277 b := by
  unfold alphaPart alphaSpecial277
  simp only [specialized_correct_277]

theorem alpha_part_277_0 : alphaPart 277 0 = 6285377672749409266387048 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_1 : alphaPart 277 1 = 5379363145540461010409138 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_2 : alphaPart 277 2 = 7113930945149188139702921 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_3 : alphaPart 277 3 = 4831419150974754613719772 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_4 : alphaPart 277 4 = 6032402429928889532077709 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_5 : alphaPart 277 5 = 6394885976456215643922721 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_6 : alphaPart 277 6 = 5898443472859930808148836 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_7 : alphaPart 277 7 = 4245794628582142126666238 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_8 : alphaPart 277 8 = 4913515277554202225187084 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_9 : alphaPart 277 9 = 5093484403224730735611913 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_10 : alphaPart 277 10 = 5676011164747386204398795 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_11 : alphaPart 277 11 = 6022692518572430777605724 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_12 : alphaPart 277 12 = 6848632947743595396752233 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_13 : alphaPart 277 13 = 6902070262601006732348689 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_14 : alphaPart 277 14 = 7211351344316154951886366 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_15 : alphaPart 277 15 = 4886724802516787161588551 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_16 : alphaPart 277 16 = 5895966454880607715261258 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_17 : alphaPart 277 17 = 5644430855493636674414485 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_18 : alphaPart 277 18 = 5572281953720170609717467 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_19 : alphaPart 277 19 = 5967373468540937795279260 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_20 : alphaPart 277 20 = 5414976774024258631368298 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_21 : alphaPart 277 21 = 3176732568080872281378286 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_22 : alphaPart 277 22 = 4519198197517497737840009 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_23 : alphaPart 277 23 = 4998358676532479740202586 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_24 : alphaPart 277 24 = 4570136714007325155764391 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_25 : alphaPart 277 25 = 6882440915495729209046972 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_26 : alphaPart 277 26 = 5779456361239418893794726 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_27 : alphaPart 277 27 = 6878345269860119327632159 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_28 : alphaPart 277 28 = 5664966301739035640616952 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_29 : alphaPart 277 29 = 5202858057605843367250146 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_30 : alphaPart 277 30 = 5121179213260850855633362 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_31 : alphaPart 277 31 = 6749324753483967105445965 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_32 : alphaPart 277 32 = 6957038547560105545740879 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_33 : alphaPart 277 33 = 5123046057733460830393099 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_34 : alphaPart 277 34 = 5848337297235528086230397 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_35 : alphaPart 277 35 = 5836245310397638518423969 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_36 : alphaPart 277 36 = 5407525322822018686504383 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_37 : alphaPart 277 37 = 7216335730914968168452736 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_38 : alphaPart 277 38 = 6870493484669707354354395 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_39 : alphaPart 277 39 = 5056444248772623387957100 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_40 : alphaPart 277 40 = 5169187373988412544272157 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_41 : alphaPart 277 41 = 6094011014405044307323298 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_42 : alphaPart 277 42 = 7131089545603076822629419 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_43 : alphaPart 277 43 = 3918825684585982434310086 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_44 : alphaPart 277 44 = 4307021760247594710869878 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_45 : alphaPart 277 45 = 4989521850169712968589210 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_46 : alphaPart 277 46 = 4166210795119326669065211 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_47 : alphaPart 277 47 = 5134387833534958928272882 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_48 : alphaPart 277 48 = 4305466141808423430490674 := by
  rw [alpha_special_eq_277]
  decide +kernel
theorem alpha_part_277_49 : alphaPart 277 49 = 5223465769255478344240603 := by
  rw [alpha_special_eq_277]
  decide +kernel

def alphaValues277 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6285377672749409266387048 else (if b < 2 then 5379363145540461010409138 else 7113930945149188139702921)) else (if b < 4 then 4831419150974754613719772 else (if b < 5 then 6032402429928889532077709 else 6394885976456215643922721))) else (if b < 9 then (if b < 7 then 5898443472859930808148836 else (if b < 8 then 4245794628582142126666238 else 4913515277554202225187084)) else (if b < 10 then 5093484403224730735611913 else (if b < 11 then 5676011164747386204398795 else 6022692518572430777605724)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6848632947743595396752233 else (if b < 14 then 6902070262601006732348689 else 7211351344316154951886366)) else (if b < 16 then 4886724802516787161588551 else (if b < 17 then 5895966454880607715261258 else 5644430855493636674414485))) else (if b < 21 then (if b < 19 then 5572281953720170609717467 else (if b < 20 then 5967373468540937795279260 else 5414976774024258631368298)) else (if b < 23 then (if b < 22 then 3176732568080872281378286 else 4519198197517497737840009) else (if b < 24 then 4998358676532479740202586 else 4570136714007325155764391))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6882440915495729209046972 else (if b < 27 then 5779456361239418893794726 else 6878345269860119327632159)) else (if b < 29 then 5664966301739035640616952 else (if b < 30 then 5202858057605843367250146 else 5121179213260850855633362))) else (if b < 34 then (if b < 32 then 6749324753483967105445965 else (if b < 33 then 6957038547560105545740879 else 5123046057733460830393099)) else (if b < 35 then 5848337297235528086230397 else (if b < 36 then 5836245310397638518423969 else 5407525322822018686504383)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7216335730914968168452736 else (if b < 39 then 6870493484669707354354395 else 5056444248772623387957100)) else (if b < 41 then 5169187373988412544272157 else (if b < 42 then 6094011014405044307323298 else 7131089545603076822629419))) else (if b < 46 then (if b < 44 then 3918825684585982434310086 else (if b < 45 then 4307021760247594710869878 else 4989521850169712968589210)) else (if b < 48 then (if b < 47 then 4166210795119326669065211 else 5134387833534958928272882) else (if b < 49 then 4305466141808423430490674 else 5223465769255478344240603))))))

theorem alpha_row_277 : alphaRow 277 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 277 380000000000000000000000000 alphaValues277
  · intro b
    fin_cases b
    · exact alpha_part_277_0
    · exact alpha_part_277_1
    · exact alpha_part_277_2
    · exact alpha_part_277_3
    · exact alpha_part_277_4
    · exact alpha_part_277_5
    · exact alpha_part_277_6
    · exact alpha_part_277_7
    · exact alpha_part_277_8
    · exact alpha_part_277_9
    · exact alpha_part_277_10
    · exact alpha_part_277_11
    · exact alpha_part_277_12
    · exact alpha_part_277_13
    · exact alpha_part_277_14
    · exact alpha_part_277_15
    · exact alpha_part_277_16
    · exact alpha_part_277_17
    · exact alpha_part_277_18
    · exact alpha_part_277_19
    · exact alpha_part_277_20
    · exact alpha_part_277_21
    · exact alpha_part_277_22
    · exact alpha_part_277_23
    · exact alpha_part_277_24
    · exact alpha_part_277_25
    · exact alpha_part_277_26
    · exact alpha_part_277_27
    · exact alpha_part_277_28
    · exact alpha_part_277_29
    · exact alpha_part_277_30
    · exact alpha_part_277_31
    · exact alpha_part_277_32
    · exact alpha_part_277_33
    · exact alpha_part_277_34
    · exact alpha_part_277_35
    · exact alpha_part_277_36
    · exact alpha_part_277_37
    · exact alpha_part_277_38
    · exact alpha_part_277_39
    · exact alpha_part_277_40
    · exact alpha_part_277_41
    · exact alpha_part_277_42
    · exact alpha_part_277_43
    · exact alpha_part_277_44
    · exact alpha_part_277_45
    · exact alpha_part_277_46
    · exact alpha_part_277_47
    · exact alpha_part_277_48
    · exact alpha_part_277_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
