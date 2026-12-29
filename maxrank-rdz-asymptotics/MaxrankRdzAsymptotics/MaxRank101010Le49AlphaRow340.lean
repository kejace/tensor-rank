module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized340 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r494 col / rDen col % 65536) + 1255194742930247604383880 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r504 col / rDen col % 65536) + 1227156839469556065525746 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r514 col / rDen col % 65536) + 1294946170906719861392674 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r524 col / rDen col % 65536) + 1248172814723527521136690 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r534 col / rDen col % 65536) + 1218371908984807276623715 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r544 col / rDen col % 65536) + 1425640516390062391125351 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r554 col / rDen col % 65536) + 1291440431201404568875264 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r564 col / rDen col % 65536) + 1070206262323242511966748 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r574 col / rDen col % 65536) + 1130697308582933422443976 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r584 col / rDen col % 65536) + 1145716280307229214596432 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r594 col / rDen col % 65536) + 1267088350253398112396812 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r604 col / rDen col % 65536) + 1627628752658099773925314 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r614 col / rDen col % 65536) + 1177975287753796582384641 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r624 col / rDen col % 65536) + 1165857047835201818233078 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r634 col / rDen col % 65536) + 1236670557582155652838651 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r644 col / rDen col % 65536) + 1195129378725185663942791 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r654 col / rDen col % 65536) + 1164258426566785349316496 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r664 col / rDen col % 65536) + 1261564480930528210111091 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r674 col / rDen col % 65536) + 1167151165153194112016718 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r684 col / rDen col % 65536) + 1204830891280858486919176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r694 col / rDen col % 65536) + 1761251964063468529096786 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r704 col / rDen col % 65536) + 1157966512392538988662135 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r714 col / rDen col % 65536) + 1211647818155199941064770 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r724 col / rDen col % 65536) + 1208205697167736505524025 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r734 col / rDen col % 65536) + 1235719072762110614413744 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r744 col / rDen col % 65536) + 1287321785436228936402352 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r754 col / rDen col % 65536) + 1191806835490956595008298 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r764 col / rDen col % 65536) + 1225083674923981899392555 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r774 col / rDen col % 65536) + 1238673247097851665734383 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r784 col / rDen col % 65536) + 575695561345271569260072 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r794 col / rDen col % 65536) + 1186979787336271144182412 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r804 col / rDen col % 65536) + 1352238624496485650997224 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r814 col / rDen col % 65536) + 1197029961618973246292056 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r824 col / rDen col % 65536) + 1239922129696042028370470 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r834 col / rDen col % 65536) + 1235513695569597852800783 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r844 col / rDen col % 65536) + 1193778432703495301375175 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r854 col / rDen col % 65536) + 1182492876480109609434260 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r864 col / rDen col % 65536) + 1273590396931856222903036 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r874 col / rDen col % 65536) + 1184315318323626524873548 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r884 col / rDen col % 65536) + 1205023334815336145856570 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r894 col / rDen col % 65536) + 1185646204008309478234051 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r904 col / rDen col % 65536) + 1187788443145774754720549 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r914 col / rDen col % 65536) + 1188124106119013969634086 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r924 col / rDen col % 65536) + 1263757098395142381735844 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r934 col / rDen col % 65536) + 1236488067776066637540628 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r944 col / rDen col % 65536) + 1210081607596910598272608 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r954 col / rDen col % 65536) + 1430078823330426886703010 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r964 col / rDen col % 65536) + 1234578086580989843524984 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r974 col / rDen col % 65536) + 1205570237838487255862894 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179070080793065699470004844 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_340 (col : Nat) : specialized340 col = jrNat 340 col := by
  rfl

