module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized430 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175961470267079325548518918 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_430 (col : Nat) : specialized430 col = jrNat 430 col := by
  rfl

def alphaSpecial430 (b : Nat) : Nat :=
  sumNat (fun j => (specialized430 (20*b+j) - if 430 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_430 (b : Nat) : alphaPart 430 b = alphaSpecial430 b := by
  unfold alphaPart alphaSpecial430
  simp only [specialized_correct_430]

theorem alpha_part_430_0 : alphaPart 430 0 = 6482570083531280298975193 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_1 : alphaPart 430 1 = 4944343225757756813581008 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_2 : alphaPart 430 2 = 5112743427924350715469796 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_3 : alphaPart 430 3 = 5619528702355503173803014 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_4 : alphaPart 430 4 = 5271879281134633043591579 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_5 : alphaPart 430 5 = 6186489758039683479787991 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_6 : alphaPart 430 6 = 5517562303216718778796956 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_7 : alphaPart 430 7 = 4391665842261133879728912 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_8 : alphaPart 430 8 = 5301593989468450552392478 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_9 : alphaPart 430 9 = 7256720659420565278095742 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_10 : alphaPart 430 10 = 5252552585722901312314010 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_11 : alphaPart 430 11 = 5631559116517006900289546 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_12 : alphaPart 430 12 = 6370738413330360413136658 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_13 : alphaPart 430 13 = 6109843948258918996566311 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_14 : alphaPart 430 14 = 6446378998004969232004713 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_15 : alphaPart 430 15 = 5546611926938581640344035 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_16 : alphaPart 430 16 = 5651123903958001748959571 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_17 : alphaPart 430 17 = 5206365640438045019155591 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_18 : alphaPart 430 18 = 6847947785797198803370033 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_19 : alphaPart 430 19 = 6564877403163096302633446 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_20 : alphaPart 430 20 = 3848793839884305626154806 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_21 : alphaPart 430 21 = 4131215629822153734620197 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_22 : alphaPart 430 22 = 5620347335325474368308037 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_23 : alphaPart 430 23 = 7437010678379241919724276 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_24 : alphaPart 430 24 = 5737698148196387659419733 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_25 : alphaPart 430 25 = 7160392962990827693189689 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_26 : alphaPart 430 26 = 5401850581349967093843654 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_27 : alphaPart 430 27 = 7180441381033450444444051 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_28 : alphaPart 430 28 = 5706410915731814007536435 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_29 : alphaPart 430 29 = 5594740495602810875477025 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_30 : alphaPart 430 30 = 7008987088120940159055050 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_31 : alphaPart 430 31 = 4713442320882931179283212 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_32 : alphaPart 430 32 = 7945476236723374052837623 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_33 : alphaPart 430 33 = 5128860690319399900688723 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_34 : alphaPart 430 34 = 5281574630915068455018061 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_35 : alphaPart 430 35 = 5245694235150808482553263 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_36 : alphaPart 430 36 = 5519553630207443039754892 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_37 : alphaPart 430 37 = 5458263100128424374983938 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_38 : alphaPart 430 38 = 6041472120685631014185985 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_39 : alphaPart 430 39 = 7094066680202557889261178 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_40 : alphaPart 430 40 = 7125224511753169470088910 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_41 : alphaPart 430 41 = 4726260870408584906266836 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_42 : alphaPart 430 42 = 5198290950815934037407454 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_43 : alphaPart 430 43 = 6561588298275846333417671 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_44 : alphaPart 430 44 = 5159428708062342849014220 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_45 : alphaPart 430 45 = 5940307640147718147795004 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_46 : alphaPart 430 46 = 5879849921748130392867132 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_47 : alphaPart 430 47 = 3933668897917938466128463 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_48 : alphaPart 430 48 = 7767353240664080164783346 := by
  rw [alpha_special_eq_430]
  decide +kernel
theorem alpha_part_430_49 : alphaPart 430 49 = 6528211624261302965287498 := by
  rw [alpha_special_eq_430]
  decide +kernel

def alphaValues430 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6482570083531280298975193 else (if b < 2 then 4944343225757756813581008 else 5112743427924350715469796)) else (if b < 4 then 5619528702355503173803014 else (if b < 5 then 5271879281134633043591579 else 6186489758039683479787991))) else (if b < 9 then (if b < 7 then 5517562303216718778796956 else (if b < 8 then 4391665842261133879728912 else 5301593989468450552392478)) else (if b < 10 then 7256720659420565278095742 else (if b < 11 then 5252552585722901312314010 else 5631559116517006900289546)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6370738413330360413136658 else (if b < 14 then 6109843948258918996566311 else 6446378998004969232004713)) else (if b < 16 then 5546611926938581640344035 else (if b < 17 then 5651123903958001748959571 else 5206365640438045019155591))) else (if b < 21 then (if b < 19 then 6847947785797198803370033 else (if b < 20 then 6564877403163096302633446 else 3848793839884305626154806)) else (if b < 23 then (if b < 22 then 4131215629822153734620197 else 5620347335325474368308037) else (if b < 24 then 7437010678379241919724276 else 5737698148196387659419733))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7160392962990827693189689 else (if b < 27 then 5401850581349967093843654 else 7180441381033450444444051)) else (if b < 29 then 5706410915731814007536435 else (if b < 30 then 5594740495602810875477025 else 7008987088120940159055050))) else (if b < 34 then (if b < 32 then 4713442320882931179283212 else (if b < 33 then 7945476236723374052837623 else 5128860690319399900688723)) else (if b < 35 then 5281574630915068455018061 else (if b < 36 then 5245694235150808482553263 else 5519553630207443039754892)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5458263100128424374983938 else (if b < 39 then 6041472120685631014185985 else 7094066680202557889261178)) else (if b < 41 then 7125224511753169470088910 else (if b < 42 then 4726260870408584906266836 else 5198290950815934037407454))) else (if b < 46 then (if b < 44 then 6561588298275846333417671 else (if b < 45 then 5159428708062342849014220 else 5940307640147718147795004)) else (if b < 48 then (if b < 47 then 5879849921748130392867132 else 3933668897917938466128463) else (if b < 49 then 7767353240664080164783346 else 6528211624261302965287498))))))

