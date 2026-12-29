module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized30 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178915127659397891298965358 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_30 (col : Nat) : specialized30 col = jrNat 30 col := by
  rfl

def alphaSpecial30 (b : Nat) : Nat :=
  sumNat (fun j => (specialized30 (20*b+j) - if 30 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_30 (b : Nat) : alphaPart 30 b = alphaSpecial30 b := by
  unfold alphaPart alphaSpecial30
  simp only [specialized_correct_30]

theorem alpha_part_30_0 : alphaPart 30 0 = 7517805698826801419904917 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_1 : alphaPart 30 1 = 5230477649234188743212003 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_2 : alphaPart 30 2 = 5711054336065277083448727 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_3 : alphaPart 30 3 = 4407710260558202075873697 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_4 : alphaPart 30 4 = 6335607295071507482727227 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_5 : alphaPart 30 5 = 4909839070446930707987121 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_6 : alphaPart 30 6 = 5712826870880315151427694 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_7 : alphaPart 30 7 = 6355299244911319870977606 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_8 : alphaPart 30 8 = 4990924228217071410627617 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_9 : alphaPart 30 9 = 3871597992875026088561579 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_10 : alphaPart 30 10 = 4157592144558205135437444 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_11 : alphaPart 30 11 = 6002559122798906781603058 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_12 : alphaPart 30 12 = 5939381948762793684999286 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_13 : alphaPart 30 13 = 4635413280642492813159657 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_14 : alphaPart 30 14 = 4756780315570144424560049 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_15 : alphaPart 30 15 = 4597738676481364827184469 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_16 : alphaPart 30 16 = 3254908146572770286169917 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_17 : alphaPart 30 17 = 5405615322070095789328821 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_18 : alphaPart 30 18 = 4304632555742859389967066 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_19 : alphaPart 30 19 = 3781474618579745338075127 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_20 : alphaPart 30 20 = 5999245487507973227053259 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_21 : alphaPart 30 21 = 4264503852998932828430056 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_22 : alphaPart 30 22 = 7332378401229626069788570 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_23 : alphaPart 30 23 = 4822787671745111503211355 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_24 : alphaPart 30 24 = 6546047445822385853952558 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_25 : alphaPart 30 25 = 4500847335138021970724012 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_26 : alphaPart 30 26 = 4391232002613286574631630 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_27 : alphaPart 30 27 = 5611207483068758953904903 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_28 : alphaPart 30 28 = 6160676325063888247613847 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_29 : alphaPart 30 29 = 5102029460385857873946238 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_30 : alphaPart 30 30 = 4141222300226790613768076 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_31 : alphaPart 30 31 = 7298304741546581739745372 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_32 : alphaPart 30 32 = 4202425289417512650251111 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_33 : alphaPart 30 33 = 4866329930569908572609597 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_34 : alphaPart 30 34 = 6391109882997218025142430 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_35 : alphaPart 30 35 = 4511083335558878713664547 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_36 : alphaPart 30 36 = 4542368946527529949894371 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_37 : alphaPart 30 37 = 4642208707295744462862700 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_38 : alphaPart 30 38 = 4687065058871728199122914 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_39 : alphaPart 30 39 = 4875856220836825774440399 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_40 : alphaPart 30 40 = 4658399293377013148116869 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_41 : alphaPart 30 41 = 5645681337145949277449271 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_42 : alphaPart 30 42 = 5105666839786684692879144 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_43 : alphaPart 30 43 = 5780332141157610549357799 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_44 : alphaPart 30 44 = 4176447282262535653778971 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_45 : alphaPart 30 45 = 4973711366137235500791550 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_46 : alphaPart 30 46 = 8017297414040292531769123 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_47 : alphaPart 30 47 = 6044571193137908606509293 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_48 : alphaPart 30 48 = 7951662810501804922465171 := by
  rw [alpha_special_eq_30]
  decide +kernel
theorem alpha_part_30_49 : alphaPart 30 49 = 5148513479015843869434646 := by
  rw [alpha_special_eq_30]
  decide +kernel

def alphaValues30 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7517805698826801419904917 else (if b < 2 then 5230477649234188743212003 else 5711054336065277083448727)) else (if b < 4 then 4407710260558202075873697 else (if b < 5 then 6335607295071507482727227 else 4909839070446930707987121))) else (if b < 9 then (if b < 7 then 5712826870880315151427694 else (if b < 8 then 6355299244911319870977606 else 4990924228217071410627617)) else (if b < 10 then 3871597992875026088561579 else (if b < 11 then 4157592144558205135437444 else 6002559122798906781603058)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5939381948762793684999286 else (if b < 14 then 4635413280642492813159657 else 4756780315570144424560049)) else (if b < 16 then 4597738676481364827184469 else (if b < 17 then 3254908146572770286169917 else 5405615322070095789328821))) else (if b < 21 then (if b < 19 then 4304632555742859389967066 else (if b < 20 then 3781474618579745338075127 else 5999245487507973227053259)) else (if b < 23 then (if b < 22 then 4264503852998932828430056 else 7332378401229626069788570) else (if b < 24 then 4822787671745111503211355 else 6546047445822385853952558))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4500847335138021970724012 else (if b < 27 then 4391232002613286574631630 else 5611207483068758953904903)) else (if b < 29 then 6160676325063888247613847 else (if b < 30 then 5102029460385857873946238 else 4141222300226790613768076))) else (if b < 34 then (if b < 32 then 7298304741546581739745372 else (if b < 33 then 4202425289417512650251111 else 4866329930569908572609597)) else (if b < 35 then 6391109882997218025142430 else (if b < 36 then 4511083335558878713664547 else 4542368946527529949894371)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4642208707295744462862700 else (if b < 39 then 4687065058871728199122914 else 4875856220836825774440399)) else (if b < 41 then 4658399293377013148116869 else (if b < 42 then 5645681337145949277449271 else 5105666839786684692879144))) else (if b < 46 then (if b < 44 then 5780332141157610549357799 else (if b < 45 then 4176447282262535653778971 else 4973711366137235500791550)) else (if b < 48 then (if b < 47 then 8017297414040292531769123 else 6044571193137908606509293) else (if b < 49 then 7951662810501804922465171 else 5148513479015843869434646))))))

