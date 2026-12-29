module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized940 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r494 col / rDen col % 65536) + 1207646355664190197373384 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r504 col / rDen col % 65536) + 1111089169859652120599296 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r514 col / rDen col % 65536) + 1251246713195366971301693 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r524 col / rDen col % 65536) + 1144809707334485196320558 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r534 col / rDen col % 65536) + 1147862007698796217434859 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r544 col / rDen col % 65536) + 1153788136561936063109777 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r554 col / rDen col % 65536) + 1293846357551077882545116 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r564 col / rDen col % 65536) + 1032315402551774175456304 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r574 col / rDen col % 65536) + 1179606519809121764500096 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r584 col / rDen col % 65536) + 1226852970853117528744960 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r594 col / rDen col % 65536) + 1323175942871197721007274 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r604 col / rDen col % 65536) + 1278882996250143846887506 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r614 col / rDen col % 65536) + 1199958541200124322129658 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r624 col / rDen col % 65536) + 1188078969339904108600480 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r634 col / rDen col % 65536) + 1257523390826609475269701 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r644 col / rDen col % 65536) + 1211181155831772125018281 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r654 col / rDen col % 65536) + 1290571605259186150857760 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r664 col / rDen col % 65536) + 1156791038125859771153384 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r674 col / rDen col % 65536) + 1287589569471007594682478 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r684 col / rDen col % 65536) + 1448167583091157786224676 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r694 col / rDen col % 65536) + 1190877606788039755961986 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r704 col / rDen col % 65536) + 1136026378514698720583923 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r714 col / rDen col % 65536) + 1172880683354753477998909 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r724 col / rDen col % 65536) + 1200576449014190490121731 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r734 col / rDen col % 65536) + 1134988383322164173840112 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r744 col / rDen col % 65536) + 1321636981456151735918398 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r754 col / rDen col % 65536) + 1217870597460169951845796 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r764 col / rDen col % 65536) + 1152842570946143582435840 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r774 col / rDen col % 65536) + 1270229746212997823080359 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r784 col / rDen col % 65536) + 1119147582725590644171890 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r794 col / rDen col % 65536) + 1470562049514422867151664 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r804 col / rDen col % 65536) + 1159816047906977200242720 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r814 col / rDen col % 65536) + 1192227537961460211791108 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r824 col / rDen col % 65536) + 1213629359920194485788832 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r834 col / rDen col % 65536) + 1175833700080842357077541 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r844 col / rDen col % 65536) + 1247559878800611400491391 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r854 col / rDen col % 65536) + 1344639757929043032035392 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r864 col / rDen col % 65536) + 1135994735755690425663984 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r874 col / rDen col % 65536) + 1216650708550056281057032 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r884 col / rDen col % 65536) + 1213425761152443271267870 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r894 col / rDen col % 65536) + 1193124956743368047230936 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r904 col / rDen col % 65536) + 1286202916010886891190026 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r914 col / rDen col % 65536) + 1145467107282293336611816 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r924 col / rDen col % 65536) + 1222101604301231910704608 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r934 col / rDen col % 65536) + 1112903504622038686296996 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r944 col / rDen col % 65536) + 1207864017772883999058848 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r954 col / rDen col % 65536) + 1137726129727787527338776 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r964 col / rDen col % 65536) + 1231970598621719514048274 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r974 col / rDen col % 65536) + 1209204642520526344905167 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179222634464946041463030116 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_940 (col : Nat) : specialized940 col = jrNat 940 col := by
  rfl

