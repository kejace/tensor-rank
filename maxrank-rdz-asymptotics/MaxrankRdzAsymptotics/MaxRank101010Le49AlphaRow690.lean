module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized690 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r499 col / rDen col % 65536) + 1481513395679091381631714 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r509 col / rDen col % 65536) + 1109198275934841049860320 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r519 col / rDen col % 65536) + 1183113926158540764589114 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r529 col / rDen col % 65536) + 1123031300199152638136224 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r539 col / rDen col % 65536) + 1143656203954285636815436 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r549 col / rDen col % 65536) + 1231788660034926653590598 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r559 col / rDen col % 65536) + 1120142359558872127142999 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r569 col / rDen col % 65536) + 1188405104812911460203010 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r579 col / rDen col % 65536) + 1022857654018769056901986 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r589 col / rDen col % 65536) + 1236687140124362829902299 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r599 col / rDen col % 65536) + 1259322266074163846155976 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r609 col / rDen col % 65536) + 1237853926875454596940124 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r619 col / rDen col % 65536) + 1164386199159206642491646 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r629 col / rDen col % 65536) + 1491921837522808293899748 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r639 col / rDen col % 65536) + 1155492885519971267448365 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r649 col / rDen col % 65536) + 1167887301184844267600631 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r659 col / rDen col % 65536) + 1203283640765054370680752 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r669 col / rDen col % 65536) + 1247377747742457172122920 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r679 col / rDen col % 65536) + 1204166359793364735820276 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r689 col / rDen col % 65536) + 1192401716202375356856256 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r699 col / rDen col % 65536) + 1162564037028713472340639 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r709 col / rDen col % 65536) + 1211473604794206200787900 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r719 col / rDen col % 65536) + 1207808980761214299191952 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r729 col / rDen col % 65536) + 1255228075603353850935145 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r739 col / rDen col % 65536) + 1211366304938641374405628 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r749 col / rDen col % 65536) + 1396163840301560651932726 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r759 col / rDen col % 65536) + 1202227744650362405029369 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r769 col / rDen col % 65536) + 1216261418094788545449076 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r779 col / rDen col % 65536) + 1238061949720118504948839 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r789 col / rDen col % 65536) + 1232593692012953576355117 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r799 col / rDen col % 65536) + 1191140504691149324246436 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r809 col / rDen col % 65536) + 1239373750811407203614917 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r819 col / rDen col % 65536) + 1216303920551274677765680 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r829 col / rDen col % 65536) + 1097418398821207829348126 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r839 col / rDen col % 65536) + 1168365945344404137556081 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r849 col / rDen col % 65536) + 1256690446413658527299776 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r859 col / rDen col % 65536) + 1353727725269172715253728 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r869 col / rDen col % 65536) + 1183087734820766632973956 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r879 col / rDen col % 65536) + 1195059664283629870606864 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r889 col / rDen col % 65536) + 1185080424728607987016162 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r899 col / rDen col % 65536) + 1231339580756754801396628 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r909 col / rDen col % 65536) + 1206854773702686831370585 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r919 col / rDen col % 65536) + 1211104747100319402752788 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r929 col / rDen col % 65536) + 1256211732007788859922056 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r939 col / rDen col % 65536) + 1314502701054513475554612 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r949 col / rDen col % 65536) + 1230304492664836481762321 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r959 col / rDen col % 65536) + 1215753903998270832467736 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r969 col / rDen col % 65536) + 894395143021049752742847 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r979 col / rDen col % 65536) + 1224215075387684666168672 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178073289869051650386697995 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_690 (col : Nat) : specialized690 col = jrNat 690 col := by
  rfl

