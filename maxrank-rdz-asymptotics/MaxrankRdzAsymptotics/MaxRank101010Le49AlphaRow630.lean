module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized630 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177523379137145595274166468 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_630 (col : Nat) : specialized630 col = jrNat 630 col := by
  rfl

def alphaSpecial630 (b : Nat) : Nat :=
  sumNat (fun j => (specialized630 (20*b+j) - if 630 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_630 (b : Nat) : alphaPart 630 b = alphaSpecial630 b := by
  unfold alphaPart alphaSpecial630
  simp only [specialized_correct_630]

theorem alpha_part_630_0 : alphaPart 630 0 = 4982989808406073795564176 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_1 : alphaPart 630 1 = 4092626329299476681313540 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_2 : alphaPart 630 2 = 6313272497912518071582557 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_3 : alphaPart 630 3 = 5155088617130828636142644 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_4 : alphaPart 630 4 = 4481491860281153857483706 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_5 : alphaPart 630 5 = 3535887810653285332497966 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_6 : alphaPart 630 6 = 4875853788506386714162453 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_7 : alphaPart 630 7 = 5023419627752346261444331 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_8 : alphaPart 630 8 = 5205183227263085915557380 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_9 : alphaPart 630 9 = 5375271017167218627975626 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_10 : alphaPart 630 10 = 5270834392787692542643574 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_11 : alphaPart 630 11 = 5907748390445164633451771 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_12 : alphaPart 630 12 = 4388620025480861129033468 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_13 : alphaPart 630 13 = 5883188233390384582807359 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_14 : alphaPart 630 14 = 6003930334947465356933772 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_15 : alphaPart 630 15 = 5042056546906555634652513 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_16 : alphaPart 630 16 = 6113556459067629715731795 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_17 : alphaPart 630 17 = 5448490154027981321313325 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_18 : alphaPart 630 18 = 6116826473909896155684415 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_19 : alphaPart 630 19 = 3946057476470009805733273 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_20 : alphaPart 630 20 = 4320006955669392078153230 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_21 : alphaPart 630 21 = 3955512786878607541252848 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_22 : alphaPart 630 22 = 5381156606450875041007194 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_23 : alphaPart 630 23 = 3871180976854719306915428 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_24 : alphaPart 630 24 = 4552452546395248639987755 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_25 : alphaPart 630 25 = 6620484547162975598595503 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_26 : alphaPart 630 26 = 5002323808029358996283908 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_27 : alphaPart 630 27 = 6322474586760063674313828 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_28 : alphaPart 630 28 = 5597712629047170587527254 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_29 : alphaPart 630 29 = 6671882917143204281755533 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_30 : alphaPart 630 30 = 4727894498195869856082358 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_31 : alphaPart 630 31 = 4579125440890173908601632 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_32 : alphaPart 630 32 = 4074907599390382268210787 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_33 : alphaPart 630 33 = 7185123019653434703841898 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_34 : alphaPart 630 34 = 5955161496081129755185857 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_35 : alphaPart 630 35 = 5843413857220434311325091 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_36 : alphaPart 630 36 = 4953119290193577207741952 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_37 : alphaPart 630 37 = 4467287278911067058814655 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_38 : alphaPart 630 38 = 4152647110333226098556945 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_39 : alphaPart 630 39 = 4044411355347065537561425 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_40 : alphaPart 630 40 = 6926799181736712979264760 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_41 : alphaPart 630 41 = 5854436711116650132858646 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_42 : alphaPart 630 42 = 4066076767829755587074127 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_43 : alphaPart 630 43 = 4975219754365510743330162 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_44 : alphaPart 630 44 = 5447976469318315612590535 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_45 : alphaPart 630 45 = 4455746040721640607742531 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_46 : alphaPart 630 46 = 5755984899716562246614449 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_47 : alphaPart 630 47 = 4222881940957599842224557 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_48 : alphaPart 630 48 = 5600876049270133655528694 := by
  rw [alpha_special_eq_630]
  decide +kernel
theorem alpha_part_630_49 : alphaPart 630 49 = 5273073402204342147784292 := by
  rw [alpha_special_eq_630]
  decide +kernel

def alphaValues630 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4982989808406073795564176 else (if b < 2 then 4092626329299476681313540 else 6313272497912518071582557)) else (if b < 4 then 5155088617130828636142644 else (if b < 5 then 4481491860281153857483706 else 3535887810653285332497966))) else (if b < 9 then (if b < 7 then 4875853788506386714162453 else (if b < 8 then 5023419627752346261444331 else 5205183227263085915557380)) else (if b < 10 then 5375271017167218627975626 else (if b < 11 then 5270834392787692542643574 else 5907748390445164633451771)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4388620025480861129033468 else (if b < 14 then 5883188233390384582807359 else 6003930334947465356933772)) else (if b < 16 then 5042056546906555634652513 else (if b < 17 then 6113556459067629715731795 else 5448490154027981321313325))) else (if b < 21 then (if b < 19 then 6116826473909896155684415 else (if b < 20 then 3946057476470009805733273 else 4320006955669392078153230)) else (if b < 23 then (if b < 22 then 3955512786878607541252848 else 5381156606450875041007194) else (if b < 24 then 3871180976854719306915428 else 4552452546395248639987755))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6620484547162975598595503 else (if b < 27 then 5002323808029358996283908 else 6322474586760063674313828)) else (if b < 29 then 5597712629047170587527254 else (if b < 30 then 6671882917143204281755533 else 4727894498195869856082358))) else (if b < 34 then (if b < 32 then 4579125440890173908601632 else (if b < 33 then 4074907599390382268210787 else 7185123019653434703841898)) else (if b < 35 then 5955161496081129755185857 else (if b < 36 then 5843413857220434311325091 else 4953119290193577207741952)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4467287278911067058814655 else (if b < 39 then 4152647110333226098556945 else 4044411355347065537561425)) else (if b < 41 then 6926799181736712979264760 else (if b < 42 then 5854436711116650132858646 else 4066076767829755587074127))) else (if b < 46 then (if b < 44 then 4975219754365510743330162 else (if b < 45 then 5447976469318315612590535 else 4455746040721640607742531)) else (if b < 48 then (if b < 47 then 5755984899716562246614449 else 4222881940957599842224557) else (if b < 49 then 5600876049270133655528694 else 5273073402204342147784292))))))

