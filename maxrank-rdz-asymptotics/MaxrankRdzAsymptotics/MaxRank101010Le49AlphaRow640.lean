module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized640 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177200784741993060587035587 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_640 (col : Nat) : specialized640 col = jrNat 640 col := by
  rfl

def alphaSpecial640 (b : Nat) : Nat :=
  sumNat (fun j => (specialized640 (20*b+j) - if 640 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_640 (b : Nat) : alphaPart 640 b = alphaSpecial640 b := by
  unfold alphaPart alphaSpecial640
  simp only [specialized_correct_640]

theorem alpha_part_640_0 : alphaPart 640 0 = 4793150875483226100522626 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_1 : alphaPart 640 1 = 7122481666947153785915818 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_2 : alphaPart 640 2 = 5785431622660608062804122 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_3 : alphaPart 640 3 = 6943124925842270701083069 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_4 : alphaPart 640 4 = 5693019861636615368812395 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_5 : alphaPart 640 5 = 3608075554813232401455645 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_6 : alphaPart 640 6 = 6398707514492114096628422 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_7 : alphaPart 640 7 = 4239220466049930435360603 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_8 : alphaPart 640 8 = 5751999089557677055580323 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_9 : alphaPart 640 9 = 4309769245518908013208761 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_10 : alphaPart 640 10 = 5205264977485899183377376 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_11 : alphaPart 640 11 = 4047326437487889047105990 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_12 : alphaPart 640 12 = 5264600154542984748668296 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_13 : alphaPart 640 13 = 6114334894878002747324839 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_14 : alphaPart 640 14 = 5492418189836128669936058 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_15 : alphaPart 640 15 = 6266735724952070140597602 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_16 : alphaPart 640 16 = 5807207701220112641304135 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_17 : alphaPart 640 17 = 3980068177584201371237648 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_18 : alphaPart 640 18 = 4963851114616858548709916 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_19 : alphaPart 640 19 = 5661301182056409902511699 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_20 : alphaPart 640 20 = 4166834404023862317495566 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_21 : alphaPart 640 21 = 3513325774879845108171862 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_22 : alphaPart 640 22 = 5231414382317661899182034 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_23 : alphaPart 640 23 = 5433226906175406268791145 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_24 : alphaPart 640 24 = 3426021141553882112580891 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_25 : alphaPart 640 25 = 6241547538703561232748553 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_26 : alphaPart 640 26 = 4597662976052073512625221 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_27 : alphaPart 640 27 = 5438221697323918449459883 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_28 : alphaPart 640 28 = 4977252247934349660241855 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_29 : alphaPart 640 29 = 3885034252824223755886028 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_30 : alphaPart 640 30 = 5895419097966352074326513 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_31 : alphaPart 640 31 = 5276203775676411735588066 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_32 : alphaPart 640 32 = 6232662457767483655825764 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_33 : alphaPart 640 33 = 4007427547932185234147768 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_34 : alphaPart 640 34 = 5654897507261506205576010 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_35 : alphaPart 640 35 = 6145469261685140395720936 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_36 : alphaPart 640 36 = 5574543067690036927620117 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_37 : alphaPart 640 37 = 6254085536930503937516434 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_38 : alphaPart 640 38 = 6154714441345277171418124 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_39 : alphaPart 640 39 = 4445440578665551931433728 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_40 : alphaPart 640 40 = 6083562858511591962152039 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_41 : alphaPart 640 41 = 4925438843871149423814766 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_42 : alphaPart 640 42 = 4828992801143945231266906 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_43 : alphaPart 640 43 = 5955467176700208752935728 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_44 : alphaPart 640 44 = 5883136887258781579521060 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_45 : alphaPart 640 45 = 6326937302932408363119530 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_46 : alphaPart 640 46 = 4847291437758537675873243 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_47 : alphaPart 640 47 = 4554808145309308249108039 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_48 : alphaPart 640 48 = 5242587251504705733737255 := by
  rw [alpha_special_eq_640]
  decide +kernel
theorem alpha_part_640_49 : alphaPart 640 49 = 6000203241669829229757982 := by
  rw [alpha_special_eq_640]
  decide +kernel

def alphaValues640 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4793150875483226100522626 else (if b < 2 then 7122481666947153785915818 else 5785431622660608062804122)) else (if b < 4 then 6943124925842270701083069 else (if b < 5 then 5693019861636615368812395 else 3608075554813232401455645))) else (if b < 9 then (if b < 7 then 6398707514492114096628422 else (if b < 8 then 4239220466049930435360603 else 5751999089557677055580323)) else (if b < 10 then 4309769245518908013208761 else (if b < 11 then 5205264977485899183377376 else 4047326437487889047105990)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5264600154542984748668296 else (if b < 14 then 6114334894878002747324839 else 5492418189836128669936058)) else (if b < 16 then 6266735724952070140597602 else (if b < 17 then 5807207701220112641304135 else 3980068177584201371237648))) else (if b < 21 then (if b < 19 then 4963851114616858548709916 else (if b < 20 then 5661301182056409902511699 else 4166834404023862317495566)) else (if b < 23 then (if b < 22 then 3513325774879845108171862 else 5231414382317661899182034) else (if b < 24 then 5433226906175406268791145 else 3426021141553882112580891))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6241547538703561232748553 else (if b < 27 then 4597662976052073512625221 else 5438221697323918449459883)) else (if b < 29 then 4977252247934349660241855 else (if b < 30 then 3885034252824223755886028 else 5895419097966352074326513))) else (if b < 34 then (if b < 32 then 5276203775676411735588066 else (if b < 33 then 6232662457767483655825764 else 4007427547932185234147768)) else (if b < 35 then 5654897507261506205576010 else (if b < 36 then 6145469261685140395720936 else 5574543067690036927620117)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6254085536930503937516434 else (if b < 39 then 6154714441345277171418124 else 4445440578665551931433728)) else (if b < 41 then 6083562858511591962152039 else (if b < 42 then 4925438843871149423814766 else 4828992801143945231266906))) else (if b < 46 then (if b < 44 then 5955467176700208752935728 else (if b < 45 then 5883136887258781579521060 else 6326937302932408363119530)) else (if b < 48 then (if b < 47 then 4847291437758537675873243 else 4554808145309308249108039) else (if b < 49 then 5242587251504705733737255 else 6000203241669829229757982))))))

