module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized230 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179685349518057566408052030 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_230 (col : Nat) : specialized230 col = jrNat 230 col := by
  rfl

def alphaSpecial230 (b : Nat) : Nat :=
  sumNat (fun j => (specialized230 (20*b+j) - if 230 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_230 (b : Nat) : alphaPart 230 b = alphaSpecial230 b := by
  unfold alphaPart alphaSpecial230
  simp only [specialized_correct_230]

theorem alpha_part_230_0 : alphaPart 230 0 = 5751326715771665539532771 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_1 : alphaPart 230 1 = 7134366738035795459354832 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_2 : alphaPart 230 2 = 7240175423760214968520166 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_3 : alphaPart 230 3 = 5524526650226412639312836 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_4 : alphaPart 230 4 = 6637585376410236859597136 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_5 : alphaPart 230 5 = 7869367611543966882930601 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_6 : alphaPart 230 6 = 6920482697016152842625192 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_7 : alphaPart 230 7 = 5683921084031612707690454 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_8 : alphaPart 230 8 = 5023145543045945988357216 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_9 : alphaPart 230 9 = 6256326497837920167218933 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_10 : alphaPart 230 10 = 5089115350944060550550161 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_11 : alphaPart 230 11 = 5777223105502352416335895 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_12 : alphaPart 230 12 = 4491054483988673611910220 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_13 : alphaPart 230 13 = 4541101805654780471278976 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_14 : alphaPart 230 14 = 6432249425318836671282817 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_15 : alphaPart 230 15 = 5216499050092135821640289 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_16 : alphaPart 230 16 = 6063865684715534261314624 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_17 : alphaPart 230 17 = 6731463582334873990571013 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_18 : alphaPart 230 18 = 5432810453971149817439517 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_19 : alphaPart 230 19 = 4213433084582830769429725 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_20 : alphaPart 230 20 = 4500416513894901826838822 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_21 : alphaPart 230 21 = 4207774671400313179261070 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_22 : alphaPart 230 22 = 5616934913191111740136037 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_23 : alphaPart 230 23 = 6255952979009316834651085 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_24 : alphaPart 230 24 = 6797182236793156933718738 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_25 : alphaPart 230 25 = 5821702744506397828514745 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_26 : alphaPart 230 26 = 3591446422484495422565943 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_27 : alphaPart 230 27 = 7947454997260134855763184 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_28 : alphaPart 230 28 = 6141998756984879528103842 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_29 : alphaPart 230 29 = 4689174485868125771336143 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_30 : alphaPart 230 30 = 5272049162477994371189204 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_31 : alphaPart 230 31 = 7066621629160542128851466 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_32 : alphaPart 230 32 = 4470146121428739762705249 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_33 : alphaPart 230 33 = 4989326249974935429796655 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_34 : alphaPart 230 34 = 5715003317483419255279712 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_35 : alphaPart 230 35 = 6721596386524997263353838 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_36 : alphaPart 230 36 = 5503182973433132907750101 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_37 : alphaPart 230 37 = 5921007923803432953863074 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_38 : alphaPart 230 38 = 5852617570494359263061012 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_39 : alphaPart 230 39 = 6003188934274195599897700 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_40 : alphaPart 230 40 = 4586581726832616935508792 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_41 : alphaPart 230 41 = 5638944733349517534511918 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_42 : alphaPart 230 42 = 6535079329485829269012960 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_43 : alphaPart 230 43 = 5879701710044598067316215 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_44 : alphaPart 230 44 = 4857865211946273166993684 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_45 : alphaPart 230 45 = 6917668566701981124981026 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_46 : alphaPart 230 46 = 5585447207631118605721258 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_47 : alphaPart 230 47 = 5551073285238749132511495 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_48 : alphaPart 230 48 = 6705018043100655725437598 := by
  rw [alpha_special_eq_230]
  decide +kernel
theorem alpha_part_230_49 : alphaPart 230 49 = 4604321985914671631554844 := by
  rw [alpha_special_eq_230]
  decide +kernel

def alphaValues230 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5751326715771665539532771 else (if b < 2 then 7134366738035795459354832 else 7240175423760214968520166)) else (if b < 4 then 5524526650226412639312836 else (if b < 5 then 6637585376410236859597136 else 7869367611543966882930601))) else (if b < 9 then (if b < 7 then 6920482697016152842625192 else (if b < 8 then 5683921084031612707690454 else 5023145543045945988357216)) else (if b < 10 then 6256326497837920167218933 else (if b < 11 then 5089115350944060550550161 else 5777223105502352416335895)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4491054483988673611910220 else (if b < 14 then 4541101805654780471278976 else 6432249425318836671282817)) else (if b < 16 then 5216499050092135821640289 else (if b < 17 then 6063865684715534261314624 else 6731463582334873990571013))) else (if b < 21 then (if b < 19 then 5432810453971149817439517 else (if b < 20 then 4213433084582830769429725 else 4500416513894901826838822)) else (if b < 23 then (if b < 22 then 4207774671400313179261070 else 5616934913191111740136037) else (if b < 24 then 6255952979009316834651085 else 6797182236793156933718738))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5821702744506397828514745 else (if b < 27 then 3591446422484495422565943 else 7947454997260134855763184)) else (if b < 29 then 6141998756984879528103842 else (if b < 30 then 4689174485868125771336143 else 5272049162477994371189204))) else (if b < 34 then (if b < 32 then 7066621629160542128851466 else (if b < 33 then 4470146121428739762705249 else 4989326249974935429796655)) else (if b < 35 then 5715003317483419255279712 else (if b < 36 then 6721596386524997263353838 else 5503182973433132907750101)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5921007923803432953863074 else (if b < 39 then 5852617570494359263061012 else 6003188934274195599897700)) else (if b < 41 then 4586581726832616935508792 else (if b < 42 then 5638944733349517534511918 else 6535079329485829269012960))) else (if b < 46 then (if b < 44 then 5879701710044598067316215 else (if b < 45 then 4857865211946273166993684 else 6917668566701981124981026)) else (if b < 48 then (if b < 47 then 5585447207631118605721258 else 5551073285238749132511495) else (if b < 49 then 6705018043100655725437598 else 4604321985914671631554844))))))

