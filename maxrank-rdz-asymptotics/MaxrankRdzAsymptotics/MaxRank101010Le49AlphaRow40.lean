module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized40 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179816430471449082289214798 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_40 (col : Nat) : specialized40 col = jrNat 40 col := by
  rfl

def alphaSpecial40 (b : Nat) : Nat :=
  sumNat (fun j => (specialized40 (20*b+j) - if 40 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_40 (b : Nat) : alphaPart 40 b = alphaSpecial40 b := by
  unfold alphaPart alphaSpecial40
  simp only [specialized_correct_40]

theorem alpha_part_40_0 : alphaPart 40 0 = 4335027317005805588225786 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_1 : alphaPart 40 1 = 6459636699328531739249592 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_2 : alphaPart 40 2 = 5201174544990218895695008 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_3 : alphaPart 40 3 = 6561763071149238284589467 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_4 : alphaPart 40 4 = 8334640377775333192682695 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_5 : alphaPart 40 5 = 5263720810586819661717415 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_6 : alphaPart 40 6 = 4129783572174333400773518 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_7 : alphaPart 40 7 = 5442812211205529211705945 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_8 : alphaPart 40 8 = 5827231142689334037739177 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_9 : alphaPart 40 9 = 6226039582583466494428440 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_10 : alphaPart 40 10 = 4704154409136262415813270 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_11 : alphaPart 40 11 = 7349121229740406024372259 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_12 : alphaPart 40 12 = 5140302519258098545403235 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_13 : alphaPart 40 13 = 5437210676832019502970974 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_14 : alphaPart 40 14 = 5678482806987437542572419 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_15 : alphaPart 40 15 = 6854447169528480501122115 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_16 : alphaPart 40 16 = 5815762196540852351132275 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_17 : alphaPart 40 17 = 7307327964364936183139138 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_18 : alphaPart 40 18 = 7344797813721602923462751 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_19 : alphaPart 40 19 = 4581971312078487118940916 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_20 : alphaPart 40 20 = 6061763370297404772493131 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_21 : alphaPart 40 21 = 4709866510549897914556625 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_22 : alphaPart 40 22 = 4703498732335666092925321 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_23 : alphaPart 40 23 = 5491978970346206755485274 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_24 : alphaPart 40 24 = 6052936532871560869911762 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_25 : alphaPart 40 25 = 5594707168357177172089775 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_26 : alphaPart 40 26 = 4217043025868830704504668 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_27 : alphaPart 40 27 = 4802955371392128497827782 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_28 : alphaPart 40 28 = 6961856932087585860039914 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_29 : alphaPart 40 29 = 7930545671829529426343531 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_30 : alphaPart 40 30 = 5217163950748751977936899 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_31 : alphaPart 40 31 = 5603173914022970324656431 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_32 : alphaPart 40 32 = 5023820464532571480537582 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_33 : alphaPart 40 33 = 5133778428846496809986772 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_34 : alphaPart 40 34 = 5999739944011449465664681 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_35 : alphaPart 40 35 = 6482284731245082288356399 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_36 : alphaPart 40 36 = 6213189964969780751612343 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_37 : alphaPart 40 37 = 6067870352496170062724931 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_38 : alphaPart 40 38 = 3828819831725376439760897 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_39 : alphaPart 40 39 = 5642572812914450309089813 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_40 : alphaPart 40 40 = 5129439752780126484418460 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_41 : alphaPart 40 41 = 5915315575503056286975783 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_42 : alphaPart 40 42 = 6207279207053620382920430 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_43 : alphaPart 40 43 = 4923724510658078161427448 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_44 : alphaPart 40 44 = 5750525044483002083843692 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_45 : alphaPart 40 45 = 4203564573947140834829119 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_46 : alphaPart 40 46 = 4554266013540413599557690 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_47 : alphaPart 40 47 = 7544302762417576739418942 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_48 : alphaPart 40 48 = 3849869021928515890701195 := by
  rw [alpha_special_eq_40]
  decide +kernel
theorem alpha_part_40_49 : alphaPart 40 49 = 5567128753372661100964422 := by
  rw [alpha_special_eq_40]
  decide +kernel

def alphaValues40 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4335027317005805588225786 else (if b < 2 then 6459636699328531739249592 else 5201174544990218895695008)) else (if b < 4 then 6561763071149238284589467 else (if b < 5 then 8334640377775333192682695 else 5263720810586819661717415))) else (if b < 9 then (if b < 7 then 4129783572174333400773518 else (if b < 8 then 5442812211205529211705945 else 5827231142689334037739177)) else (if b < 10 then 6226039582583466494428440 else (if b < 11 then 4704154409136262415813270 else 7349121229740406024372259)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5140302519258098545403235 else (if b < 14 then 5437210676832019502970974 else 5678482806987437542572419)) else (if b < 16 then 6854447169528480501122115 else (if b < 17 then 5815762196540852351132275 else 7307327964364936183139138))) else (if b < 21 then (if b < 19 then 7344797813721602923462751 else (if b < 20 then 4581971312078487118940916 else 6061763370297404772493131)) else (if b < 23 then (if b < 22 then 4709866510549897914556625 else 4703498732335666092925321) else (if b < 24 then 5491978970346206755485274 else 6052936532871560869911762))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5594707168357177172089775 else (if b < 27 then 4217043025868830704504668 else 4802955371392128497827782)) else (if b < 29 then 6961856932087585860039914 else (if b < 30 then 7930545671829529426343531 else 5217163950748751977936899))) else (if b < 34 then (if b < 32 then 5603173914022970324656431 else (if b < 33 then 5023820464532571480537582 else 5133778428846496809986772)) else (if b < 35 then 5999739944011449465664681 else (if b < 36 then 6482284731245082288356399 else 6213189964969780751612343)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6067870352496170062724931 else (if b < 39 then 3828819831725376439760897 else 5642572812914450309089813)) else (if b < 41 then 5129439752780126484418460 else (if b < 42 then 5915315575503056286975783 else 6207279207053620382920430))) else (if b < 46 then (if b < 44 then 4923724510658078161427448 else (if b < 45 then 5750525044483002083843692 else 4203564573947140834829119)) else (if b < 48 then (if b < 47 then 4554266013540413599557690 else 7544302762417576739418942) else (if b < 49 then 3849869021928515890701195 else 5567128753372661100964422))))))