theorem alpha_row_430 : alphaRow 430 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 430 380000000000000000000000000 alphaValues430
  · intro b
    fin_cases b
    · exact alpha_part_430_0
    · exact alpha_part_430_1
    · exact alpha_part_430_2
    · exact alpha_part_430_3
    · exact alpha_part_430_4
    · exact alpha_part_430_5
    · exact alpha_part_430_6
    · exact alpha_part_430_7
    · exact alpha_part_430_8
    · exact alpha_part_430_9
    · exact alpha_part_430_10
    · exact alpha_part_430_11
    · exact alpha_part_430_12
    · exact alpha_part_430_13
    · exact alpha_part_430_14
    · exact alpha_part_430_15
    · exact alpha_part_430_16
    · exact alpha_part_430_17
    · exact alpha_part_430_18
    · exact alpha_part_430_19
    · exact alpha_part_430_20
    · exact alpha_part_430_21
    · exact alpha_part_430_22
    · exact alpha_part_430_23
    · exact alpha_part_430_24
    · exact alpha_part_430_25
    · exact alpha_part_430_26
    · exact alpha_part_430_27
    · exact alpha_part_430_28
    · exact alpha_part_430_29
    · exact alpha_part_430_30
    · exact alpha_part_430_31
    · exact alpha_part_430_32
    · exact alpha_part_430_33
    · exact alpha_part_430_34
    · exact alpha_part_430_35
    · exact alpha_part_430_36
    · exact alpha_part_430_37
    · exact alpha_part_430_38
    · exact alpha_part_430_39
    · exact alpha_part_430_40
    · exact alpha_part_430_41
    · exact alpha_part_430_42
    · exact alpha_part_430_43
    · exact alpha_part_430_44
    · exact alpha_part_430_45
    · exact alpha_part_430_46
    · exact alpha_part_430_47
    · exact alpha_part_430_48
    · exact alpha_part_430_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
