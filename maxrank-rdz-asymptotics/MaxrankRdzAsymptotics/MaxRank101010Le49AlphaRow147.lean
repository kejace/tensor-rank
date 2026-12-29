module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized147 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1161918454500522589894012 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r987 col / rDen col % 65536))) + (1226740812933120149055206 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r997 col / rDen col % 65536))) + (1301109390357369854243511 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1007 col / rDen col % 65536))) + (1202134649704277869494632 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1017 col / rDen col % 65536))) + (1278585538458063608018500 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1027 col / rDen col % 65536))) + (1095282044771261372959468 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1037 col / rDen col % 65536))) + (1113940864559190392566326 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1047 col / rDen col % 65536))) + (1064126264546118478506036 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1057 col / rDen col % 65536))) + (1235459994653692336478776 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1067 col / rDen col % 65536))) + (1210751421726004187162680 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1077 col / rDen col % 65536))) + (1178062655032908904299835 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1087 col / rDen col % 65536))) + (745640776777997096662762 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1097 col / rDen col % 65536))) + (1142418350981696679145084 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1107 col / rDen col % 65536))) + (1219676798198931255885244 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1117 col / rDen col % 65536))) + (1112338371429488221813951 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1127 col / rDen col % 65536))) + (1212275261518384845720391 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1137 col / rDen col % 65536))) + (1161573605667160302264704 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1147 col / rDen col % 65536))) + (1168259904139015207250407 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1157 col / rDen col % 65536))) + (1424481869094986971675468 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1167 col / rDen col % 65536))) + (1363402341514858289468176 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1177 col / rDen col % 65536))) + (1319542759306897065330616 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1187 col / rDen col % 65536))) + (1047073773106301393487052 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1197 col / rDen col % 65536))) + (1217476187248513172072084 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1207 col / rDen col % 65536))) + (1193587728766980698574169 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1217 col / rDen col % 65536))) + (1136276617418161685275952 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1227 col / rDen col % 65536))) + (1227423811449450508868502 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1237 col / rDen col % 65536))) + (1204299106098147279053824 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1247 col / rDen col % 65536))) + (1258765591785739111335889 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1257 col / rDen col % 65536))) + (1212137489774606186069913 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1267 col / rDen col % 65536))) + (1451492966825513545711164 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1277 col / rDen col % 65536))) + (1287013234636735601724920 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1287 col / rDen col % 65536))) + (1218534235185708851313484 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1297 col / rDen col % 65536))) + (1250609310703590129639876 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1307 col / rDen col % 65536))) + (1171170224592499629370884 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1317 col / rDen col % 65536))) + (1210269297226742365649679 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1327 col / rDen col % 65536))) + (1180718966705521922021264 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1337 col / rDen col % 65536))) + (1347944069787798951482964 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1347 col / rDen col % 65536))) + (1026598207247876432223220 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1357 col / rDen col % 65536))) + (1184548933879643771438476 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1367 col / rDen col % 65536))) + (1217746202409165925304023 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1377 col / rDen col % 65536))) + (1198074616479513390559516 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1387 col / rDen col % 65536))) + (1243837919494863167166701 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1397 col / rDen col % 65536))) + (1017707774358083350432152 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1407 col / rDen col % 65536))) + (1174992642599477666604289 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1417 col / rDen col % 65536))) + (1279445781646501105421404 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1427 col / rDen col % 65536))) + (1207373776898181081345056 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1437 col / rDen col % 65536))) + (1266156440904350583239010 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1447 col / rDen col % 65536))) + (1253479886693616214615258 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1457 col / rDen col % 65536))) + (1206615289013338572045591 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177302652500322159854481969 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_147 (col : Nat) : specialized147 col = jrNat 147 col := by
  rfl

def alphaSpecial147 (b : Nat) : Nat :=
  sumNat (fun j => (specialized147 (20*b+j) - if 147 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_147 (b : Nat) : alphaPart 147 b = alphaSpecial147 b := by
  unfold alphaPart alphaSpecial147
  simp only [specialized_correct_147]

theorem alpha_part_147_0 : alphaPart 147 0 = 5144492035895103422454585 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_1 : alphaPart 147 1 = 2821129096543491575499900 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_2 : alphaPart 147 2 = 5326448787241711073847277 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_3 : alphaPart 147 3 = 4146758472688894053183995 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_4 : alphaPart 147 4 = 6290473866840557348395079 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_5 : alphaPart 147 5 = 5986719176425700507733953 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_6 : alphaPart 147 6 = 5860688888572471086197430 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_7 : alphaPart 147 7 = 4879314479156391799593233 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_8 : alphaPart 147 8 = 4727881401846809467872769 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_9 : alphaPart 147 9 = 4810229386092236242541743 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_10 : alphaPart 147 10 = 5134523910849235140930111 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_11 : alphaPart 147 11 = 4822167180827605416147395 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_12 : alphaPart 147 12 = 5081238361179305255472457 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_13 : alphaPart 147 13 = 5526049342669826421876281 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_14 : alphaPart 147 14 = 6637160062434425879311900 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_15 : alphaPart 147 15 = 4357726769064691741246007 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_16 : alphaPart 147 16 = 4732083881716924250960764 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_17 : alphaPart 147 17 = 6054697470184630867034491 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_18 : alphaPart 147 18 = 5263159424274230353730363 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_19 : alphaPart 147 19 = 6106511117278788962882325 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_20 : alphaPart 147 20 = 5481630663202003942599895 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_21 : alphaPart 147 21 = 7576303236316727144555415 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_22 : alphaPart 147 22 = 6186575928427131178288667 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_23 : alphaPart 147 23 = 3854198218270606871876792 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_24 : alphaPart 147 24 = 4046615186464010404445020 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_25 : alphaPart 147 25 = 4286160740821290095350848 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_26 : alphaPart 147 26 = 4894488318881450332340767 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_27 : alphaPart 147 27 = 4118100889312445610302536 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_28 : alphaPart 147 28 = 6706544917605206361505322 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_29 : alphaPart 147 29 = 4339453436065482743813583 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_30 : alphaPart 147 30 = 5949992592266659931715010 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_31 : alphaPart 147 31 = 5476583942616949768742010 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_32 : alphaPart 147 32 = 4681292170808398086905343 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_33 : alphaPart 147 33 = 4907505058308825880194275 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_34 : alphaPart 147 34 = 4945881956128094922070225 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_35 : alphaPart 147 35 = 4830287741991623339442897 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_36 : alphaPart 147 36 = 5537306301033721592978915 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_37 : alphaPart 147 37 = 5924412905021121936975710 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_38 : alphaPart 147 38 = 4611714545998348499416523 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_39 : alphaPart 147 39 = 5068837909789327572497883 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_40 : alphaPart 147 40 = 4628674267876043639714680 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_41 : alphaPart 147 41 = 5821702704786274395914467 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_42 : alphaPart 147 42 = 5101491951745826963353166 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_43 : alphaPart 147 43 = 3817331616408990718690203 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_44 : alphaPart 147 44 = 5564302687754871970318861 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_45 : alphaPart 147 45 = 5268217551958908879168698 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_46 : alphaPart 147 46 = 4344541494820671838734264 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_47 : alphaPart 147 47 = 4861485807861857032742664 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_48 : alphaPart 147 48 = 6019280744205319132328760 := by
  rw [alpha_special_eq_147]
  decide +kernel
theorem alpha_part_147_49 : alphaPart 147 49 = 4450500417317002741197939 := by
  rw [alpha_special_eq_147]
  decide +kernel

def alphaValues147 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5144492035895103422454585 else (if b < 2 then 2821129096543491575499900 else 5326448787241711073847277)) else (if b < 4 then 4146758472688894053183995 else (if b < 5 then 6290473866840557348395079 else 5986719176425700507733953))) else (if b < 9 then (if b < 7 then 5860688888572471086197430 else (if b < 8 then 4879314479156391799593233 else 4727881401846809467872769)) else (if b < 10 then 4810229386092236242541743 else (if b < 11 then 5134523910849235140930111 else 4822167180827605416147395)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5081238361179305255472457 else (if b < 14 then 5526049342669826421876281 else 6637160062434425879311900)) else (if b < 16 then 4357726769064691741246007 else (if b < 17 then 4732083881716924250960764 else 6054697470184630867034491))) else (if b < 21 then (if b < 19 then 5263159424274230353730363 else (if b < 20 then 6106511117278788962882325 else 5481630663202003942599895)) else (if b < 23 then (if b < 22 then 7576303236316727144555415 else 6186575928427131178288667) else (if b < 24 then 3854198218270606871876792 else 4046615186464010404445020))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4286160740821290095350848 else (if b < 27 then 4894488318881450332340767 else 4118100889312445610302536)) else (if b < 29 then 6706544917605206361505322 else (if b < 30 then 4339453436065482743813583 else 5949992592266659931715010))) else (if b < 34 then (if b < 32 then 5476583942616949768742010 else (if b < 33 then 4681292170808398086905343 else 4907505058308825880194275)) else (if b < 35 then 4945881956128094922070225 else (if b < 36 then 4830287741991623339442897 else 5537306301033721592978915)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5924412905021121936975710 else (if b < 39 then 4611714545998348499416523 else 5068837909789327572497883)) else (if b < 41 then 4628674267876043639714680 else (if b < 42 then 5821702704786274395914467 else 5101491951745826963353166))) else (if b < 46 then (if b < 44 then 3817331616408990718690203 else (if b < 45 then 5564302687754871970318861 else 5268217551958908879168698)) else (if b < 48 then (if b < 47 then 4344541494820671838734264 else 4861485807861857032742664) else (if b < 49 then 6019280744205319132328760 else 4450500417317002741197939))))))