def alphaSpecial690 (b : Nat) : Nat :=
  sumNat (fun j => (specialized690 (20*b+j) - if 690 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_690 (b : Nat) : alphaPart 690 b = alphaSpecial690 b := by
  unfold alphaPart alphaSpecial690
  simp only [specialized_correct_690]

theorem alpha_part_690_0 : alphaPart 690 0 = 3532808442329032071975585 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_1 : alphaPart 690 1 = 3871747768164722078531037 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_2 : alphaPart 690 2 = 4657018578763311137886939 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_3 : alphaPart 690 3 = 6019923557671938770794120 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_4 : alphaPart 690 4 = 5954139916382535314292761 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_5 : alphaPart 690 5 = 4610740029780994696671034 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_6 : alphaPart 690 6 = 4532859415617588930693169 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_7 : alphaPart 690 7 = 3860247218775260958153670 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_8 : alphaPart 690 8 = 6386786645253195014717305 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_9 : alphaPart 690 9 = 4826526468495144206785003 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_10 : alphaPart 690 10 = 4619548491118797927560074 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_11 : alphaPart 690 11 = 4092096378266940674660129 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_12 : alphaPart 690 12 = 4550205937253164002837386 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_13 : alphaPart 690 13 = 4416245109361064054520324 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_14 : alphaPart 690 14 = 4867370183578017511069702 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_15 : alphaPart 690 15 = 5031488101950279534813377 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_16 : alphaPart 690 16 = 4739971537746876955081812 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_17 : alphaPart 690 17 = 5126729479495908585214692 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_18 : alphaPart 690 18 = 5924763998117454251280779 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_19 : alphaPart 690 19 = 4988340520348771643855359 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_20 : alphaPart 690 20 = 4919550486386707998097836 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_21 : alphaPart 690 21 = 5798592538129905979538937 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_22 : alphaPart 690 22 = 4496172383254894538300814 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_23 : alphaPart 690 23 = 4773297781628046738245409 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_24 : alphaPart 690 24 = 4010581640819452620247312 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_25 : alphaPart 690 25 = 4714215464760631264589219 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_26 : alphaPart 690 26 = 5337723949092088187813488 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_27 : alphaPart 690 27 = 3539360632963154092879999 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_28 : alphaPart 690 28 = 4762582498157651430250996 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_29 : alphaPart 690 29 = 3716448299147412880865692 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_30 : alphaPart 690 30 = 4702553547714174724626510 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_31 : alphaPart 690 31 = 5296992397791010701238493 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_32 : alphaPart 690 32 = 4878092152998509693723697 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_33 : alphaPart 690 33 = 4419725123148638335569382 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_34 : alphaPart 690 34 = 4616863225897015367628023 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_35 : alphaPart 690 35 = 5004278045759849807101641 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_36 : alphaPart 690 36 = 3514586873259284724473016 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_37 : alphaPart 690 37 = 4227295356516034839974894 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_38 : alphaPart 690 38 = 5638783722000959826179225 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_39 : alphaPart 690 39 = 4380573201065155675487245 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_40 : alphaPart 690 40 = 4475359735422240685692430 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_41 : alphaPart 690 41 = 4800218196149224820391831 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_42 : alphaPart 690 42 = 4567899636834049292988989 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_43 : alphaPart 690 43 = 4977695442672023502586924 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_44 : alphaPart 690 44 = 4649451942755590143576353 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_45 : alphaPart 690 45 = 5927747823372898692594420 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_46 : alphaPart 690 46 = 5138791290578997062707815 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_47 : alphaPart 690 47 = 5423297997054927767762118 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_48 : alphaPart 690 48 = 3805347543417215985993638 := by
  rw [alpha_special_eq_690]
  decide +kernel
theorem alpha_part_690_49 : alphaPart 690 49 = 5478162629008907469089881 := by
  rw [alpha_special_eq_690]
  decide +kernel

def alphaValues690 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3532808442329032071975585 else (if b < 2 then 3871747768164722078531037 else 4657018578763311137886939)) else (if b < 4 then 6019923557671938770794120 else (if b < 5 then 5954139916382535314292761 else 4610740029780994696671034))) else (if b < 9 then (if b < 7 then 4532859415617588930693169 else (if b < 8 then 3860247218775260958153670 else 6386786645253195014717305)) else (if b < 10 then 4826526468495144206785003 else (if b < 11 then 4619548491118797927560074 else 4092096378266940674660129)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4550205937253164002837386 else (if b < 14 then 4416245109361064054520324 else 4867370183578017511069702)) else (if b < 16 then 5031488101950279534813377 else (if b < 17 then 4739971537746876955081812 else 5126729479495908585214692))) else (if b < 21 then (if b < 19 then 5924763998117454251280779 else (if b < 20 then 4988340520348771643855359 else 4919550486386707998097836)) else (if b < 23 then (if b < 22 then 5798592538129905979538937 else 4496172383254894538300814) else (if b < 24 then 4773297781628046738245409 else 4010581640819452620247312))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4714215464760631264589219 else (if b < 27 then 5337723949092088187813488 else 3539360632963154092879999)) else (if b < 29 then 4762582498157651430250996 else (if b < 30 then 3716448299147412880865692 else 4702553547714174724626510))) else (if b < 34 then (if b < 32 then 5296992397791010701238493 else (if b < 33 then 4878092152998509693723697 else 4419725123148638335569382)) else (if b < 35 then 4616863225897015367628023 else (if b < 36 then 5004278045759849807101641 else 3514586873259284724473016)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4227295356516034839974894 else (if b < 39 then 5638783722000959826179225 else 4380573201065155675487245)) else (if b < 41 then 4475359735422240685692430 else (if b < 42 then 4800218196149224820391831 else 4567899636834049292988989))) else (if b < 46 then (if b < 44 then 4977695442672023502586924 else (if b < 45 then 4649451942755590143576353 else 5927747823372898692594420)) else (if b < 48 then (if b < 47 then 5138791290578997062707815 else 5423297997054927767762118) else (if b < 49 then 3805347543417215985993638 else 5478162629008907469089881))))))

