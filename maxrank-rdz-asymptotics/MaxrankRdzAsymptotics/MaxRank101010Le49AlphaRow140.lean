module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized140 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177981848112837775661671882 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_140 (col : Nat) : specialized140 col = jrNat 140 col := by
  rfl

def alphaSpecial140 (b : Nat) : Nat :=
  sumNat (fun j => (specialized140 (20*b+j) - if 140 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_140 (b : Nat) : alphaPart 140 b = alphaSpecial140 b := by
  unfold alphaPart alphaSpecial140
  simp only [specialized_correct_140]

theorem alpha_part_140_0 : alphaPart 140 0 = 4472374380082652119353301 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_1 : alphaPart 140 1 = 4737188567577702493816898 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_2 : alphaPart 140 2 = 4587516629522303426210214 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_3 : alphaPart 140 3 = 3867912627649576766617280 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_4 : alphaPart 140 4 = 5571466696608520882620038 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_5 : alphaPart 140 5 = 6551623724337475144784331 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_6 : alphaPart 140 6 = 5452870444463661452805696 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_7 : alphaPart 140 7 = 4061684836970542986832646 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_8 : alphaPart 140 8 = 4494668934282529652125081 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_9 : alphaPart 140 9 = 4891977917193773267934516 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_10 : alphaPart 140 10 = 4005287846213260163958231 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_11 : alphaPart 140 11 = 7347244442346800006872659 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_12 : alphaPart 140 12 = 4505868751603058573836828 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_13 : alphaPart 140 13 = 4699318825780155834473880 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_14 : alphaPart 140 14 = 6497208133215354253972090 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_15 : alphaPart 140 15 = 5339058438277780125835427 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_16 : alphaPart 140 16 = 4092359386901728253162451 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_17 : alphaPart 140 17 = 5012099458930055927021202 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_18 : alphaPart 140 18 = 5165146995976539274072203 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_19 : alphaPart 140 19 = 4582686063617240871245923 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_20 : alphaPart 140 20 = 6451531469242963031656125 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_21 : alphaPart 140 21 = 5092502679645725155848376 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_22 : alphaPart 140 22 = 5139562082113296887678005 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_23 : alphaPart 140 23 = 4991577324897269375793056 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_24 : alphaPart 140 24 = 4676032498692568942644607 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_25 : alphaPart 140 25 = 4539764080368382775475552 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_26 : alphaPart 140 26 = 4845024325907972808847290 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_27 : alphaPart 140 27 = 5735850227713845576097901 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_28 : alphaPart 140 28 = 4524142946431297222532291 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_29 : alphaPart 140 29 = 5873270635516891370749565 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_30 : alphaPart 140 30 = 5783706925153158359588201 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_31 : alphaPart 140 31 = 4486607895824331304281913 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_32 : alphaPart 140 32 = 3786928916457474756403157 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_33 : alphaPart 140 33 = 5811087245185506292124703 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_34 : alphaPart 140 34 = 5124947853167334820027645 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_35 : alphaPart 140 35 = 6602645972611934149902216 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_36 : alphaPart 140 36 = 5273589844521698437495510 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_37 : alphaPart 140 37 = 4820053156902150347020915 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_38 : alphaPart 140 38 = 3915726200579793019152286 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_39 : alphaPart 140 39 = 5509511175195794738205646 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_40 : alphaPart 140 40 = 4112063828895220887354288 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_41 : alphaPart 140 41 = 7462756391447510530934479 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_42 : alphaPart 140 42 = 4870833635868147917409483 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_43 : alphaPart 140 43 = 6081185489004312539100239 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_44 : alphaPart 140 44 = 4263705252600818529292398 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_45 : alphaPart 140 45 = 6146679182594612364599806 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_46 : alphaPart 140 46 = 5616657474731770935524841 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_47 : alphaPart 140 47 = 5663424415284144124450107 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_48 : alphaPart 140 48 = 6447364671045543572200921 := by
  rw [alpha_special_eq_140]
  decide +kernel
theorem alpha_part_140_49 : alphaPart 140 49 = 5445264842751933149279153 := by
  rw [alpha_special_eq_140]
  decide +kernel

def alphaValues140 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4472374380082652119353301 else (if b < 2 then 4737188567577702493816898 else 4587516629522303426210214)) else (if b < 4 then 3867912627649576766617280 else (if b < 5 then 5571466696608520882620038 else 6551623724337475144784331))) else (if b < 9 then (if b < 7 then 5452870444463661452805696 else (if b < 8 then 4061684836970542986832646 else 4494668934282529652125081)) else (if b < 10 then 4891977917193773267934516 else (if b < 11 then 4005287846213260163958231 else 7347244442346800006872659)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4505868751603058573836828 else (if b < 14 then 4699318825780155834473880 else 6497208133215354253972090)) else (if b < 16 then 5339058438277780125835427 else (if b < 17 then 4092359386901728253162451 else 5012099458930055927021202))) else (if b < 21 then (if b < 19 then 5165146995976539274072203 else (if b < 20 then 4582686063617240871245923 else 6451531469242963031656125)) else (if b < 23 then (if b < 22 then 5092502679645725155848376 else 5139562082113296887678005) else (if b < 24 then 4991577324897269375793056 else 4676032498692568942644607))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4539764080368382775475552 else (if b < 27 then 4845024325907972808847290 else 5735850227713845576097901)) else (if b < 29 then 4524142946431297222532291 else (if b < 30 then 5873270635516891370749565 else 5783706925153158359588201))) else (if b < 34 then (if b < 32 then 4486607895824331304281913 else (if b < 33 then 3786928916457474756403157 else 5811087245185506292124703)) else (if b < 35 then 5124947853167334820027645 else (if b < 36 then 6602645972611934149902216 else 5273589844521698437495510)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4820053156902150347020915 else (if b < 39 then 3915726200579793019152286 else 5509511175195794738205646)) else (if b < 41 then 4112063828895220887354288 else (if b < 42 then 7462756391447510530934479 else 4870833635868147917409483))) else (if b < 46 then (if b < 44 then 6081185489004312539100239 else (if b < 45 then 4263705252600818529292398 else 6146679182594612364599806)) else (if b < 48 then (if b < 47 then 5616657474731770935524841 else 5663424415284144124450107) else (if b < 49 then 6447364671045543572200921 else 5445264842751933149279153))))))

