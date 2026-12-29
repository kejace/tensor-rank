module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized48 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176678676056068195398380972 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_48 (col : Nat) : specialized48 col = jrNat 48 col := by
  rfl

def alphaSpecial48 (b : Nat) : Nat :=
  sumNat (fun j => (specialized48 (20*b+j) - if 48 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_48 (b : Nat) : alphaPart 48 b = alphaSpecial48 b := by
  unfold alphaPart alphaSpecial48
  simp only [specialized_correct_48]

theorem alpha_part_48_0 : alphaPart 48 0 = 6744350694545308793613507 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_1 : alphaPart 48 1 = 5539531113796309822085336 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_2 : alphaPart 48 2 = 6125361628960817812984870 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_3 : alphaPart 48 3 = 6330537840233833793159518 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_4 : alphaPart 48 4 = 4874439064455619488489680 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_5 : alphaPart 48 5 = 7182300801383621053826413 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_6 : alphaPart 48 6 = 6930160947084460852685377 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_7 : alphaPart 48 7 = 6049128255302967298485470 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_8 : alphaPart 48 8 = 6618031586273526483795822 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_9 : alphaPart 48 9 = 7598738387643029332503598 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_10 : alphaPart 48 10 = 7205129536997529265314493 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_11 : alphaPart 48 11 = 8504643084599625209010766 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_12 : alphaPart 48 12 = 6069033063191301223309463 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_13 : alphaPart 48 13 = 4718092798792886974377776 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_14 : alphaPart 48 14 = 5502975290875543696371349 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_15 : alphaPart 48 15 = 7203629796120369371967584 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_16 : alphaPart 48 16 = 6307411070032019128432031 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_17 : alphaPart 48 17 = 5461612798605315249504958 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_18 : alphaPart 48 18 = 6533041449310427564342833 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_19 : alphaPart 48 19 = 6094377377652410929784013 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_20 : alphaPart 48 20 = 5437980380796902624214754 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_21 : alphaPart 48 21 = 4629668260322047945468588 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_22 : alphaPart 48 22 = 6483830847081571346860974 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_23 : alphaPart 48 23 = 6403576499201817052671904 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_24 : alphaPart 48 24 = 7648847466556258478285317 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_25 : alphaPart 48 25 = 6146338846546348190414160 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_26 : alphaPart 48 26 = 6570248025570620776761244 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_27 : alphaPart 48 27 = 5676038412645562033687769 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_28 : alphaPart 48 28 = 3353273668552083521814344 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_29 : alphaPart 48 29 = 6956945978575792115215902 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_30 : alphaPart 48 30 = 7553402891993711135811253 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_31 : alphaPart 48 31 = 3500724191516511452849094 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_32 : alphaPart 48 32 = 5902005184387267580487743 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_33 : alphaPart 48 33 = 5810464986454273950969486 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_34 : alphaPart 48 34 = 6719056976742394062852497 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_35 : alphaPart 48 35 = 4815607918890291208317844 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_36 : alphaPart 48 36 = 5076951470091437757457553 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_37 : alphaPart 48 37 = 4861006976991740255135085 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_38 : alphaPart 48 38 = 5245124092618885410157032 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_39 : alphaPart 48 39 = 6327888960716165465857903 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_40 : alphaPart 48 40 = 6338883789762140712956680 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_41 : alphaPart 48 41 = 5241589409779210531980060 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_42 : alphaPart 48 42 = 5221251759231865372585471 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_43 : alphaPart 48 43 = 7596929265195294496538549 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_44 : alphaPart 48 44 = 6215688486900065655292537 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_45 : alphaPart 48 45 = 6848002640127770761083285 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_46 : alphaPart 48 46 = 4585013190420522554362733 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_47 : alphaPart 48 47 = 6970206111268305727427267 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_48 : alphaPart 48 48 = 5472265415720547088099042 := by
  rw [alpha_special_eq_48]
  decide +kernel
theorem alpha_part_48_49 : alphaPart 48 49 = 6153404325387374805219793 := by
  rw [alpha_special_eq_48]
  decide +kernel

def alphaValues48 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6744350694545308793613507 else (if b < 2 then 5539531113796309822085336 else 6125361628960817812984870)) else (if b < 4 then 6330537840233833793159518 else (if b < 5 then 4874439064455619488489680 else 7182300801383621053826413))) else (if b < 9 then (if b < 7 then 6930160947084460852685377 else (if b < 8 then 6049128255302967298485470 else 6618031586273526483795822)) else (if b < 10 then 7598738387643029332503598 else (if b < 11 then 7205129536997529265314493 else 8504643084599625209010766)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6069033063191301223309463 else (if b < 14 then 4718092798792886974377776 else 5502975290875543696371349)) else (if b < 16 then 7203629796120369371967584 else (if b < 17 then 6307411070032019128432031 else 5461612798605315249504958))) else (if b < 21 then (if b < 19 then 6533041449310427564342833 else (if b < 20 then 6094377377652410929784013 else 5437980380796902624214754)) else (if b < 23 then (if b < 22 then 4629668260322047945468588 else 6483830847081571346860974) else (if b < 24 then 6403576499201817052671904 else 7648847466556258478285317))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6146338846546348190414160 else (if b < 27 then 6570248025570620776761244 else 5676038412645562033687769)) else (if b < 29 then 3353273668552083521814344 else (if b < 30 then 6956945978575792115215902 else 7553402891993711135811253))) else (if b < 34 then (if b < 32 then 3500724191516511452849094 else (if b < 33 then 5902005184387267580487743 else 5810464986454273950969486)) else (if b < 35 then 6719056976742394062852497 else (if b < 36 then 4815607918890291208317844 else 5076951470091437757457553)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4861006976991740255135085 else (if b < 39 then 5245124092618885410157032 else 6327888960716165465857903)) else (if b < 41 then 6338883789762140712956680 else (if b < 42 then 5241589409779210531980060 else 5221251759231865372585471))) else (if b < 46 then (if b < 44 then 7596929265195294496538549 else (if b < 45 then 6215688486900065655292537 else 6848002640127770761083285)) else (if b < 48 then (if b < 47 then 4585013190420522554362733 else 6970206111268305727427267) else (if b < 49 then 5472265415720547088099042 else 6153404325387374805219793))))))

