module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized740 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r494 col / rDen col % 65536) + 1139340393488628716377294 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r504 col / rDen col % 65536) + 1182849980422558139718066 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r514 col / rDen col % 65536) + 1030621049726675445309084 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r524 col / rDen col % 65536) + 1153338618207198712875464 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r534 col / rDen col % 65536) + 1128025525313557119786307 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r544 col / rDen col % 65536) + 1395463118492144041750521 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r554 col / rDen col % 65536) + 1302212609519599727567170 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r564 col / rDen col % 65536) + 1174151085193801737749528 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r574 col / rDen col % 65536) + 1311898816090640124543616 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r584 col / rDen col % 65536) + 1210148053984956662044528 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r594 col / rDen col % 65536) + 1204057103120240643452947 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r604 col / rDen col % 65536) + 1175811122589023056832524 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r614 col / rDen col % 65536) + 1210289850486073122990642 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r624 col / rDen col % 65536) + 1165082584810775309648302 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r634 col / rDen col % 65536) + 1049823634312250138957551 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r644 col / rDen col % 65536) + 1206631386663559359593086 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r654 col / rDen col % 65536) + 1236955635216915830200964 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r664 col / rDen col % 65536) + 1193792005388221988326884 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r674 col / rDen col % 65536) + 1312301777085734821978954 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r684 col / rDen col % 65536) + 1044487138961026523564176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r694 col / rDen col % 65536) + 1183644829126188008474086 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r704 col / rDen col % 65536) + 1255319231180516460806068 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r714 col / rDen col % 65536) + 1143436521278786791080696 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r724 col / rDen col % 65536) + 1230406194966484609705139 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r734 col / rDen col % 65536) + 1156495602146694312518768 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r744 col / rDen col % 65536) + 1243734432402062421747088 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r754 col / rDen col % 65536) + 1206335984015166771995974 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r764 col / rDen col % 65536) + 1190616807192663310440885 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r774 col / rDen col % 65536) + 1212936539417675501263129 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r784 col / rDen col % 65536) + 1336667754899395183396864 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r794 col / rDen col % 65536) + 1050936896715746164634016 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r804 col / rDen col % 65536) + 1417649889076137876853222 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r814 col / rDen col % 65536) + 1076465163284253188649732 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r824 col / rDen col % 65536) + 1159212195595220488637062 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r834 col / rDen col % 65536) + 1222650529170808677762128 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r844 col / rDen col % 65536) + 1227091785092031104739432 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r854 col / rDen col % 65536) + 1237549244804006489684786 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r864 col / rDen col % 65536) + 1099876385882690620821904 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r874 col / rDen col % 65536) + 1229429591090006293791904 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r884 col / rDen col % 65536) + 1211106346801275955500474 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r894 col / rDen col % 65536) + 1168349469430156737861856 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r904 col / rDen col % 65536) + 1077749420301135274150103 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r914 col / rDen col % 65536) + 1176879112262639333585014 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r924 col / rDen col % 65536) + 1114195397120670827049229 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r934 col / rDen col % 65536) + 1078202283457479387367780 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r944 col / rDen col % 65536) + 1209004251411055109421120 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r954 col / rDen col % 65536) + 1241730812919280309736148 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r964 col / rDen col % 65536) + 1231972696557765485775793 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r974 col / rDen col % 65536) + 1206904462804489488366100 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177463181751808644261341101 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_740 (col : Nat) : specialized740 col = jrNat 740 col := by
  rfl

