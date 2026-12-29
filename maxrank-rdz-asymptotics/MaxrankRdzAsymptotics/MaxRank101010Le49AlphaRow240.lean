module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized240 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 180054973256541946464930947 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_240 (col : Nat) : specialized240 col = jrNat 240 col := by
  rfl

def alphaSpecial240 (b : Nat) : Nat :=
  sumNat (fun j => (specialized240 (20*b+j) - if 240 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_240 (b : Nat) : alphaPart 240 b = alphaSpecial240 b := by
  unfold alphaPart alphaSpecial240
  simp only [specialized_correct_240]

theorem alpha_part_240_0 : alphaPart 240 0 = 6202965914171061580303289 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_1 : alphaPart 240 1 = 5470060808497714229753771 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_2 : alphaPart 240 2 = 3493307026199083333018635 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_3 : alphaPart 240 3 = 5766105372316620635404290 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_4 : alphaPart 240 4 = 7717392542266227874203750 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_5 : alphaPart 240 5 = 5830235351202203547820484 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_6 : alphaPart 240 6 = 6529608538824635401732509 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_7 : alphaPart 240 7 = 5405442207049024729976559 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_8 : alphaPart 240 8 = 7396078975824508543406778 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_9 : alphaPart 240 9 = 7307946758353483032990406 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_10 : alphaPart 240 10 = 6097154412210323834860121 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_11 : alphaPart 240 11 = 7047518090057988218386810 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_12 : alphaPart 240 12 = 6574996452182189654830023 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_13 : alphaPart 240 13 = 5881829422186822720627535 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_14 : alphaPart 240 14 = 5486857990373312687386052 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_15 : alphaPart 240 15 = 5290946296826209014446950 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_16 : alphaPart 240 16 = 5677699526559386219249509 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_17 : alphaPart 240 17 = 6641359690427442389089411 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_18 : alphaPart 240 18 = 6335866257413149409389913 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_19 : alphaPart 240 19 = 6658277662105145615725832 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_20 : alphaPart 240 20 = 5292674464976369084383659 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_21 : alphaPart 240 21 = 5212139421769885870820718 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_22 : alphaPart 240 22 = 5403003669539858146013401 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_23 : alphaPart 240 23 = 5260921466517715330484869 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_24 : alphaPart 240 24 = 4901335332358532473056191 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_25 : alphaPart 240 25 = 5556194709466585644883467 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_26 : alphaPart 240 26 = 5332821540376633363224379 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_27 : alphaPart 240 27 = 6538877040224095136650911 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_28 : alphaPart 240 28 = 6171166191379578118023239 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_29 : alphaPart 240 29 = 3196132265232639651877188 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_30 : alphaPart 240 30 = 4223316075388579250236471 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_31 : alphaPart 240 31 = 5438022779240388219336841 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_32 : alphaPart 240 32 = 5078841920940819989973330 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_33 : alphaPart 240 33 = 5942092691499554940522779 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_34 : alphaPart 240 34 = 4779312404143278928286627 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_35 : alphaPart 240 35 = 6533996603647324523209771 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_36 : alphaPart 240 36 = 6091045255191217763362487 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_37 : alphaPart 240 37 = 5537722817976617522101009 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_38 : alphaPart 240 38 = 6874712765079773611641273 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_39 : alphaPart 240 39 = 5166102748358194372819647 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_40 : alphaPart 240 40 = 6346860884335895730172198 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_41 : alphaPart 240 41 = 7035730217850664713687739 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_42 : alphaPart 240 42 = 5894063801473674160921083 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_43 : alphaPart 240 43 = 6428654056586801984899837 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_44 : alphaPart 240 44 = 8039397987635095095883042 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_45 : alphaPart 240 45 = 5325654867815057517187061 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_46 : alphaPart 240 46 = 5370651153893518788655540 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_47 : alphaPart 240 47 = 5417255281046425764602250 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_48 : alphaPart 240 48 = 6169004219690113281947608 := by
  rw [alpha_special_eq_240]
  decide +kernel
theorem alpha_part_240_49 : alphaPart 240 49 = 5344739760058096219700139 := by
  rw [alpha_special_eq_240]
  decide +kernel

def alphaValues240 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6202965914171061580303289 else (if b < 2 then 5470060808497714229753771 else 3493307026199083333018635)) else (if b < 4 then 5766105372316620635404290 else (if b < 5 then 7717392542266227874203750 else 5830235351202203547820484))) else (if b < 9 then (if b < 7 then 6529608538824635401732509 else (if b < 8 then 5405442207049024729976559 else 7396078975824508543406778)) else (if b < 10 then 7307946758353483032990406 else (if b < 11 then 6097154412210323834860121 else 7047518090057988218386810)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6574996452182189654830023 else (if b < 14 then 5881829422186822720627535 else 5486857990373312687386052)) else (if b < 16 then 5290946296826209014446950 else (if b < 17 then 5677699526559386219249509 else 6641359690427442389089411))) else (if b < 21 then (if b < 19 then 6335866257413149409389913 else (if b < 20 then 6658277662105145615725832 else 5292674464976369084383659)) else (if b < 23 then (if b < 22 then 5212139421769885870820718 else 5403003669539858146013401) else (if b < 24 then 5260921466517715330484869 else 4901335332358532473056191))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5556194709466585644883467 else (if b < 27 then 5332821540376633363224379 else 6538877040224095136650911)) else (if b < 29 then 6171166191379578118023239 else (if b < 30 then 3196132265232639651877188 else 4223316075388579250236471))) else (if b < 34 then (if b < 32 then 5438022779240388219336841 else (if b < 33 then 5078841920940819989973330 else 5942092691499554940522779)) else (if b < 35 then 4779312404143278928286627 else (if b < 36 then 6533996603647324523209771 else 6091045255191217763362487)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5537722817976617522101009 else (if b < 39 then 6874712765079773611641273 else 5166102748358194372819647)) else (if b < 41 then 6346860884335895730172198 else (if b < 42 then 7035730217850664713687739 else 5894063801473674160921083))) else (if b < 46 then (if b < 44 then 6428654056586801984899837 else (if b < 45 then 8039397987635095095883042 else 5325654867815057517187061)) else (if b < 48 then (if b < 47 then 5370651153893518788655540 else 5417255281046425764602250) else (if b < 49 then 6169004219690113281947608 else 5344739760058096219700139))))))

