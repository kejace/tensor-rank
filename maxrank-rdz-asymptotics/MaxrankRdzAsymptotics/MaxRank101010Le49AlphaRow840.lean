module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized840 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1259284501682309966677752 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r980 col / rDen col % 65536))) + (1185974319580628015920306 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r990 col / rDen col % 65536))) + (1231891723978602520428283 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1000 col / rDen col % 65536))) + (1079411292175556163691270 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1010 col / rDen col % 65536))) + (1172460595531181815546273 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1020 col / rDen col % 65536))) + (1160008131213740018071581 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1030 col / rDen col % 65536))) + (1168122314842698552323034 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1040 col / rDen col % 65536))) + (1166379102322812750540200 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1050 col / rDen col % 65536))) + (1127952719168589456429976 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1060 col / rDen col % 65536))) + (1217984667390912165315712 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1070 col / rDen col % 65536))) + (1235105914316254024801138 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1080 col / rDen col % 65536))) + (1117669179641813609117806 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1090 col / rDen col % 65536))) + (1170932738104980492245061 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1100 col / rDen col % 65536))) + (1243934819493467563366762 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1110 col / rDen col % 65536))) + (1294409804041381148482126 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1120 col / rDen col % 65536))) + (1213955975922248888457796 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1130 col / rDen col % 65536))) + (1170768714337207549658920 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1140 col / rDen col % 65536))) + (1229567292656621236854782 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1150 col / rDen col % 65536))) + (1370697647775414397744258 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1160 col / rDen col % 65536))) + (1408707324171681958857676 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1170 col / rDen col % 65536))) + (1246527943562585753682706 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1180 col / rDen col % 65536))) + (1419541995872274242184703 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1190 col / rDen col % 65536))) + (1231798818366432198839099 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1200 col / rDen col % 65536))) + (1215736388094895039875528 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1210 col / rDen col % 65536))) + (1174349148464893721917168 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1220 col / rDen col % 65536))) + (1238812050736798155781294 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1230 col / rDen col % 65536))) + (1204985754764281486333432 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1240 col / rDen col % 65536))) + (1230764971180915960952167 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1250 col / rDen col % 65536))) + (1231825328487251568895811 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1260 col / rDen col % 65536))) + (1246864138407573200521262 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1270 col / rDen col % 65536))) + (1473516467735629947126180 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1280 col / rDen col % 65536))) + (1193576995418024234965502 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1290 col / rDen col % 65536))) + (1149486767768457878679448 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1300 col / rDen col % 65536))) + (1109932717932223723234598 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1310 col / rDen col % 65536))) + (1228805317642013594750963 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1320 col / rDen col % 65536))) + (1192238368439059303456614 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1330 col / rDen col % 65536))) + (1200728270382920001630464 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1340 col / rDen col % 65536))) + (990323434718587244769044 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1350 col / rDen col % 65536))) + (1267179713849761502914444 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1360 col / rDen col % 65536))) + (1193114738321950424075668 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1370 col / rDen col % 65536))) + (1200358668473567484938641 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1380 col / rDen col % 65536))) + (1214293590046387141240608 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1390 col / rDen col % 65536))) + (1447448420011293881440982 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1400 col / rDen col % 65536))) + (1196851136648446267834666 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1410 col / rDen col % 65536))) + (1151787044707763433980812 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1420 col / rDen col % 65536))) + (1206646697955742635765152 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1430 col / rDen col % 65536))) + (1243813685364545235186370 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1440 col / rDen col % 65536))) + (1198179208651684367622259 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1450 col / rDen col % 65536))) + (1207123910782941605477538 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177863900513113676521996723 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_840 (col : Nat) : specialized840 col = jrNat 840 col := by
  rfl

def alphaSpecial840 (b : Nat) : Nat :=
  sumNat (fun j => (specialized840 (20*b+j) - if 840 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_840 (b : Nat) : alphaPart 840 b = alphaSpecial840 b := by
  unfold alphaPart alphaSpecial840
  simp only [specialized_correct_840]

theorem alpha_part_840_0 : alphaPart 840 0 = 5642110118648535922785261 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_1 : alphaPart 840 1 = 5410328743697965430307814 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_2 : alphaPart 840 2 = 5054239169492455902761167 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_3 : alphaPart 840 3 = 3693868890586728098078464 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_4 : alphaPart 840 4 = 5229465513129256683775115 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_5 : alphaPart 840 5 = 4685324197404796494129251 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_6 : alphaPart 840 6 = 3853930488766742852282106 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_7 : alphaPart 840 7 = 3489511474001439714523046 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_8 : alphaPart 840 8 = 4246591236179551310511974 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_9 : alphaPart 840 9 = 3609286786657627238572723 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_10 : alphaPart 840 10 = 3883193758056740182667247 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_11 : alphaPart 840 11 = 4545954736406480911137304 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_12 : alphaPart 840 12 = 2472766329284734635595364 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_13 : alphaPart 840 13 = 4908447836436406079718253 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_14 : alphaPart 840 14 = 5242505897157048775516108 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_15 : alphaPart 840 15 = 4427374598280046392010556 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_16 : alphaPart 840 16 = 4831293520717088882858950 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_17 : alphaPart 840 17 = 4550005624864774025459197 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_18 : alphaPart 840 18 = 3561241722893826851130353 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_19 : alphaPart 840 19 = 5328988343129528782325988 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_20 : alphaPart 840 20 = 3936604332203339289553479 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_21 : alphaPart 840 21 = 4746198263990746598925977 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_22 : alphaPart 840 22 = 4505833502017844593720654 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_23 : alphaPart 840 23 = 4739732167322976716428482 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_24 : alphaPart 840 24 = 4913630981311807567310957 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_25 : alphaPart 840 25 = 4520513200122315579401901 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_26 : alphaPart 840 26 = 4644359823262373395324646 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_27 : alphaPart 840 27 = 3288154155464472535384041 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_28 : alphaPart 840 28 = 4042633646964517159636670 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_29 : alphaPart 840 29 = 3467564485055991749872072 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_30 : alphaPart 840 30 = 3348722584281135245088739 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_31 : alphaPart 840 31 = 6495939526344838534883261 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_32 : alphaPart 840 32 = 3599870821218993225188354 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_33 : alphaPart 840 33 = 3256160416218078487815922 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_34 : alphaPart 840 34 = 4668514309523652198788656 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_35 : alphaPart 840 35 = 4758654173071517575940556 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_36 : alphaPart 840 36 = 5349021488048593116653891 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_37 : alphaPart 840 37 = 4660170799148628093834493 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_38 : alphaPart 840 38 = 3505956595757694008906944 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_39 : alphaPart 840 39 = 3125515376411997757689093 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_40 : alphaPart 840 40 = 6625682490275373130229099 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_41 : alphaPart 840 41 = 4091844431751423363312636 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_42 : alphaPart 840 42 = 3596679022238776433019149 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_43 : alphaPart 840 43 = 4139996536286085780739074 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_44 : alphaPart 840 44 = 4295606881343444788559454 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_45 : alphaPart 840 45 = 2989880469386340646045446 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_46 : alphaPart 840 46 = 4630371227591269955260647 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_47 : alphaPart 840 47 = 4007052804527323345124558 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_48 : alphaPart 840 48 = 5551080550391403678907580 := by
  rw [alpha_special_eq_840]
  decide +kernel
theorem alpha_part_840_49 : alphaPart 840 49 = 4340595856148882228576860 := by
  rw [alpha_special_eq_840]
  decide +kernel

def alphaValues840 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5642110118648535922785261 else (if b < 2 then 5410328743697965430307814 else 5054239169492455902761167)) else (if b < 4 then 3693868890586728098078464 else (if b < 5 then 5229465513129256683775115 else 4685324197404796494129251))) else (if b < 9 then (if b < 7 then 3853930488766742852282106 else (if b < 8 then 3489511474001439714523046 else 4246591236179551310511974)) else (if b < 10 then 3609286786657627238572723 else (if b < 11 then 3883193758056740182667247 else 4545954736406480911137304)))) else (if b < 18 then (if b < 15 then (if b < 13 then 2472766329284734635595364 else (if b < 14 then 4908447836436406079718253 else 5242505897157048775516108)) else (if b < 16 then 4427374598280046392010556 else (if b < 17 then 4831293520717088882858950 else 4550005624864774025459197))) else (if b < 21 then (if b < 19 then 3561241722893826851130353 else (if b < 20 then 5328988343129528782325988 else 3936604332203339289553479)) else (if b < 23 then (if b < 22 then 4746198263990746598925977 else 4505833502017844593720654) else (if b < 24 then 4739732167322976716428482 else 4913630981311807567310957))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4520513200122315579401901 else (if b < 27 then 4644359823262373395324646 else 3288154155464472535384041)) else (if b < 29 then 4042633646964517159636670 else (if b < 30 then 3467564485055991749872072 else 3348722584281135245088739))) else (if b < 34 then (if b < 32 then 6495939526344838534883261 else (if b < 33 then 3599870821218993225188354 else 3256160416218078487815922)) else (if b < 35 then 4668514309523652198788656 else (if b < 36 then 4758654173071517575940556 else 5349021488048593116653891)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4660170799148628093834493 else (if b < 39 then 3505956595757694008906944 else 3125515376411997757689093)) else (if b < 41 then 6625682490275373130229099 else (if b < 42 then 4091844431751423363312636 else 3596679022238776433019149))) else (if b < 46 then (if b < 44 then 4139996536286085780739074 else (if b < 45 then 4295606881343444788559454 else 2989880469386340646045446)) else (if b < 48 then (if b < 47 then 4630371227591269955260647 else 4007052804527323345124558) else (if b < 49 then 5551080550391403678907580 else 4340595856148882228576860))))))