def alphaSpecial940 (b : Nat) : Nat :=
  sumNat (fun j => (specialized940 (20*b+j) - if 940 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_940 (b : Nat) : alphaPart 940 b = alphaSpecial940 b := by
  unfold alphaPart alphaSpecial940
  simp only [specialized_correct_940]

theorem alpha_part_940_0 : alphaPart 940 0 = 4198073284113524787608816 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_1 : alphaPart 940 1 = 6424390444032733711620780 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_2 : alphaPart 940 2 = 3670545721972218726270408 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_3 : alphaPart 940 3 = 6040722638416722056446050 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_4 : alphaPart 940 4 = 4659204123145280999089138 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_5 : alphaPart 940 5 = 4311439106979737877241499 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_6 : alphaPart 940 6 = 3932800658099563783918645 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_7 : alphaPart 940 7 = 4639670866135313967449695 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_8 : alphaPart 940 8 = 4527817919284922480471514 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_9 : alphaPart 940 9 = 4669077655884172308094525 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_10 : alphaPart 940 10 = 5243609316919903070681278 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_11 : alphaPart 940 11 = 3981811150035467735877142 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_12 : alphaPart 940 12 = 7050454298448713958575649 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_13 : alphaPart 940 13 = 4938132207810671300242769 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_14 : alphaPart 940 14 = 4701610280038719532332516 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_15 : alphaPart 940 15 = 5859036418318890035816986 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_16 : alphaPart 940 16 = 5056062955479046293208958 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_17 : alphaPart 940 17 = 6033624458897871260317826 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_18 : alphaPart 940 18 = 6892145939921652862334672 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_19 : alphaPart 940 19 = 5451318830050527198749914 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_20 : alphaPart 940 20 = 5040264249546665809782115 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_21 : alphaPart 940 21 = 4266182943779306544352884 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_22 : alphaPart 940 22 = 3435580267146871819520375 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_23 : alphaPart 940 23 = 3902434585083237806802683 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_24 : alphaPart 940 24 = 5177205095160997280664380 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_25 : alphaPart 940 25 = 5369914334518587273880866 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_26 : alphaPart 940 26 = 4093875708281677716938038 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_27 : alphaPart 940 27 = 4746876586539893104057431 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_28 : alphaPart 940 28 = 5588654362159184305481936 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_29 : alphaPart 940 29 = 7574371765866086630288109 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_30 : alphaPart 940 30 = 5594439257333367587274486 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_31 : alphaPart 940 31 = 5190237961350519317177067 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_32 : alphaPart 940 32 = 3329248742426232121580330 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_33 : alphaPart 940 33 = 4481277617521988577586483 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_34 : alphaPart 940 34 = 5023050650727446067992844 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_35 : alphaPart 940 35 = 5886581138972984293735107 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_36 : alphaPart 940 36 = 4948748857604114414011557 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_37 : alphaPart 940 37 = 3899170280636392030767805 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_38 : alphaPart 940 38 = 3974496688653251780416405 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_39 : alphaPart 940 39 = 4775332352189006751778064 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_40 : alphaPart 940 40 = 4733121231894262899163121 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_41 : alphaPart 940 41 = 5720478062851060666344991 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_42 : alphaPart 940 42 = 4759081531871944844876082 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_43 : alphaPart 940 43 = 4626732355020370716362578 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_44 : alphaPart 940 44 = 3643069258248993951846630 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_45 : alphaPart 940 45 = 5031152199455220422151271 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_46 : alphaPart 940 46 = 5463466439058706057405447 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_47 : alphaPart 940 47 = 5352408020571728824263585 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_48 : alphaPart 940 48 = 4510952629275204737066444 := by
  rw [alpha_special_eq_940]
  decide +kernel
theorem alpha_part_940_49 : alphaPart 940 49 = 4709267618744010596394000 := by
  rw [alpha_special_eq_940]
  decide +kernel

def alphaValues940 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4198073284113524787608816 else (if b < 2 then 6424390444032733711620780 else 3670545721972218726270408)) else (if b < 4 then 6040722638416722056446050 else (if b < 5 then 4659204123145280999089138 else 4311439106979737877241499))) else (if b < 9 then (if b < 7 then 3932800658099563783918645 else (if b < 8 then 4639670866135313967449695 else 4527817919284922480471514)) else (if b < 10 then 4669077655884172308094525 else (if b < 11 then 5243609316919903070681278 else 3981811150035467735877142)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7050454298448713958575649 else (if b < 14 then 4938132207810671300242769 else 4701610280038719532332516)) else (if b < 16 then 5859036418318890035816986 else (if b < 17 then 5056062955479046293208958 else 6033624458897871260317826))) else (if b < 21 then (if b < 19 then 6892145939921652862334672 else (if b < 20 then 5451318830050527198749914 else 5040264249546665809782115)) else (if b < 23 then (if b < 22 then 4266182943779306544352884 else 3435580267146871819520375) else (if b < 24 then 3902434585083237806802683 else 5177205095160997280664380))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5369914334518587273880866 else (if b < 27 then 4093875708281677716938038 else 4746876586539893104057431)) else (if b < 29 then 5588654362159184305481936 else (if b < 30 then 7574371765866086630288109 else 5594439257333367587274486))) else (if b < 34 then (if b < 32 then 5190237961350519317177067 else (if b < 33 then 3329248742426232121580330 else 4481277617521988577586483)) else (if b < 35 then 5023050650727446067992844 else (if b < 36 then 5886581138972984293735107 else 4948748857604114414011557)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3899170280636392030767805 else (if b < 39 then 3974496688653251780416405 else 4775332352189006751778064)) else (if b < 41 then 4733121231894262899163121 else (if b < 42 then 5720478062851060666344991 else 4759081531871944844876082))) else (if b < 46 then (if b < 44 then 4626732355020370716362578 else (if b < 45 then 3643069258248993951846630 else 5031152199455220422151271)) else (if b < 48 then (if b < 47 then 5463466439058706057405447 else 5352408020571728824263585) else (if b < 49 then 4510952629275204737066444 else 4709267618744010596394000))))))

theorem alpha_row_940 : alphaRow 940 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 940 380000000000000000000000000 alphaValues940
  · intro b
    fin_cases b
    · exact alpha_part_940_0
    · exact alpha_part_940_1
    · exact alpha_part_940_2
    · exact alpha_part_940_3
    · exact alpha_part_940_4
    · exact alpha_part_940_5
    · exact alpha_part_940_6
    · exact alpha_part_940_7
    · exact alpha_part_940_8
    · exact alpha_part_940_9
    · exact alpha_part_940_10
    · exact alpha_part_940_11
    · exact alpha_part_940_12
    · exact alpha_part_940_13
    · exact alpha_part_940_14
    · exact alpha_part_940_15
    · exact alpha_part_940_16
    · exact alpha_part_940_17
    · exact alpha_part_940_18
    · exact alpha_part_940_19
    · exact alpha_part_940_20
    · exact alpha_part_940_21
    · exact alpha_part_940_22
    · exact alpha_part_940_23
    · exact alpha_part_940_24
    · exact alpha_part_940_25
    · exact alpha_part_940_26
    · exact alpha_part_940_27
    · exact alpha_part_940_28
    · exact alpha_part_940_29
    · exact alpha_part_940_30
    · exact alpha_part_940_31
    · exact alpha_part_940_32
    · exact alpha_part_940_33
    · exact alpha_part_940_34
    · exact alpha_part_940_35
    · exact alpha_part_940_36
    · exact alpha_part_940_37
    · exact alpha_part_940_38
    · exact alpha_part_940_39
    · exact alpha_part_940_40
    · exact alpha_part_940_41
    · exact alpha_part_940_42
    · exact alpha_part_940_43
    · exact alpha_part_940_44
    · exact alpha_part_940_45
    · exact alpha_part_940_46
    · exact alpha_part_940_47
    · exact alpha_part_940_48
    · exact alpha_part_940_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