theorem alpha_row_30 : alphaRow 30 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 30 380000000000000000000000000 alphaValues30
  · intro b
    fin_cases b
    · exact alpha_part_30_0
    · exact alpha_part_30_1
    · exact alpha_part_30_2
    · exact alpha_part_30_3
    · exact alpha_part_30_4
    · exact alpha_part_30_5
    · exact alpha_part_30_6
    · exact alpha_part_30_7
    · exact alpha_part_30_8
    · exact alpha_part_30_9
    · exact alpha_part_30_10
    · exact alpha_part_30_11
    · exact alpha_part_30_12
    · exact alpha_part_30_13
    · exact alpha_part_30_14
    · exact alpha_part_30_15
    · exact alpha_part_30_16
    · exact alpha_part_30_17
    · exact alpha_part_30_18
    · exact alpha_part_30_19
    · exact alpha_part_30_20
    · exact alpha_part_30_21
    · exact alpha_part_30_22
    · exact alpha_part_30_23
    · exact alpha_part_30_24
    · exact alpha_part_30_25
    · exact alpha_part_30_26
    · exact alpha_part_30_27
    · exact alpha_part_30_28
    · exact alpha_part_30_29
    · exact alpha_part_30_30
    · exact alpha_part_30_31
    · exact alpha_part_30_32
    · exact alpha_part_30_33
    · exact alpha_part_30_34
    · exact alpha_part_30_35
    · exact alpha_part_30_36
    · exact alpha_part_30_37
    · exact alpha_part_30_38
    · exact alpha_part_30_39
    · exact alpha_part_30_40
    · exact alpha_part_30_41
    · exact alpha_part_30_42
    · exact alpha_part_30_43
    · exact alpha_part_30_44
    · exact alpha_part_30_45
    · exact alpha_part_30_46
    · exact alpha_part_30_47
    · exact alpha_part_30_48
    · exact alpha_part_30_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