theorem alpha_row_40 : alphaRow 40 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 40 380000000000000000000000000 alphaValues40
  · intro b
    fin_cases b
    · exact alpha_part_40_0
    · exact alpha_part_40_1
    · exact alpha_part_40_2
    · exact alpha_part_40_3
    · exact alpha_part_40_4
    · exact alpha_part_40_5
    · exact alpha_part_40_6
    · exact alpha_part_40_7
    · exact alpha_part_40_8
    · exact alpha_part_40_9
    · exact alpha_part_40_10
    · exact alpha_part_40_11
    · exact alpha_part_40_12
    · exact alpha_part_40_13
    · exact alpha_part_40_14
    · exact alpha_part_40_15
    · exact alpha_part_40_16
    · exact alpha_part_40_17
    · exact alpha_part_40_18
    · exact alpha_part_40_19
    · exact alpha_part_40_20
    · exact alpha_part_40_21
    · exact alpha_part_40_22
    · exact alpha_part_40_23
    · exact alpha_part_40_24
    · exact alpha_part_40_25
    · exact alpha_part_40_26
    · exact alpha_part_40_27
    · exact alpha_part_40_28
    · exact alpha_part_40_29
    · exact alpha_part_40_30
    · exact alpha_part_40_31
    · exact alpha_part_40_32
    · exact alpha_part_40_33
    · exact alpha_part_40_34
    · exact alpha_part_40_35
    · exact alpha_part_40_36
    · exact alpha_part_40_37
    · exact alpha_part_40_38
    · exact alpha_part_40_39
    · exact alpha_part_40_40
    · exact alpha_part_40_41
    · exact alpha_part_40_42
    · exact alpha_part_40_43
    · exact alpha_part_40_44
    · exact alpha_part_40_45
    · exact alpha_part_40_46
    · exact alpha_part_40_47
    · exact alpha_part_40_48
    · exact alpha_part_40_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
