module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized440 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r494 col / rDen col % 65536) + 1170472080885899338664381 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r504 col / rDen col % 65536) + 1133839592424243580947271 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r514 col / rDen col % 65536) + 1311737331297143637498088 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r524 col / rDen col % 65536) + 1276677541735756290195426 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r534 col / rDen col % 65536) + 1238920809154753360196935 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r544 col / rDen col % 65536) + 1065356863436000242412479 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r554 col / rDen col % 65536) + 1156829462273032882990744 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r564 col / rDen col % 65536) + 1204825956776025691140604 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r574 col / rDen col % 65536) + 1241013499618856153030056 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r584 col / rDen col % 65536) + 1157862653819860085141008 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r594 col / rDen col % 65536) + 1143361760799265637824792 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r604 col / rDen col % 65536) + 1107017176432132114840072 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r614 col / rDen col % 65536) + 1119300845344635917319245 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r624 col / rDen col % 65536) + 1147659699129012357380950 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r634 col / rDen col % 65536) + 1261680306129916757924926 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r644 col / rDen col % 65536) + 1203325007684332646299246 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r654 col / rDen col % 65536) + 1217868615378381142738640 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r664 col / rDen col % 65536) + 1321382562620274054473686 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r674 col / rDen col % 65536) + 1228126077759589896571096 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r684 col / rDen col % 65536) + 992667444205709132156176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r694 col / rDen col % 65536) + 1257898574908262044834336 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r704 col / rDen col % 65536) + 1045517210490059549988274 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r714 col / rDen col % 65536) + 1198392019071094661896130 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r724 col / rDen col % 65536) + 1202226693772161459797867 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r734 col / rDen col % 65536) + 1189568614734955621297424 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r744 col / rDen col % 65536) + 1226618171535185477084278 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r754 col / rDen col % 65536) + 1214425312984609968866656 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r764 col / rDen col % 65536) + 1149096850357705346592083 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r774 col / rDen col % 65536) + 1161531721064965251708336 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r784 col / rDen col % 65536) + 1195658949452173949163620 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r794 col / rDen col % 65536) + 991567276853895239578200 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r804 col / rDen col % 65536) + 1021549544722825383330984 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r814 col / rDen col % 65536) + 1148646382721558126213336 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r824 col / rDen col % 65536) + 1256397793412309365647616 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r834 col / rDen col % 65536) + 1205949371883416431844704 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r844 col / rDen col % 65536) + 1236396892206346741190193 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r854 col / rDen col % 65536) + 1295567087074875839137010 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r864 col / rDen col % 65536) + 1171083729014474756411140 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r874 col / rDen col % 65536) + 1268059821897392869994788 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r884 col / rDen col % 65536) + 1225891195135375979701744 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r894 col / rDen col % 65536) + 1229079925250002118987806 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r904 col / rDen col % 65536) + 1244615779406784069861039 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r914 col / rDen col % 65536) + 1133478908933997810901844 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r924 col / rDen col % 65536) + 1262474715709201215450391 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r934 col / rDen col % 65536) + 1251798194774467950818100 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r944 col / rDen col % 65536) + 1205392278920793671807904 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r954 col / rDen col % 65536) + 1348897629140754887524580 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r964 col / rDen col % 65536) + 1252334097322935778298152 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r974 col / rDen col % 65536) + 1207298301907394256520720 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176060297135049985723960042 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_440 (col : Nat) : specialized440 col = jrNat 440 col := by
  rfl