theorem alpha_row_690 : alphaRow 690 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 690 380000000000000000000000000 alphaValues690
  · intro b
    fin_cases b
    · exact alpha_part_690_0
    · exact alpha_part_690_1
    · exact alpha_part_690_2
    · exact alpha_part_690_3
    · exact alpha_part_690_4
    · exact alpha_part_690_5
    · exact alpha_part_690_6
    · exact alpha_part_690_7
    · exact alpha_part_690_8
    · exact alpha_part_690_9
    · exact alpha_part_690_10
    · exact alpha_part_690_11
    · exact alpha_part_690_12
    · exact alpha_part_690_13
    · exact alpha_part_690_14
    · exact alpha_part_690_15
    · exact alpha_part_690_16
    · exact alpha_part_690_17
    · exact alpha_part_690_18
    · exact alpha_part_690_19
    · exact alpha_part_690_20
    · exact alpha_part_690_21
    · exact alpha_part_690_22
    · exact alpha_part_690_23
    · exact alpha_part_690_24
    · exact alpha_part_690_25
    · exact alpha_part_690_26
    · exact alpha_part_690_27
    · exact alpha_part_690_28
    · exact alpha_part_690_29
    · exact alpha_part_690_30
    · exact alpha_part_690_31
    · exact alpha_part_690_32
    · exact alpha_part_690_33
    · exact alpha_part_690_34
    · exact alpha_part_690_35
    · exact alpha_part_690_36
    · exact alpha_part_690_37
    · exact alpha_part_690_38
    · exact alpha_part_690_39
    · exact alpha_part_690_40
    · exact alpha_part_690_41
    · exact alpha_part_690_42
    · exact alpha_part_690_43
    · exact alpha_part_690_44
    · exact alpha_part_690_45
    · exact alpha_part_690_46
    · exact alpha_part_690_47
    · exact alpha_part_690_48
    · exact alpha_part_690_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