theorem alpha_row_230 : alphaRow 230 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 230 380000000000000000000000000 alphaValues230
  · intro b
    fin_cases b
    · exact alpha_part_230_0
    · exact alpha_part_230_1
    · exact alpha_part_230_2
    · exact alpha_part_230_3
    · exact alpha_part_230_4
    · exact alpha_part_230_5
    · exact alpha_part_230_6
    · exact alpha_part_230_7
    · exact alpha_part_230_8
    · exact alpha_part_230_9
    · exact alpha_part_230_10
    · exact alpha_part_230_11
    · exact alpha_part_230_12
    · exact alpha_part_230_13
    · exact alpha_part_230_14
    · exact alpha_part_230_15
    · exact alpha_part_230_16
    · exact alpha_part_230_17
    · exact alpha_part_230_18
    · exact alpha_part_230_19
    · exact alpha_part_230_20
    · exact alpha_part_230_21
    · exact alpha_part_230_22
    · exact alpha_part_230_23
    · exact alpha_part_230_24
    · exact alpha_part_230_25
    · exact alpha_part_230_26
    · exact alpha_part_230_27
    · exact alpha_part_230_28
    · exact alpha_part_230_29
    · exact alpha_part_230_30
    · exact alpha_part_230_31
    · exact alpha_part_230_32
    · exact alpha_part_230_33
    · exact alpha_part_230_34
    · exact alpha_part_230_35
    · exact alpha_part_230_36
    · exact alpha_part_230_37
    · exact alpha_part_230_38
    · exact alpha_part_230_39
    · exact alpha_part_230_40
    · exact alpha_part_230_41
    · exact alpha_part_230_42
    · exact alpha_part_230_43
    · exact alpha_part_230_44
    · exact alpha_part_230_45
    · exact alpha_part_230_46
    · exact alpha_part_230_47
    · exact alpha_part_230_48
    · exact alpha_part_230_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
