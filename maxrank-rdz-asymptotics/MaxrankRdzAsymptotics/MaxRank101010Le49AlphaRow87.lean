module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized87 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177202117140468026014142636 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_87 (col : Nat) : specialized87 col = jrNat 87 col := by
  rfl

def alphaSpecial87 (b : Nat) : Nat :=
  sumNat (fun j => (specialized87 (20*b+j) - if 87 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_87 (b : Nat) : alphaPart 87 b = alphaSpecial87 b := by
  unfold alphaPart alphaSpecial87
  simp only [specialized_correct_87]

theorem alpha_part_87_0 : alphaPart 87 0 = 5305959092308406068955256 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_1 : alphaPart 87 1 = 7122158709520389017959023 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_2 : alphaPart 87 2 = 4321562951007061059667313 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_3 : alphaPart 87 3 = 7255503035559426716711339 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_4 : alphaPart 87 4 = 5105034910735740058636157 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_5 : alphaPart 87 5 = 7339845841070503024516000 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_6 : alphaPart 87 6 = 6939342308726056570769478 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_7 : alphaPart 87 7 = 6710237110999098058723641 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_8 : alphaPart 87 8 = 6754093178616491021606135 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_9 : alphaPart 87 9 = 5226528158213309277546409 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_10 : alphaPart 87 10 = 5226582546983612325095632 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_11 : alphaPart 87 11 = 6267868948615439060247582 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_12 : alphaPart 87 12 = 5134874716793403822788444 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_13 : alphaPart 87 13 = 6838841722231342862038106 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_14 : alphaPart 87 14 = 3480464574386918449453959 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_15 : alphaPart 87 15 = 6120568254945537147266822 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_16 : alphaPart 87 16 = 5792768971920578568726826 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_17 : alphaPart 87 17 = 5094735915275699080018434 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_18 : alphaPart 87 18 = 4550355527926780703897213 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_19 : alphaPart 87 19 = 6477019175900632650506839 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_20 : alphaPart 87 20 = 5846287048106945764770063 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_21 : alphaPart 87 21 = 7498937987832521600100269 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_22 : alphaPart 87 22 = 6126274310322406167455209 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_23 : alphaPart 87 23 = 5942434033546748212996338 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_24 : alphaPart 87 24 = 7562258067858820209653551 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_25 : alphaPart 87 25 = 6300999041998375080619860 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_26 : alphaPart 87 26 = 5128666115940305958716008 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_27 : alphaPart 87 27 = 7230658676572938233652470 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_28 : alphaPart 87 28 = 7107417787259273087644382 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_29 : alphaPart 87 29 = 4145112125225967823030146 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_30 : alphaPart 87 30 = 6304066836506089241230918 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_31 : alphaPart 87 31 = 7168344977511532321930100 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_32 : alphaPart 87 32 = 6479774794810356390299835 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_33 : alphaPart 87 33 = 6940762691555764981390753 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_34 : alphaPart 87 34 = 7137397734874485753633050 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_35 : alphaPart 87 35 = 4222761773637107134849928 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_36 : alphaPart 87 36 = 6066671063093582561261193 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_37 : alphaPart 87 37 = 6671815197123154491468972 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_38 : alphaPart 87 38 = 5677869582341246284580916 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_39 : alphaPart 87 39 = 6299392697452879366199341 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_40 : alphaPart 87 40 = 4728260008427065386590873 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_41 : alphaPart 87 41 = 5622047635134661920091883 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_42 : alphaPart 87 42 = 4922080070566813425511462 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_43 : alphaPart 87 43 = 6168548554153488928317312 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_44 : alphaPart 87 44 = 6293058200659330144762486 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_45 : alphaPart 87 45 = 7085532329067474976257387 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_46 : alphaPart 87 46 = 6211349435579165599912007 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_47 : alphaPart 87 47 = 5868881509896319945281622 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_48 : alphaPart 87 48 = 4306181950300208272374363 := by
  rw [alpha_special_eq_87]
  decide +kernel
theorem alpha_part_87_49 : alphaPart 87 49 = 5515700453922973987521340 := by
  rw [alpha_special_eq_87]
  decide +kernel

def alphaValues87 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5305959092308406068955256 else (if b < 2 then 7122158709520389017959023 else 4321562951007061059667313)) else (if b < 4 then 7255503035559426716711339 else (if b < 5 then 5105034910735740058636157 else 7339845841070503024516000))) else (if b < 9 then (if b < 7 then 6939342308726056570769478 else (if b < 8 then 6710237110999098058723641 else 6754093178616491021606135)) else (if b < 10 then 5226528158213309277546409 else (if b < 11 then 5226582546983612325095632 else 6267868948615439060247582)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5134874716793403822788444 else (if b < 14 then 6838841722231342862038106 else 3480464574386918449453959)) else (if b < 16 then 6120568254945537147266822 else (if b < 17 then 5792768971920578568726826 else 5094735915275699080018434))) else (if b < 21 then (if b < 19 then 4550355527926780703897213 else (if b < 20 then 6477019175900632650506839 else 5846287048106945764770063)) else (if b < 23 then (if b < 22 then 7498937987832521600100269 else 6126274310322406167455209) else (if b < 24 then 5942434033546748212996338 else 7562258067858820209653551))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6300999041998375080619860 else (if b < 27 then 5128666115940305958716008 else 7230658676572938233652470)) else (if b < 29 then 7107417787259273087644382 else (if b < 30 then 4145112125225967823030146 else 6304066836506089241230918))) else (if b < 34 then (if b < 32 then 7168344977511532321930100 else (if b < 33 then 6479774794810356390299835 else 6940762691555764981390753)) else (if b < 35 then 7137397734874485753633050 else (if b < 36 then 4222761773637107134849928 else 6066671063093582561261193)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6671815197123154491468972 else (if b < 39 then 5677869582341246284580916 else 6299392697452879366199341)) else (if b < 41 then 4728260008427065386590873 else (if b < 42 then 5622047635134661920091883 else 4922080070566813425511462))) else (if b < 46 then (if b < 44 then 6168548554153488928317312 else (if b < 45 then 6293058200659330144762486 else 7085532329067474976257387)) else (if b < 48 then (if b < 47 then 6211349435579165599912007 else 5868881509896319945281622) else (if b < 49 then 4306181950300208272374363 else 5515700453922973987521340))))))