def alphaSpecial340 (b : Nat) : Nat :=
  sumNat (fun j => (specialized340 (20*b+j) - if 340 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_340 (b : Nat) : alphaPart 340 b = alphaSpecial340 b := by
  unfold alphaPart alphaSpecial340
  simp only [specialized_correct_340]

theorem alpha_part_340_0 : alphaPart 340 0 = 5366919756575570875013959 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_1 : alphaPart 340 1 = 8466378353486234971759843 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_2 : alphaPart 340 2 = 7009538106873117830122434 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_3 : alphaPart 340 3 = 6461325298801135884079862 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_4 : alphaPart 340 4 = 5345595307997058289105273 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_5 : alphaPart 340 5 = 5461118414920944218472496 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_6 : alphaPart 340 6 = 5738568667717331950679179 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_7 : alphaPart 340 7 = 5362746897078289762411732 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_8 : alphaPart 340 8 = 6336145872804018466884493 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_9 : alphaPart 340 9 = 6316545928394275306961669 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_10 : alphaPart 340 10 = 5238456400607977455854002 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_11 : alphaPart 340 11 = 5863396887899361272260643 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_12 : alphaPart 340 12 = 7745275205981946813161856 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_13 : alphaPart 340 13 = 5633231146928538633010737 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_14 : alphaPart 340 14 = 7226702826409470603698648 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_15 : alphaPart 340 15 = 5134024511721510744775589 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_16 : alphaPart 340 16 = 6926292081013598647792394 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_17 : alphaPart 340 17 = 4893174218354405903344344 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_18 : alphaPart 340 18 = 6602582465815117396010092 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_19 : alphaPart 340 19 = 6043695665308450406720544 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_20 : alphaPart 340 20 = 6633195428898911141355750 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_21 : alphaPart 340 21 = 4180348457324228170165615 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_22 : alphaPart 340 22 = 5688707986797045776186535 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_23 : alphaPart 340 23 = 4066211244233462062306162 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_24 : alphaPart 340 24 = 4174471287347430537479900 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_25 : alphaPart 340 25 = 6620805836795179166246995 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_26 : alphaPart 340 26 = 5167002365381653612703666 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_27 : alphaPart 340 27 = 5968977342107933541473709 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_28 : alphaPart 340 28 = 4472279768414725464212946 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_29 : alphaPart 340 29 = 4779271129196367144070039 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_30 : alphaPart 340 30 = 7016603122075193292638845 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_31 : alphaPart 340 31 = 4142051999805598121188289 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_32 : alphaPart 340 32 = 4479067935466349363802813 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_33 : alphaPart 340 33 = 4463266909830070352980225 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_34 : alphaPart 340 34 = 6393831852881352195241336 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_35 : alphaPart 340 35 = 6501194345609211445942915 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_36 : alphaPart 340 36 = 6050820982993069591001528 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_37 : alphaPart 340 37 = 5007511065943200255807792 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_38 : alphaPart 340 38 = 8235720015774943456144596 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_39 : alphaPart 340 39 = 6140643852605637635693696 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_40 : alphaPart 340 40 = 4634369390003310237324704 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_41 : alphaPart 340 41 = 3736865268062298842119892 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_42 : alphaPart 340 42 = 5221153751404903005770514 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_43 : alphaPart 340 43 = 5978772501942730292542873 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_44 : alphaPart 340 44 = 6063212717492553586174577 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_45 : alphaPart 340 45 = 7323473208381655227416819 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_46 : alphaPart 340 46 = 6076287087343311561318907 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_47 : alphaPart 340 47 = 5782729452401477885115441 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_48 : alphaPart 340 48 = 5415953801776857139604214 := by
  rw [alpha_special_eq_340]
  decide +kernel
theorem alpha_part_340_49 : alphaPart 340 49 = 5847983348970570621986886 := by
  rw [alpha_special_eq_340]
  decide +kernel

def alphaValues340 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5366919756575570875013959 else (if b < 2 then 8466378353486234971759843 else 7009538106873117830122434)) else (if b < 4 then 6461325298801135884079862 else (if b < 5 then 5345595307997058289105273 else 5461118414920944218472496))) else (if b < 9 then (if b < 7 then 5738568667717331950679179 else (if b < 8 then 5362746897078289762411732 else 6336145872804018466884493)) else (if b < 10 then 6316545928394275306961669 else (if b < 11 then 5238456400607977455854002 else 5863396887899361272260643)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7745275205981946813161856 else (if b < 14 then 5633231146928538633010737 else 7226702826409470603698648)) else (if b < 16 then 5134024511721510744775589 else (if b < 17 then 6926292081013598647792394 else 4893174218354405903344344))) else (if b < 21 then (if b < 19 then 6602582465815117396010092 else (if b < 20 then 6043695665308450406720544 else 6633195428898911141355750)) else (if b < 23 then (if b < 22 then 4180348457324228170165615 else 5688707986797045776186535) else (if b < 24 then 4066211244233462062306162 else 4174471287347430537479900))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6620805836795179166246995 else (if b < 27 then 5167002365381653612703666 else 5968977342107933541473709)) else (if b < 29 then 4472279768414725464212946 else (if b < 30 then 4779271129196367144070039 else 7016603122075193292638845))) else (if b < 34 then (if b < 32 then 4142051999805598121188289 else (if b < 33 then 4479067935466349363802813 else 4463266909830070352980225)) else (if b < 35 then 6393831852881352195241336 else (if b < 36 then 6501194345609211445942915 else 6050820982993069591001528)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5007511065943200255807792 else (if b < 39 then 8235720015774943456144596 else 6140643852605637635693696)) else (if b < 41 then 4634369390003310237324704 else (if b < 42 then 3736865268062298842119892 else 5221153751404903005770514))) else (if b < 46 then (if b < 44 then 5978772501942730292542873 else (if b < 45 then 6063212717492553586174577 else 7323473208381655227416819)) else (if b < 48 then (if b < 47 then 6076287087343311561318907 else 5782729452401477885115441) else (if b < 49 then 5415953801776857139604214 else 5847983348970570621986886))))))

