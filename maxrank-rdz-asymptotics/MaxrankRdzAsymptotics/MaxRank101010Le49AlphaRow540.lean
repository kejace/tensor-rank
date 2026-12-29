module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized540 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176313858029738907317503233 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_540 (col : Nat) : specialized540 col = jrNat 540 col := by
  rfl

def alphaSpecial540 (b : Nat) : Nat :=
  sumNat (fun j => (specialized540 (20*b+j) - if 540 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_540 (b : Nat) : alphaPart 540 b = alphaSpecial540 b := by
  unfold alphaPart alphaSpecial540
  simp only [specialized_correct_540]

theorem alpha_part_540_0 : alphaPart 540 0 = 5516383801170443023225937 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_1 : alphaPart 540 1 = 6281069977930199083534768 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_2 : alphaPart 540 2 = 4648025000631501659683551 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_3 : alphaPart 540 3 = 4999242993769932434379762 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_4 : alphaPart 540 4 = 4789721853582634190689237 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_5 : alphaPart 540 5 = 5040578368515134718539389 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_6 : alphaPart 540 6 = 4603790061575341088866601 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_7 : alphaPart 540 7 = 5950839958307304849820420 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_8 : alphaPart 540 8 = 4545310237477259745085909 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_9 : alphaPart 540 9 = 4556824587942242489952816 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_10 : alphaPart 540 10 = 5153624866313035714741928 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_11 : alphaPart 540 11 = 4835126400532811271016589 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_12 : alphaPart 540 12 = 5604668388266926181327829 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_13 : alphaPart 540 13 = 4640495764232561192095798 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_14 : alphaPart 540 14 = 3985126707893304543080918 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_15 : alphaPart 540 15 = 4053365463297307219468442 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_16 : alphaPart 540 16 = 5954970488687825265433990 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_17 : alphaPart 540 17 = 6064868769323609918108082 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_18 : alphaPart 540 18 = 6487999480943974521693436 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_19 : alphaPart 540 19 = 5069385451450548028382790 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_20 : alphaPart 540 20 = 5700802933977865630970738 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_21 : alphaPart 540 21 = 4814183900762321732337593 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_22 : alphaPart 540 22 = 6818901106669802784131002 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_23 : alphaPart 540 23 = 5299492686392812942425248 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_24 : alphaPart 540 24 = 4931126783541853210151217 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_25 : alphaPart 540 25 = 4169724810011376409012939 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_26 : alphaPart 540 26 = 4772789541557150023391779 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_27 : alphaPart 540 27 = 4151390961602989800722913 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_28 : alphaPart 540 28 = 5304259924402778387979589 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_29 : alphaPart 540 29 = 5068092989812224227225323 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_30 : alphaPart 540 30 = 5345572656280204759235759 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_31 : alphaPart 540 31 = 5172970304309995610623599 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_32 : alphaPart 540 32 = 5130785706401037768763214 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_33 : alphaPart 540 33 = 5181502902214831130890427 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_34 : alphaPart 540 34 = 4885253598558514762462230 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_35 : alphaPart 540 35 = 4590324468110860633932243 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_36 : alphaPart 540 36 = 5526622698191078083404853 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_37 : alphaPart 540 37 = 5010497617705667724926855 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_38 : alphaPart 540 38 = 4966943740122721125904944 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_39 : alphaPart 540 39 = 5016844729504567233463759 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_40 : alphaPart 540 40 = 4090224106345244067502411 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_41 : alphaPart 540 41 = 4584166605271728197621912 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_42 : alphaPart 540 42 = 5109473802128117659537962 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_43 : alphaPart 540 43 = 5683727889614783970728223 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_44 : alphaPart 540 44 = 5184866061080948103857571 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_45 : alphaPart 540 45 = 6279096653030021405876467 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_46 : alphaPart 540 46 = 5571588348846307054784994 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_47 : alphaPart 540 47 = 4778757972193715245341431 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_48 : alphaPart 540 48 = 5440177828556516172007281 := by
  rw [alpha_special_eq_540]
  decide +kernel
theorem alpha_part_540_49 : alphaPart 540 49 = 4835485003392338236918852 := by
  rw [alpha_special_eq_540]
  decide +kernel

def alphaValues540 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5516383801170443023225937 else (if b < 2 then 6281069977930199083534768 else 4648025000631501659683551)) else (if b < 4 then 4999242993769932434379762 else (if b < 5 then 4789721853582634190689237 else 5040578368515134718539389))) else (if b < 9 then (if b < 7 then 4603790061575341088866601 else (if b < 8 then 5950839958307304849820420 else 4545310237477259745085909)) else (if b < 10 then 4556824587942242489952816 else (if b < 11 then 5153624866313035714741928 else 4835126400532811271016589)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5604668388266926181327829 else (if b < 14 then 4640495764232561192095798 else 3985126707893304543080918)) else (if b < 16 then 4053365463297307219468442 else (if b < 17 then 5954970488687825265433990 else 6064868769323609918108082))) else (if b < 21 then (if b < 19 then 6487999480943974521693436 else (if b < 20 then 5069385451450548028382790 else 5700802933977865630970738)) else (if b < 23 then (if b < 22 then 4814183900762321732337593 else 6818901106669802784131002) else (if b < 24 then 5299492686392812942425248 else 4931126783541853210151217))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4169724810011376409012939 else (if b < 27 then 4772789541557150023391779 else 4151390961602989800722913)) else (if b < 29 then 5304259924402778387979589 else (if b < 30 then 5068092989812224227225323 else 5345572656280204759235759))) else (if b < 34 then (if b < 32 then 5172970304309995610623599 else (if b < 33 then 5130785706401037768763214 else 5181502902214831130890427)) else (if b < 35 then 4885253598558514762462230 else (if b < 36 then 4590324468110860633932243 else 5526622698191078083404853)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5010497617705667724926855 else (if b < 39 then 4966943740122721125904944 else 5016844729504567233463759)) else (if b < 41 then 4090224106345244067502411 else (if b < 42 then 4584166605271728197621912 else 5109473802128117659537962))) else (if b < 46 then (if b < 44 then 5683727889614783970728223 else (if b < 45 then 5184866061080948103857571 else 6279096653030021405876467)) else (if b < 48 then (if b < 47 then 5571588348846307054784994 else 4778757972193715245341431) else (if b < 49 then 5440177828556516172007281 else 4835485003392338236918852))))))