theorem alpha_row_147 : alphaRow 147 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 147 380000000000000000000000000 alphaValues147
  · intro b
    fin_cases b
    · exact alpha_part_147_0
    · exact alpha_part_147_1
    · exact alpha_part_147_2
    · exact alpha_part_147_3
    · exact alpha_part_147_4
    · exact alpha_part_147_5
    · exact alpha_part_147_6
    · exact alpha_part_147_7
    · exact alpha_part_147_8
    · exact alpha_part_147_9
    · exact alpha_part_147_10
    · exact alpha_part_147_11
    · exact alpha_part_147_12
    · exact alpha_part_147_13
    · exact alpha_part_147_14
    · exact alpha_part_147_15
    · exact alpha_part_147_16
    · exact alpha_part_147_17
    · exact alpha_part_147_18
    · exact alpha_part_147_19
    · exact alpha_part_147_20
    · exact alpha_part_147_21
    · exact alpha_part_147_22
    · exact alpha_part_147_23
    · exact alpha_part_147_24
    · exact alpha_part_147_25
    · exact alpha_part_147_26
    · exact alpha_part_147_27
    · exact alpha_part_147_28
    · exact alpha_part_147_29
    · exact alpha_part_147_30
    · exact alpha_part_147_31
    · exact alpha_part_147_32
    · exact alpha_part_147_33
    · exact alpha_part_147_34
    · exact alpha_part_147_35
    · exact alpha_part_147_36
    · exact alpha_part_147_37
    · exact alpha_part_147_38
    · exact alpha_part_147_39
    · exact alpha_part_147_40
    · exact alpha_part_147_41
    · exact alpha_part_147_42
    · exact alpha_part_147_43
    · exact alpha_part_147_44
    · exact alpha_part_147_45
    · exact alpha_part_147_46
    · exact alpha_part_147_47
    · exact alpha_part_147_48
    · exact alpha_part_147_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