def alphaSpecial740 (b : Nat) : Nat :=
  sumNat (fun j => (specialized740 (20*b+j) - if 740 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_740 (b : Nat) : alphaPart 740 b = alphaSpecial740 b := by
  unfold alphaPart alphaSpecial740
  simp only [specialized_correct_740]

theorem alpha_part_740_0 : alphaPart 740 0 = 6182670146100818679653132 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_1 : alphaPart 740 1 = 5414242405532880637664814 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_2 : alphaPart 740 2 = 5452815460559969413007079 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_3 : alphaPart 740 3 = 4958157140911235971189003 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_4 : alphaPart 740 4 = 3859855271518153482494289 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_5 : alphaPart 740 5 = 6481663713284632442086244 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_6 : alphaPart 740 6 = 5061579351246083227498133 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_7 : alphaPart 740 7 = 5535672488041613932539913 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_8 : alphaPart 740 8 = 4737911875184872059962652 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_9 : alphaPart 740 9 = 5013681801621074500248428 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_10 : alphaPart 740 10 = 4923040357078966156656540 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_11 : alphaPart 740 11 = 5743173610622653851144562 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_12 : alphaPart 740 12 = 4728252208665429989600819 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_13 : alphaPart 740 13 = 5453513721712513453528746 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_14 : alphaPart 740 14 = 4938427280012863716956471 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_15 : alphaPart 740 15 = 3684433747132930974713609 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_16 : alphaPart 740 16 = 4846386808204491424282809 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_17 : alphaPart 740 17 = 5307005454656841806959556 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_18 : alphaPart 740 18 = 3301283208849263636895480 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_19 : alphaPart 740 19 = 5005753551676324179215431 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_20 : alphaPart 740 20 = 5376007932671604715489511 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_21 : alphaPart 740 21 = 5133072839051635469980731 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_22 : alphaPart 740 22 = 5093384399110750077079497 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_23 : alphaPart 740 23 = 5244634202355631357056403 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_24 : alphaPart 740 24 = 5923912200620182305033018 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_25 : alphaPart 740 25 = 6234878574716718639380784 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_26 : alphaPart 740 26 = 6138827110617848798360949 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_27 : alphaPart 740 27 = 5278829646923061415510826 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_28 : alphaPart 740 28 = 4954257298457065364526404 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_29 : alphaPart 740 29 = 4948598020783799838399281 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_30 : alphaPart 740 30 = 6642747653360701142930086 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_31 : alphaPart 740 31 = 5260062992659916121573579 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_32 : alphaPart 740 32 = 6273710685859635445468219 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_33 : alphaPart 740 33 = 4134534210520676884884468 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_34 : alphaPart 740 34 = 5294239467154165948191248 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_35 : alphaPart 740 35 = 4682848143592859254011580 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_36 : alphaPart 740 36 = 5422640124033499886518292 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_37 : alphaPart 740 37 = 4096967300370593694397318 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_38 : alphaPart 740 38 = 4572740767813796679333609 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_39 : alphaPart 740 39 = 4743227606536449089286489 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_40 : alphaPart 740 40 = 5447288103816717623549396 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_41 : alphaPart 740 41 = 4617270838821522044672642 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_42 : alphaPart 740 42 = 3977187848937314622622714 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_43 : alphaPart 740 43 = 5499440558139044770204007 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_44 : alphaPart 740 44 = 5367506066632090355153005 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_45 : alphaPart 740 45 = 5274318740394750524497556 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_46 : alphaPart 740 46 = 4458509475874849809470385 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_47 : alphaPart 740 47 = 4460297963361665752224048 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_48 : alphaPart 740 48 = 4549184243993574978707970 := by
  rw [alpha_special_eq_740]
  decide +kernel
theorem alpha_part_740_49 : alphaPart 740 49 = 4189465031306390844658322 := by
  rw [alpha_special_eq_740]
  decide +kernel

def alphaValues740 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6182670146100818679653132 else (if b < 2 then 5414242405532880637664814 else 5452815460559969413007079)) else (if b < 4 then 4958157140911235971189003 else (if b < 5 then 3859855271518153482494289 else 6481663713284632442086244))) else (if b < 9 then (if b < 7 then 5061579351246083227498133 else (if b < 8 then 5535672488041613932539913 else 4737911875184872059962652)) else (if b < 10 then 5013681801621074500248428 else (if b < 11 then 4923040357078966156656540 else 5743173610622653851144562)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4728252208665429989600819 else (if b < 14 then 5453513721712513453528746 else 4938427280012863716956471)) else (if b < 16 then 3684433747132930974713609 else (if b < 17 then 4846386808204491424282809 else 5307005454656841806959556))) else (if b < 21 then (if b < 19 then 3301283208849263636895480 else (if b < 20 then 5005753551676324179215431 else 5376007932671604715489511)) else (if b < 23 then (if b < 22 then 5133072839051635469980731 else 5093384399110750077079497) else (if b < 24 then 5244634202355631357056403 else 5923912200620182305033018))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6234878574716718639380784 else (if b < 27 then 6138827110617848798360949 else 5278829646923061415510826)) else (if b < 29 then 4954257298457065364526404 else (if b < 30 then 4948598020783799838399281 else 6642747653360701142930086))) else (if b < 34 then (if b < 32 then 5260062992659916121573579 else (if b < 33 then 6273710685859635445468219 else 4134534210520676884884468)) else (if b < 35 then 5294239467154165948191248 else (if b < 36 then 4682848143592859254011580 else 5422640124033499886518292)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4096967300370593694397318 else (if b < 39 then 4572740767813796679333609 else 4743227606536449089286489)) else (if b < 41 then 5447288103816717623549396 else (if b < 42 then 4617270838821522044672642 else 3977187848937314622622714))) else (if b < 46 then (if b < 44 then 5499440558139044770204007 else (if b < 45 then 5367506066632090355153005 else 5274318740394750524497556)) else (if b < 48 then (if b < 47 then 4458509475874849809470385 else 4460297963361665752224048) else (if b < 49 then 4549184243993574978707970 else 4189465031306390844658322))))))

theorem alpha_row_740 : alphaRow 740 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 740 380000000000000000000000000 alphaValues740
  · intro b
    fin_cases b
    · exact alpha_part_740_0
    · exact alpha_part_740_1
    · exact alpha_part_740_2
    · exact alpha_part_740_3
    · exact alpha_part_740_4
    · exact alpha_part_740_5
    · exact alpha_part_740_6
    · exact alpha_part_740_7
    · exact alpha_part_740_8
    · exact alpha_part_740_9
    · exact alpha_part_740_10
    · exact alpha_part_740_11
    · exact alpha_part_740_12
    · exact alpha_part_740_13
    · exact alpha_part_740_14
    · exact alpha_part_740_15
    · exact alpha_part_740_16
    · exact alpha_part_740_17
    · exact alpha_part_740_18
    · exact alpha_part_740_19
    · exact alpha_part_740_20
    · exact alpha_part_740_21
    · exact alpha_part_740_22
    · exact alpha_part_740_23
    · exact alpha_part_740_24
    · exact alpha_part_740_25
    · exact alpha_part_740_26
    · exact alpha_part_740_27
    · exact alpha_part_740_28
    · exact alpha_part_740_29
    · exact alpha_part_740_30
    · exact alpha_part_740_31
    · exact alpha_part_740_32
    · exact alpha_part_740_33
    · exact alpha_part_740_34
    · exact alpha_part_740_35
    · exact alpha_part_740_36
    · exact alpha_part_740_37
    · exact alpha_part_740_38
    · exact alpha_part_740_39
    · exact alpha_part_740_40
    · exact alpha_part_740_41
    · exact alpha_part_740_42
    · exact alpha_part_740_43
    · exact alpha_part_740_44
    · exact alpha_part_740_45
    · exact alpha_part_740_46
    · exact alpha_part_740_47
    · exact alpha_part_740_48
    · exact alpha_part_740_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