def alphaSpecial440 (b : Nat) : Nat :=
  sumNat (fun j => (specialized440 (20*b+j) - if 440 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_440 (b : Nat) : alphaPart 440 b = alphaSpecial440 b := by
  unfold alphaPart alphaSpecial440
  simp only [specialized_correct_440]

theorem alpha_part_440_0 : alphaPart 440 0 = 6380213180016962677944162 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_1 : alphaPart 440 1 = 6103334954251050372062171 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_2 : alphaPart 440 2 = 5336755136172517719128919 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_3 : alphaPart 440 3 = 7255991852880435730985612 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_4 : alphaPart 440 4 = 7605983814225151365815645 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_5 : alphaPart 440 5 = 4839148036598464664145625 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_6 : alphaPart 440 6 = 5679303781102132414087520 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_7 : alphaPart 440 7 = 5284069165706497689704981 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_8 : alphaPart 440 8 = 3813242553914460908847387 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_9 : alphaPart 440 9 = 5165814081143711598104902 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_10 : alphaPart 440 10 = 5403859693810313554607063 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_11 : alphaPart 440 11 = 4231391900539453077297207 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_12 : alphaPart 440 12 = 7045887171903330756488212 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_13 : alphaPart 440 13 = 4184166663164680981907830 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_14 : alphaPart 440 14 = 6618944448407682435122447 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_15 : alphaPart 440 15 = 5792522261964494444454527 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_16 : alphaPart 440 16 = 5844395126562456663085664 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_17 : alphaPart 440 17 = 6929838866948692178620075 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_18 : alphaPart 440 18 = 6499189626569562230743059 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_19 : alphaPart 440 19 = 5888299327544720637771374 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_20 : alphaPart 440 20 = 5636650477656340081688315 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_21 : alphaPart 440 21 = 7782098139675160112616854 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_22 : alphaPart 440 22 = 5766739915529370532765982 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_23 : alphaPart 440 23 = 5518816725902629747468520 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_24 : alphaPart 440 24 = 6592082187706527370453081 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_25 : alphaPart 440 25 = 5089937206720420397516015 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_26 : alphaPart 440 26 = 5290714935670881515788753 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_27 : alphaPart 440 27 = 6778099430104206892090129 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_28 : alphaPart 440 28 = 6535194420647287963493960 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_29 : alphaPart 440 29 = 6772878675657329407966503 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_30 : alphaPart 440 30 = 4815873386585209101471776 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_31 : alphaPart 440 31 = 6444046801304065152059663 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_32 : alphaPart 440 32 = 6510562064945804456349594 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_33 : alphaPart 440 33 = 4629067981591358986113099 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_34 : alphaPart 440 34 = 5568416820157318856289004 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_35 : alphaPart 440 35 = 7102528861048966554546011 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_36 : alphaPart 440 36 = 4747704814560626420824780 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_37 : alphaPart 440 37 = 5310019585234585617920646 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_38 : alphaPart 440 38 = 5849146903906124591526774 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_39 : alphaPart 440 39 = 6707214405832902140914243 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_40 : alphaPart 440 40 = 3019105743970068742139994 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_41 : alphaPart 440 41 = 5905071059182055440488539 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_42 : alphaPart 440 42 = 6377628415891738244463957 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_43 : alphaPart 440 43 = 4720711049643216724270954 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_44 : alphaPart 440 44 = 6335840133837699157129559 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_45 : alphaPart 440 45 = 5029103531324070460159383 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_46 : alphaPart 440 46 = 5291568169589994624990506 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_47 : alphaPart 440 47 = 4249698613095312909154217 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_48 : alphaPart 440 48 = 6141424253147100607580830 := by
  rw [alpha_special_eq_440]
  decide +kernel
theorem alpha_part_440_49 : alphaPart 440 49 = 5297683226348045904037399 := by
  rw [alpha_special_eq_440]
  decide +kernel

def alphaValues440 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6380213180016962677944162 else (if b < 2 then 6103334954251050372062171 else 5336755136172517719128919)) else (if b < 4 then 7255991852880435730985612 else (if b < 5 then 7605983814225151365815645 else 4839148036598464664145625))) else (if b < 9 then (if b < 7 then 5679303781102132414087520 else (if b < 8 then 5284069165706497689704981 else 3813242553914460908847387)) else (if b < 10 then 5165814081143711598104902 else (if b < 11 then 5403859693810313554607063 else 4231391900539453077297207)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7045887171903330756488212 else (if b < 14 then 4184166663164680981907830 else 6618944448407682435122447)) else (if b < 16 then 5792522261964494444454527 else (if b < 17 then 5844395126562456663085664 else 6929838866948692178620075))) else (if b < 21 then (if b < 19 then 6499189626569562230743059 else (if b < 20 then 5888299327544720637771374 else 5636650477656340081688315)) else (if b < 23 then (if b < 22 then 7782098139675160112616854 else 5766739915529370532765982) else (if b < 24 then 5518816725902629747468520 else 6592082187706527370453081))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5089937206720420397516015 else (if b < 27 then 5290714935670881515788753 else 6778099430104206892090129)) else (if b < 29 then 6535194420647287963493960 else (if b < 30 then 6772878675657329407966503 else 4815873386585209101471776))) else (if b < 34 then (if b < 32 then 6444046801304065152059663 else (if b < 33 then 6510562064945804456349594 else 4629067981591358986113099)) else (if b < 35 then 5568416820157318856289004 else (if b < 36 then 7102528861048966554546011 else 4747704814560626420824780)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5310019585234585617920646 else (if b < 39 then 5849146903906124591526774 else 6707214405832902140914243)) else (if b < 41 then 3019105743970068742139994 else (if b < 42 then 5905071059182055440488539 else 6377628415891738244463957))) else (if b < 46 then (if b < 44 then 4720711049643216724270954 else (if b < 45 then 6335840133837699157129559 else 5029103531324070460159383)) else (if b < 48 then (if b < 47 then 5291568169589994624990506 else 4249698613095312909154217) else (if b < 49 then 6141424253147100607580830 else 5297683226348045904037399))))))

theorem alpha_row_440 : alphaRow 440 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 440 380000000000000000000000000 alphaValues440
  · intro b
    fin_cases b
    · exact alpha_part_440_0
    · exact alpha_part_440_1
    · exact alpha_part_440_2
    · exact alpha_part_440_3
    · exact alpha_part_440_4
    · exact alpha_part_440_5
    · exact alpha_part_440_6
    · exact alpha_part_440_7
    · exact alpha_part_440_8
    · exact alpha_part_440_9
    · exact alpha_part_440_10
    · exact alpha_part_440_11
    · exact alpha_part_440_12
    · exact alpha_part_440_13
    · exact alpha_part_440_14
    · exact alpha_part_440_15
    · exact alpha_part_440_16
    · exact alpha_part_440_17
    · exact alpha_part_440_18
    · exact alpha_part_440_19
    · exact alpha_part_440_20
    · exact alpha_part_440_21
    · exact alpha_part_440_22
    · exact alpha_part_440_23
    · exact alpha_part_440_24
    · exact alpha_part_440_25
    · exact alpha_part_440_26
    · exact alpha_part_440_27
    · exact alpha_part_440_28
    · exact alpha_part_440_29
    · exact alpha_part_440_30
    · exact alpha_part_440_31
    · exact alpha_part_440_32
    · exact alpha_part_440_33
    · exact alpha_part_440_34
    · exact alpha_part_440_35
    · exact alpha_part_440_36
    · exact alpha_part_440_37
    · exact alpha_part_440_38
    · exact alpha_part_440_39
    · exact alpha_part_440_40
    · exact alpha_part_440_41
    · exact alpha_part_440_42
    · exact alpha_part_440_43
    · exact alpha_part_440_44
    · exact alpha_part_440_45
    · exact alpha_part_440_46
    · exact alpha_part_440_47
    · exact alpha_part_440_48
    · exact alpha_part_440_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