theorem alpha_row_630 : alphaRow 630 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 630 380000000000000000000000000 alphaValues630
  · intro b
    fin_cases b
    · exact alpha_part_630_0
    · exact alpha_part_630_1
    · exact alpha_part_630_2
    · exact alpha_part_630_3
    · exact alpha_part_630_4
    · exact alpha_part_630_5
    · exact alpha_part_630_6
    · exact alpha_part_630_7
    · exact alpha_part_630_8
    · exact alpha_part_630_9
    · exact alpha_part_630_10
    · exact alpha_part_630_11
    · exact alpha_part_630_12
    · exact alpha_part_630_13
    · exact alpha_part_630_14
    · exact alpha_part_630_15
    · exact alpha_part_630_16
    · exact alpha_part_630_17
    · exact alpha_part_630_18
    · exact alpha_part_630_19
    · exact alpha_part_630_20
    · exact alpha_part_630_21
    · exact alpha_part_630_22
    · exact alpha_part_630_23
    · exact alpha_part_630_24
    · exact alpha_part_630_25
    · exact alpha_part_630_26
    · exact alpha_part_630_27
    · exact alpha_part_630_28
    · exact alpha_part_630_29
    · exact alpha_part_630_30
    · exact alpha_part_630_31
    · exact alpha_part_630_32
    · exact alpha_part_630_33
    · exact alpha_part_630_34
    · exact alpha_part_630_35
    · exact alpha_part_630_36
    · exact alpha_part_630_37
    · exact alpha_part_630_38
    · exact alpha_part_630_39
    · exact alpha_part_630_40
    · exact alpha_part_630_41
    · exact alpha_part_630_42
    · exact alpha_part_630_43
    · exact alpha_part_630_44
    · exact alpha_part_630_45
    · exact alpha_part_630_46
    · exact alpha_part_630_47
    · exact alpha_part_630_48
    · exact alpha_part_630_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