theorem alpha_row_340 : alphaRow 340 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 340 380000000000000000000000000 alphaValues340
  · intro b
    fin_cases b
    · exact alpha_part_340_0
    · exact alpha_part_340_1
    · exact alpha_part_340_2
    · exact alpha_part_340_3
    · exact alpha_part_340_4
    · exact alpha_part_340_5
    · exact alpha_part_340_6
    · exact alpha_part_340_7
    · exact alpha_part_340_8
    · exact alpha_part_340_9
    · exact alpha_part_340_10
    · exact alpha_part_340_11
    · exact alpha_part_340_12
    · exact alpha_part_340_13
    · exact alpha_part_340_14
    · exact alpha_part_340_15
    · exact alpha_part_340_16
    · exact alpha_part_340_17
    · exact alpha_part_340_18
    · exact alpha_part_340_19
    · exact alpha_part_340_20
    · exact alpha_part_340_21
    · exact alpha_part_340_22
    · exact alpha_part_340_23
    · exact alpha_part_340_24
    · exact alpha_part_340_25
    · exact alpha_part_340_26
    · exact alpha_part_340_27
    · exact alpha_part_340_28
    · exact alpha_part_340_29
    · exact alpha_part_340_30
    · exact alpha_part_340_31
    · exact alpha_part_340_32
    · exact alpha_part_340_33
    · exact alpha_part_340_34
    · exact alpha_part_340_35
    · exact alpha_part_340_36
    · exact alpha_part_340_37
    · exact alpha_part_340_38
    · exact alpha_part_340_39
    · exact alpha_part_340_40
    · exact alpha_part_340_41
    · exact alpha_part_340_42
    · exact alpha_part_340_43
    · exact alpha_part_340_44
    · exact alpha_part_340_45
    · exact alpha_part_340_46
    · exact alpha_part_340_47
    · exact alpha_part_340_48
    · exact alpha_part_340_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
