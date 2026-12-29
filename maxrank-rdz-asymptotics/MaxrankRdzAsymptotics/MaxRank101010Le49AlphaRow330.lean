module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized330 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177048639268565986242992249 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_330 (col : Nat) : specialized330 col = jrNat 330 col := by
  rfl

def alphaSpecial330 (b : Nat) : Nat :=
  sumNat (fun j => (specialized330 (20*b+j) - if 330 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_330 (b : Nat) : alphaPart 330 b = alphaSpecial330 b := by
  unfold alphaPart alphaSpecial330
  simp only [specialized_correct_330]

theorem alpha_part_330_0 : alphaPart 330 0 = 3988582456310976246445958 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_1 : alphaPart 330 1 = 4579997951796628789346901 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_2 : alphaPart 330 2 = 3820626096439838843515756 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_3 : alphaPart 330 3 = 4490770836641471058206979 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_4 : alphaPart 330 4 = 4360621404698217035452475 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_5 : alphaPart 330 5 = 3827662673294849877551466 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_6 : alphaPart 330 6 = 4150011688551946576048528 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_7 : alphaPart 330 7 = 5814239258405590277869931 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_8 : alphaPart 330 8 = 3350197726251999588947027 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_9 : alphaPart 330 9 = 3944115525731929912335400 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_10 : alphaPart 330 10 = 6179985284241480346487849 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_11 : alphaPart 330 11 = 4492587609429759310962875 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_12 : alphaPart 330 12 = 3823615683531767515261284 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_13 : alphaPart 330 13 = 3854128685160343523328490 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_14 : alphaPart 330 14 = 5215542986410683130180914 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_15 : alphaPart 330 15 = 4580619846968515005470747 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_16 : alphaPart 330 16 = 3939893683280080551004083 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_17 : alphaPart 330 17 = 4454959186417819769836544 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_18 : alphaPart 330 18 = 4946879906267967367571833 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_19 : alphaPart 330 19 = 4399016256036545233030287 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_20 : alphaPart 330 20 = 3768074425730104279865380 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_21 : alphaPart 330 21 = 5535047385770251145738737 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_22 : alphaPart 330 22 = 4541594154309032063297579 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_23 : alphaPart 330 23 = 3794463297983848111575368 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_24 : alphaPart 330 24 = 4765880142815089145366834 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_25 : alphaPart 330 25 = 4873791047465641814288118 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_26 : alphaPart 330 26 = 6017504631835249096080956 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_27 : alphaPart 330 27 = 4350915754194359173946080 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_28 : alphaPart 330 28 = 4724993748110310518025481 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_29 : alphaPart 330 29 = 4043227919938742788518597 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_30 : alphaPart 330 30 = 4395324468296038256482371 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_31 : alphaPart 330 31 = 4187479643236187869624512 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_32 : alphaPart 330 32 = 2821420701282669007569815 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_33 : alphaPart 330 33 = 4787674056706752239565641 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_34 : alphaPart 330 34 = 4066418124607291620149003 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_35 : alphaPart 330 35 = 4005039987982968743455443 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_36 : alphaPart 330 36 = 3628565911482198840363673 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_37 : alphaPart 330 37 = 2770616250604177169781433 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_38 : alphaPart 330 38 = 4127400295862799310226703 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_39 : alphaPart 330 39 = 5457327075023624737438721 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_40 : alphaPart 330 40 = 4141509563164002256707464 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_41 : alphaPart 330 41 = 4272443205227779972967423 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_42 : alphaPart 330 42 = 4067533819134695852033643 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_43 : alphaPart 330 43 = 4363959618025977485006260 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_44 : alphaPart 330 44 = 3640919403232036517532136 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_45 : alphaPart 330 45 = 4203734463480769657592243 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_46 : alphaPart 330 46 = 4191282566301635927768669 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_47 : alphaPart 330 47 = 4321246660006622525230103 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_48 : alphaPart 330 48 = 4607325764839624041881570 := by
  rw [alpha_special_eq_330]
  decide +kernel
theorem alpha_part_330_49 : alphaPart 330 49 = 3883369478347259449881070 := by
  rw [alpha_special_eq_330]
  decide +kernel

def alphaValues330 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3988582456310976246445958 else (if b < 2 then 4579997951796628789346901 else 3820626096439838843515756)) else (if b < 4 then 4490770836641471058206979 else (if b < 5 then 4360621404698217035452475 else 3827662673294849877551466))) else (if b < 9 then (if b < 7 then 4150011688551946576048528 else (if b < 8 then 5814239258405590277869931 else 3350197726251999588947027)) else (if b < 10 then 3944115525731929912335400 else (if b < 11 then 6179985284241480346487849 else 4492587609429759310962875)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3823615683531767515261284 else (if b < 14 then 3854128685160343523328490 else 5215542986410683130180914)) else (if b < 16 then 4580619846968515005470747 else (if b < 17 then 3939893683280080551004083 else 4454959186417819769836544))) else (if b < 21 then (if b < 19 then 4946879906267967367571833 else (if b < 20 then 4399016256036545233030287 else 3768074425730104279865380)) else (if b < 23 then (if b < 22 then 5535047385770251145738737 else 4541594154309032063297579) else (if b < 24 then 3794463297983848111575368 else 4765880142815089145366834))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4873791047465641814288118 else (if b < 27 then 6017504631835249096080956 else 4350915754194359173946080)) else (if b < 29 then 4724993748110310518025481 else (if b < 30 then 4043227919938742788518597 else 4395324468296038256482371))) else (if b < 34 then (if b < 32 then 4187479643236187869624512 else (if b < 33 then 2821420701282669007569815 else 4787674056706752239565641)) else (if b < 35 then 4066418124607291620149003 else (if b < 36 then 4005039987982968743455443 else 3628565911482198840363673)))) else (if b < 43 then (if b < 40 then (if b < 38 then 2770616250604177169781433 else (if b < 39 then 4127400295862799310226703 else 5457327075023624737438721)) else (if b < 41 then 4141509563164002256707464 else (if b < 42 then 4272443205227779972967423 else 4067533819134695852033643))) else (if b < 46 then (if b < 44 then 4363959618025977485006260 else (if b < 45 then 3640919403232036517532136 else 4203734463480769657592243)) else (if b < 48 then (if b < 47 then 4191282566301635927768669 else 4321246660006622525230103) else (if b < 49 then 4607325764839624041881570 else 3883369478347259449881070))))))