theorem alpha_row_48 : alphaRow 48 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 48 380000000000000000000000000 alphaValues48
  · intro b
    fin_cases b
    · exact alpha_part_48_0
    · exact alpha_part_48_1
    · exact alpha_part_48_2
    · exact alpha_part_48_3
    · exact alpha_part_48_4
    · exact alpha_part_48_5
    · exact alpha_part_48_6
    · exact alpha_part_48_7
    · exact alpha_part_48_8
    · exact alpha_part_48_9
    · exact alpha_part_48_10
    · exact alpha_part_48_11
    · exact alpha_part_48_12
    · exact alpha_part_48_13
    · exact alpha_part_48_14
    · exact alpha_part_48_15
    · exact alpha_part_48_16
    · exact alpha_part_48_17
    · exact alpha_part_48_18
    · exact alpha_part_48_19
    · exact alpha_part_48_20
    · exact alpha_part_48_21
    · exact alpha_part_48_22
    · exact alpha_part_48_23
    · exact alpha_part_48_24
    · exact alpha_part_48_25
    · exact alpha_part_48_26
    · exact alpha_part_48_27
    · exact alpha_part_48_28
    · exact alpha_part_48_29
    · exact alpha_part_48_30
    · exact alpha_part_48_31
    · exact alpha_part_48_32
    · exact alpha_part_48_33
    · exact alpha_part_48_34
    · exact alpha_part_48_35
    · exact alpha_part_48_36
    · exact alpha_part_48_37
    · exact alpha_part_48_38
    · exact alpha_part_48_39
    · exact alpha_part_48_40
    · exact alpha_part_48_41
    · exact alpha_part_48_42
    · exact alpha_part_48_43
    · exact alpha_part_48_44
    · exact alpha_part_48_45
    · exact alpha_part_48_46
    · exact alpha_part_48_47
    · exact alpha_part_48_48
    · exact alpha_part_48_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
