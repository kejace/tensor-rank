module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized287 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178333991441019469702319642 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_287 (col : Nat) : specialized287 col = jrNat 287 col := by
  rfl

def alphaSpecial287 (b : Nat) : Nat :=
  sumNat (fun j => (specialized287 (20*b+j) - if 287 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_287 (b : Nat) : alphaPart 287 b = alphaSpecial287 b := by
  unfold alphaPart alphaSpecial287
  simp only [specialized_correct_287]

theorem alpha_part_287_0 : alphaPart 287 0 = 5020233664121668050676084 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_1 : alphaPart 287 1 = 6624781455198695173343059 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_2 : alphaPart 287 2 = 6281547866557500053176488 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_3 : alphaPart 287 3 = 5401762529448547773142511 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_4 : alphaPart 287 4 = 6362879284513184182506649 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_5 : alphaPart 287 5 = 7339927330250974157777219 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_6 : alphaPart 287 6 = 6847748576450911420552638 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_7 : alphaPart 287 7 = 6437074105141083654259585 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_8 : alphaPart 287 8 = 5699522693650430862336936 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_9 : alphaPart 287 9 = 6724532672647377354362024 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_10 : alphaPart 287 10 = 5470850405724955226230071 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_11 : alphaPart 287 11 = 6566297879160505330500827 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_12 : alphaPart 287 12 = 5301512384944512599218211 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_13 : alphaPart 287 13 = 7306458668426404352997907 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_14 : alphaPart 287 14 = 5510224379985598823490194 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_15 : alphaPart 287 15 = 8237841450299136581994483 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_16 : alphaPart 287 16 = 7287066356851156122437640 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_17 : alphaPart 287 17 = 6358538750574342878339554 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_18 : alphaPart 287 18 = 5933484678807807394478221 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_19 : alphaPart 287 19 = 5584154805351272615129082 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_20 : alphaPart 287 20 = 6379999271854123844816423 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_21 : alphaPart 287 21 = 5451048967908353976677102 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_22 : alphaPart 287 22 = 7061262477286806385824211 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_23 : alphaPart 287 23 = 5322502910200183091684437 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_24 : alphaPart 287 24 = 5126243250210822273095126 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_25 : alphaPart 287 25 = 8835331202694444739019992 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_26 : alphaPart 287 26 = 6073398417219043327620481 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_27 : alphaPart 287 27 = 8208001811860443034393824 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_28 : alphaPart 287 28 = 5779629776881226882663194 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_29 : alphaPart 287 29 = 5943854502598015580679730 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_30 : alphaPart 287 30 = 6373858093348768621795507 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_31 : alphaPart 287 31 = 4941231706790585789965645 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_32 : alphaPart 287 32 = 7060497520781769139990138 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_33 : alphaPart 287 33 = 5775003490846518538263379 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_34 : alphaPart 287 34 = 5420901799923832638298413 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_35 : alphaPart 287 35 = 5842876272155130971188545 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_36 : alphaPart 287 36 = 5864534261275489626120378 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_37 : alphaPart 287 37 = 5826737565889035945420479 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_38 : alphaPart 287 38 = 5798870917602995258860427 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_39 : alphaPart 287 39 = 4797326275536881242294434 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_40 : alphaPart 287 40 = 6302996853507599394469007 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_41 : alphaPart 287 41 = 6296215021703733742111476 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_42 : alphaPart 287 42 = 6350309528956161662887517 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_43 : alphaPart 287 43 = 6863997219206939227895863 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_44 : alphaPart 287 44 = 6983184403780673378592661 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_45 : alphaPart 287 45 = 5277189415727118134161221 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_46 : alphaPart 287 46 = 4864925897803595900485702 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_47 : alphaPart 287 47 = 4896893599598811421623098 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_48 : alphaPart 287 48 = 7945199999061425050298827 := by
  rw [alpha_special_eq_287]
  decide +kernel
theorem alpha_part_287_49 : alphaPart 287 49 = 4949398792146214063126056 := by
  rw [alpha_special_eq_287]
  decide +kernel

def alphaValues287 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5020233664121668050676084 else (if b < 2 then 6624781455198695173343059 else 6281547866557500053176488)) else (if b < 4 then 5401762529448547773142511 else (if b < 5 then 6362879284513184182506649 else 7339927330250974157777219))) else (if b < 9 then (if b < 7 then 6847748576450911420552638 else (if b < 8 then 6437074105141083654259585 else 5699522693650430862336936)) else (if b < 10 then 6724532672647377354362024 else (if b < 11 then 5470850405724955226230071 else 6566297879160505330500827)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5301512384944512599218211 else (if b < 14 then 7306458668426404352997907 else 5510224379985598823490194)) else (if b < 16 then 8237841450299136581994483 else (if b < 17 then 7287066356851156122437640 else 6358538750574342878339554))) else (if b < 21 then (if b < 19 then 5933484678807807394478221 else (if b < 20 then 5584154805351272615129082 else 6379999271854123844816423)) else (if b < 23 then (if b < 22 then 5451048967908353976677102 else 7061262477286806385824211) else (if b < 24 then 5322502910200183091684437 else 5126243250210822273095126))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8835331202694444739019992 else (if b < 27 then 6073398417219043327620481 else 8208001811860443034393824)) else (if b < 29 then 5779629776881226882663194 else (if b < 30 then 5943854502598015580679730 else 6373858093348768621795507))) else (if b < 34 then (if b < 32 then 4941231706790585789965645 else (if b < 33 then 7060497520781769139990138 else 5775003490846518538263379)) else (if b < 35 then 5420901799923832638298413 else (if b < 36 then 5842876272155130971188545 else 5864534261275489626120378)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5826737565889035945420479 else (if b < 39 then 5798870917602995258860427 else 4797326275536881242294434)) else (if b < 41 then 6302996853507599394469007 else (if b < 42 then 6296215021703733742111476 else 6350309528956161662887517))) else (if b < 46 then (if b < 44 then 6863997219206939227895863 else (if b < 45 then 6983184403780673378592661 else 5277189415727118134161221)) else (if b < 48 then (if b < 47 then 4864925897803595900485702 else 4896893599598811421623098) else (if b < 49 then 7945199999061425050298827 else 4949398792146214063126056))))))