theorem alpha_row_87 : alphaRow 87 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 87 380000000000000000000000000 alphaValues87
  · intro b
    fin_cases b
    · exact alpha_part_87_0
    · exact alpha_part_87_1
    · exact alpha_part_87_2
    · exact alpha_part_87_3
    · exact alpha_part_87_4
    · exact alpha_part_87_5
    · exact alpha_part_87_6
    · exact alpha_part_87_7
    · exact alpha_part_87_8
    · exact alpha_part_87_9
    · exact alpha_part_87_10
    · exact alpha_part_87_11
    · exact alpha_part_87_12
    · exact alpha_part_87_13
    · exact alpha_part_87_14
    · exact alpha_part_87_15
    · exact alpha_part_87_16
    · exact alpha_part_87_17
    · exact alpha_part_87_18
    · exact alpha_part_87_19
    · exact alpha_part_87_20
    · exact alpha_part_87_21
    · exact alpha_part_87_22
    · exact alpha_part_87_23
    · exact alpha_part_87_24
    · exact alpha_part_87_25
    · exact alpha_part_87_26
    · exact alpha_part_87_27
    · exact alpha_part_87_28
    · exact alpha_part_87_29
    · exact alpha_part_87_30
    · exact alpha_part_87_31
    · exact alpha_part_87_32
    · exact alpha_part_87_33
    · exact alpha_part_87_34
    · exact alpha_part_87_35
    · exact alpha_part_87_36
    · exact alpha_part_87_37
    · exact alpha_part_87_38
    · exact alpha_part_87_39
    · exact alpha_part_87_40
    · exact alpha_part_87_41
    · exact alpha_part_87_42
    · exact alpha_part_87_43
    · exact alpha_part_87_44
    · exact alpha_part_87_45
    · exact alpha_part_87_46
    · exact alpha_part_87_47
    · exact alpha_part_87_48
    · exact alpha_part_87_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