theorem alpha_row_240 : alphaRow 240 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 240 380000000000000000000000000 alphaValues240
  · intro b
    fin_cases b
    · exact alpha_part_240_0
    · exact alpha_part_240_1
    · exact alpha_part_240_2
    · exact alpha_part_240_3
    · exact alpha_part_240_4
    · exact alpha_part_240_5
    · exact alpha_part_240_6
    · exact alpha_part_240_7
    · exact alpha_part_240_8
    · exact alpha_part_240_9
    · exact alpha_part_240_10
    · exact alpha_part_240_11
    · exact alpha_part_240_12
    · exact alpha_part_240_13
    · exact alpha_part_240_14
    · exact alpha_part_240_15
    · exact alpha_part_240_16
    · exact alpha_part_240_17
    · exact alpha_part_240_18
    · exact alpha_part_240_19
    · exact alpha_part_240_20
    · exact alpha_part_240_21
    · exact alpha_part_240_22
    · exact alpha_part_240_23
    · exact alpha_part_240_24
    · exact alpha_part_240_25
    · exact alpha_part_240_26
    · exact alpha_part_240_27
    · exact alpha_part_240_28
    · exact alpha_part_240_29
    · exact alpha_part_240_30
    · exact alpha_part_240_31
    · exact alpha_part_240_32
    · exact alpha_part_240_33
    · exact alpha_part_240_34
    · exact alpha_part_240_35
    · exact alpha_part_240_36
    · exact alpha_part_240_37
    · exact alpha_part_240_38
    · exact alpha_part_240_39
    · exact alpha_part_240_40
    · exact alpha_part_240_41
    · exact alpha_part_240_42
    · exact alpha_part_240_43
    · exact alpha_part_240_44
    · exact alpha_part_240_45
    · exact alpha_part_240_46
    · exact alpha_part_240_47
    · exact alpha_part_240_48
    · exact alpha_part_240_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
