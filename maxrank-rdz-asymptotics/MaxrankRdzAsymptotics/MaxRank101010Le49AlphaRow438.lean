module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized438 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176879928883922649663498611 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_438 (col : Nat) : specialized438 col = jrNat 438 col := by
  rfl

def alphaSpecial438 (b : Nat) : Nat :=
  sumNat (fun j => (specialized438 (20*b+j) - if 438 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_438 (b : Nat) : alphaPart 438 b = alphaSpecial438 b := by
  unfold alphaPart alphaSpecial438
  simp only [specialized_correct_438]

theorem alpha_part_438_0 : alphaPart 438 0 = 3877102517896421175322041 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_1 : alphaPart 438 1 = 4979499289466907138595301 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_2 : alphaPart 438 2 = 5187157421164837395770388 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_3 : alphaPart 438 3 = 5277422420033376850759028 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_4 : alphaPart 438 4 = 5532504589125993804525367 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_5 : alphaPart 438 5 = 6228939520313690614622769 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_6 : alphaPart 438 6 = 5487909078513508907848275 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_7 : alphaPart 438 7 = 4557694538550554718289065 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_8 : alphaPart 438 8 = 5464634156690826486836921 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_9 : alphaPart 438 9 = 5708565711753804134458228 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_10 : alphaPart 438 10 = 4585860920048938236193302 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_11 : alphaPart 438 11 = 4194250314456739520019804 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_12 : alphaPart 438 12 = 6093333326316432795329979 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_13 : alphaPart 438 13 = 4497502478978465993807455 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_14 : alphaPart 438 14 = 5207671723553718461895375 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_15 : alphaPart 438 15 = 6059299835082476898410926 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_16 : alphaPart 438 16 = 5169609008645307258936490 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_17 : alphaPart 438 17 = 3334350575151999372252079 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_18 : alphaPart 438 18 = 7676250095206269541314053 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_19 : alphaPart 438 19 = 5808334732989222613035797 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_20 : alphaPart 438 20 = 4870795445966873580845393 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_21 : alphaPart 438 21 = 6942359688941516722222412 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_22 : alphaPart 438 22 = 4276688742010185700394546 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_23 : alphaPart 438 23 = 5092659944359880748907409 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_24 : alphaPart 438 24 = 5757558345325497641135016 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_25 : alphaPart 438 25 = 4820026374575015830931221 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_26 : alphaPart 438 26 = 4312525149158355591590832 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_27 : alphaPart 438 27 = 4298265177627583725860200 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_28 : alphaPart 438 28 = 5330784534538074434865526 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_29 : alphaPart 438 29 = 6106590677149517110632074 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_30 : alphaPart 438 30 = 6675399819091056713047520 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_31 : alphaPart 438 31 = 6086031633071776678325100 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_32 : alphaPart 438 32 = 4222581654996896119138393 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_33 : alphaPart 438 33 = 3639951432279099051353757 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_34 : alphaPart 438 34 = 4998956464597779852673634 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_35 : alphaPart 438 35 = 5392251196210897203410554 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_36 : alphaPart 438 36 = 3238042391404221005650890 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_37 : alphaPart 438 37 = 5597981939426184188987978 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_38 : alphaPart 438 38 = 5259946928672613354957055 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_39 : alphaPart 438 39 = 5195120036843106220675248 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_40 : alphaPart 438 40 = 4378112142225979520449568 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_41 : alphaPart 438 41 = 5407256940809023027015367 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_42 : alphaPart 438 42 = 5375823269604578248394970 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_43 : alphaPart 438 43 = 5106378722617800915873830 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_44 : alphaPart 438 44 = 4582952363186045040636423 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_45 : alphaPart 438 45 = 4482478087285857553799408 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_46 : alphaPart 438 46 = 5346920444744366964247582 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_47 : alphaPart 438 47 = 6559876096937595467951527 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_48 : alphaPart 438 48 = 4946410812520452859023504 := by
  rw [alpha_special_eq_438]
  decide +kernel
theorem alpha_part_438_49 : alphaPart 438 49 = 5670985309297942399133401 := by
  rw [alpha_special_eq_438]
  decide +kernel

def alphaValues438 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3877102517896421175322041 else (if b < 2 then 4979499289466907138595301 else 5187157421164837395770388)) else (if b < 4 then 5277422420033376850759028 else (if b < 5 then 5532504589125993804525367 else 6228939520313690614622769))) else (if b < 9 then (if b < 7 then 5487909078513508907848275 else (if b < 8 then 4557694538550554718289065 else 5464634156690826486836921)) else (if b < 10 then 5708565711753804134458228 else (if b < 11 then 4585860920048938236193302 else 4194250314456739520019804)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6093333326316432795329979 else (if b < 14 then 4497502478978465993807455 else 5207671723553718461895375)) else (if b < 16 then 6059299835082476898410926 else (if b < 17 then 5169609008645307258936490 else 3334350575151999372252079))) else (if b < 21 then (if b < 19 then 7676250095206269541314053 else (if b < 20 then 5808334732989222613035797 else 4870795445966873580845393)) else (if b < 23 then (if b < 22 then 6942359688941516722222412 else 4276688742010185700394546) else (if b < 24 then 5092659944359880748907409 else 5757558345325497641135016))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4820026374575015830931221 else (if b < 27 then 4312525149158355591590832 else 4298265177627583725860200)) else (if b < 29 then 5330784534538074434865526 else (if b < 30 then 6106590677149517110632074 else 6675399819091056713047520))) else (if b < 34 then (if b < 32 then 6086031633071776678325100 else (if b < 33 then 4222581654996896119138393 else 3639951432279099051353757)) else (if b < 35 then 4998956464597779852673634 else (if b < 36 then 5392251196210897203410554 else 3238042391404221005650890)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5597981939426184188987978 else (if b < 39 then 5259946928672613354957055 else 5195120036843106220675248)) else (if b < 41 then 4378112142225979520449568 else (if b < 42 then 5407256940809023027015367 else 5375823269604578248394970))) else (if b < 46 then (if b < 44 then 5106378722617800915873830 else (if b < 45 then 4582952363186045040636423 else 4482478087285857553799408)) else (if b < 48 then (if b < 47 then 5346920444744366964247582 else 6559876096937595467951527) else (if b < 49 then 4946410812520452859023504 else 5670985309297942399133401))))))