theorem alpha_row_330 : alphaRow 330 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 330 380000000000000000000000000 alphaValues330
  · intro b
    fin_cases b
    · exact alpha_part_330_0
    · exact alpha_part_330_1
    · exact alpha_part_330_2
    · exact alpha_part_330_3
    · exact alpha_part_330_4
    · exact alpha_part_330_5
    · exact alpha_part_330_6
    · exact alpha_part_330_7
    · exact alpha_part_330_8
    · exact alpha_part_330_9
    · exact alpha_part_330_10
    · exact alpha_part_330_11
    · exact alpha_part_330_12
    · exact alpha_part_330_13
    · exact alpha_part_330_14
    · exact alpha_part_330_15
    · exact alpha_part_330_16
    · exact alpha_part_330_17
    · exact alpha_part_330_18
    · exact alpha_part_330_19
    · exact alpha_part_330_20
    · exact alpha_part_330_21
    · exact alpha_part_330_22
    · exact alpha_part_330_23
    · exact alpha_part_330_24
    · exact alpha_part_330_25
    · exact alpha_part_330_26
    · exact alpha_part_330_27
    · exact alpha_part_330_28
    · exact alpha_part_330_29
    · exact alpha_part_330_30
    · exact alpha_part_330_31
    · exact alpha_part_330_32
    · exact alpha_part_330_33
    · exact alpha_part_330_34
    · exact alpha_part_330_35
    · exact alpha_part_330_36
    · exact alpha_part_330_37
    · exact alpha_part_330_38
    · exact alpha_part_330_39
    · exact alpha_part_330_40
    · exact alpha_part_330_41
    · exact alpha_part_330_42
    · exact alpha_part_330_43
    · exact alpha_part_330_44
    · exact alpha_part_330_45
    · exact alpha_part_330_46
    · exact alpha_part_330_47
    · exact alpha_part_330_48
    · exact alpha_part_330_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