theorem alpha_row_287 : alphaRow 287 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 287 380000000000000000000000000 alphaValues287
  · intro b
    fin_cases b
    · exact alpha_part_287_0
    · exact alpha_part_287_1
    · exact alpha_part_287_2
    · exact alpha_part_287_3
    · exact alpha_part_287_4
    · exact alpha_part_287_5
    · exact alpha_part_287_6
    · exact alpha_part_287_7
    · exact alpha_part_287_8
    · exact alpha_part_287_9
    · exact alpha_part_287_10
    · exact alpha_part_287_11
    · exact alpha_part_287_12
    · exact alpha_part_287_13
    · exact alpha_part_287_14
    · exact alpha_part_287_15
    · exact alpha_part_287_16
    · exact alpha_part_287_17
    · exact alpha_part_287_18
    · exact alpha_part_287_19
    · exact alpha_part_287_20
    · exact alpha_part_287_21
    · exact alpha_part_287_22
    · exact alpha_part_287_23
    · exact alpha_part_287_24
    · exact alpha_part_287_25
    · exact alpha_part_287_26
    · exact alpha_part_287_27
    · exact alpha_part_287_28
    · exact alpha_part_287_29
    · exact alpha_part_287_30
    · exact alpha_part_287_31
    · exact alpha_part_287_32
    · exact alpha_part_287_33
    · exact alpha_part_287_34
    · exact alpha_part_287_35
    · exact alpha_part_287_36
    · exact alpha_part_287_37
    · exact alpha_part_287_38
    · exact alpha_part_287_39
    · exact alpha_part_287_40
    · exact alpha_part_287_41
    · exact alpha_part_287_42
    · exact alpha_part_287_43
    · exact alpha_part_287_44
    · exact alpha_part_287_45
    · exact alpha_part_287_46
    · exact alpha_part_287_47
    · exact alpha_part_287_48
    · exact alpha_part_287_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