theorem alpha_row_438 : alphaRow 438 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 438 380000000000000000000000000 alphaValues438
  · intro b
    fin_cases b
    · exact alpha_part_438_0
    · exact alpha_part_438_1
    · exact alpha_part_438_2
    · exact alpha_part_438_3
    · exact alpha_part_438_4
    · exact alpha_part_438_5
    · exact alpha_part_438_6
    · exact alpha_part_438_7
    · exact alpha_part_438_8
    · exact alpha_part_438_9
    · exact alpha_part_438_10
    · exact alpha_part_438_11
    · exact alpha_part_438_12
    · exact alpha_part_438_13
    · exact alpha_part_438_14
    · exact alpha_part_438_15
    · exact alpha_part_438_16
    · exact alpha_part_438_17
    · exact alpha_part_438_18
    · exact alpha_part_438_19
    · exact alpha_part_438_20
    · exact alpha_part_438_21
    · exact alpha_part_438_22
    · exact alpha_part_438_23
    · exact alpha_part_438_24
    · exact alpha_part_438_25
    · exact alpha_part_438_26
    · exact alpha_part_438_27
    · exact alpha_part_438_28
    · exact alpha_part_438_29
    · exact alpha_part_438_30
    · exact alpha_part_438_31
    · exact alpha_part_438_32
    · exact alpha_part_438_33
    · exact alpha_part_438_34
    · exact alpha_part_438_35
    · exact alpha_part_438_36
    · exact alpha_part_438_37
    · exact alpha_part_438_38
    · exact alpha_part_438_39
    · exact alpha_part_438_40
    · exact alpha_part_438_41
    · exact alpha_part_438_42
    · exact alpha_part_438_43
    · exact alpha_part_438_44
    · exact alpha_part_438_45
    · exact alpha_part_438_46
    · exact alpha_part_438_47
    · exact alpha_part_438_48
    · exact alpha_part_438_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