theorem alpha_row_840 : alphaRow 840 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 840 380000000000000000000000000 alphaValues840
  · intro b
    fin_cases b
    · exact alpha_part_840_0
    · exact alpha_part_840_1
    · exact alpha_part_840_2
    · exact alpha_part_840_3
    · exact alpha_part_840_4
    · exact alpha_part_840_5
    · exact alpha_part_840_6
    · exact alpha_part_840_7
    · exact alpha_part_840_8
    · exact alpha_part_840_9
    · exact alpha_part_840_10
    · exact alpha_part_840_11
    · exact alpha_part_840_12
    · exact alpha_part_840_13
    · exact alpha_part_840_14
    · exact alpha_part_840_15
    · exact alpha_part_840_16
    · exact alpha_part_840_17
    · exact alpha_part_840_18
    · exact alpha_part_840_19
    · exact alpha_part_840_20
    · exact alpha_part_840_21
    · exact alpha_part_840_22
    · exact alpha_part_840_23
    · exact alpha_part_840_24
    · exact alpha_part_840_25
    · exact alpha_part_840_26
    · exact alpha_part_840_27
    · exact alpha_part_840_28
    · exact alpha_part_840_29
    · exact alpha_part_840_30
    · exact alpha_part_840_31
    · exact alpha_part_840_32
    · exact alpha_part_840_33
    · exact alpha_part_840_34
    · exact alpha_part_840_35
    · exact alpha_part_840_36
    · exact alpha_part_840_37
    · exact alpha_part_840_38
    · exact alpha_part_840_39
    · exact alpha_part_840_40
    · exact alpha_part_840_41
    · exact alpha_part_840_42
    · exact alpha_part_840_43
    · exact alpha_part_840_44
    · exact alpha_part_840_45
    · exact alpha_part_840_46
    · exact alpha_part_840_47
    · exact alpha_part_840_48
    · exact alpha_part_840_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