theorem alpha_row_140 : alphaRow 140 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 140 380000000000000000000000000 alphaValues140
  · intro b
    fin_cases b
    · exact alpha_part_140_0
    · exact alpha_part_140_1
    · exact alpha_part_140_2
    · exact alpha_part_140_3
    · exact alpha_part_140_4
    · exact alpha_part_140_5
    · exact alpha_part_140_6
    · exact alpha_part_140_7
    · exact alpha_part_140_8
    · exact alpha_part_140_9
    · exact alpha_part_140_10
    · exact alpha_part_140_11
    · exact alpha_part_140_12
    · exact alpha_part_140_13
    · exact alpha_part_140_14
    · exact alpha_part_140_15
    · exact alpha_part_140_16
    · exact alpha_part_140_17
    · exact alpha_part_140_18
    · exact alpha_part_140_19
    · exact alpha_part_140_20
    · exact alpha_part_140_21
    · exact alpha_part_140_22
    · exact alpha_part_140_23
    · exact alpha_part_140_24
    · exact alpha_part_140_25
    · exact alpha_part_140_26
    · exact alpha_part_140_27
    · exact alpha_part_140_28
    · exact alpha_part_140_29
    · exact alpha_part_140_30
    · exact alpha_part_140_31
    · exact alpha_part_140_32
    · exact alpha_part_140_33
    · exact alpha_part_140_34
    · exact alpha_part_140_35
    · exact alpha_part_140_36
    · exact alpha_part_140_37
    · exact alpha_part_140_38
    · exact alpha_part_140_39
    · exact alpha_part_140_40
    · exact alpha_part_140_41
    · exact alpha_part_140_42
    · exact alpha_part_140_43
    · exact alpha_part_140_44
    · exact alpha_part_140_45
    · exact alpha_part_140_46
    · exact alpha_part_140_47
    · exact alpha_part_140_48
    · exact alpha_part_140_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