theorem alpha_row_540 : alphaRow 540 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 540 380000000000000000000000000 alphaValues540
  · intro b
    fin_cases b
    · exact alpha_part_540_0
    · exact alpha_part_540_1
    · exact alpha_part_540_2
    · exact alpha_part_540_3
    · exact alpha_part_540_4
    · exact alpha_part_540_5
    · exact alpha_part_540_6
    · exact alpha_part_540_7
    · exact alpha_part_540_8
    · exact alpha_part_540_9
    · exact alpha_part_540_10
    · exact alpha_part_540_11
    · exact alpha_part_540_12
    · exact alpha_part_540_13
    · exact alpha_part_540_14
    · exact alpha_part_540_15
    · exact alpha_part_540_16
    · exact alpha_part_540_17
    · exact alpha_part_540_18
    · exact alpha_part_540_19
    · exact alpha_part_540_20
    · exact alpha_part_540_21
    · exact alpha_part_540_22
    · exact alpha_part_540_23
    · exact alpha_part_540_24
    · exact alpha_part_540_25
    · exact alpha_part_540_26
    · exact alpha_part_540_27
    · exact alpha_part_540_28
    · exact alpha_part_540_29
    · exact alpha_part_540_30
    · exact alpha_part_540_31
    · exact alpha_part_540_32
    · exact alpha_part_540_33
    · exact alpha_part_540_34
    · exact alpha_part_540_35
    · exact alpha_part_540_36
    · exact alpha_part_540_37
    · exact alpha_part_540_38
    · exact alpha_part_540_39
    · exact alpha_part_540_40
    · exact alpha_part_540_41
    · exact alpha_part_540_42
    · exact alpha_part_540_43
    · exact alpha_part_540_44
    · exact alpha_part_540_45
    · exact alpha_part_540_46
    · exact alpha_part_540_47
    · exact alpha_part_540_48
    · exact alpha_part_540_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