theorem alpha_row_640 : alphaRow 640 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 640 380000000000000000000000000 alphaValues640
  · intro b
    fin_cases b
    · exact alpha_part_640_0
    · exact alpha_part_640_1
    · exact alpha_part_640_2
    · exact alpha_part_640_3
    · exact alpha_part_640_4
    · exact alpha_part_640_5
    · exact alpha_part_640_6
    · exact alpha_part_640_7
    · exact alpha_part_640_8
    · exact alpha_part_640_9
    · exact alpha_part_640_10
    · exact alpha_part_640_11
    · exact alpha_part_640_12
    · exact alpha_part_640_13
    · exact alpha_part_640_14
    · exact alpha_part_640_15
    · exact alpha_part_640_16
    · exact alpha_part_640_17
    · exact alpha_part_640_18
    · exact alpha_part_640_19
    · exact alpha_part_640_20
    · exact alpha_part_640_21
    · exact alpha_part_640_22
    · exact alpha_part_640_23
    · exact alpha_part_640_24
    · exact alpha_part_640_25
    · exact alpha_part_640_26
    · exact alpha_part_640_27
    · exact alpha_part_640_28
    · exact alpha_part_640_29
    · exact alpha_part_640_30
    · exact alpha_part_640_31
    · exact alpha_part_640_32
    · exact alpha_part_640_33
    · exact alpha_part_640_34
    · exact alpha_part_640_35
    · exact alpha_part_640_36
    · exact alpha_part_640_37
    · exact alpha_part_640_38
    · exact alpha_part_640_39
    · exact alpha_part_640_40
    · exact alpha_part_640_41
    · exact alpha_part_640_42
    · exact alpha_part_640_43
    · exact alpha_part_640_44
    · exact alpha_part_640_45
    · exact alpha_part_640_46
    · exact alpha_part_640_47
    · exact alpha_part_640_48
    · exact alpha_part_640_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
