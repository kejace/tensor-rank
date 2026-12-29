module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized830 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176663131033223107909887236 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_830 (col : Nat) : specialized830 col = jrNat 830 col := by
  rfl

def alphaSpecial830 (b : Nat) : Nat :=
  sumNat (fun j => (specialized830 (20*b+j) - if 830 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_830 (b : Nat) : alphaPart 830 b = alphaSpecial830 b := by
  unfold alphaPart alphaSpecial830
  simp only [specialized_correct_830]

theorem alpha_part_830_0 : alphaPart 830 0 = 5474465521735351237001764 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_1 : alphaPart 830 1 = 4755027628310517984318214 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_2 : alphaPart 830 2 = 4674755222915072446473012 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_3 : alphaPart 830 3 = 5295143287339679219163934 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_4 : alphaPart 830 4 = 5894445080703683497854431 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_5 : alphaPart 830 5 = 5427023239728650193622874 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_6 : alphaPart 830 6 = 5206663895717595198093819 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_7 : alphaPart 830 7 = 5447968079790409680624065 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_8 : alphaPart 830 8 = 7228385033819205171330589 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_9 : alphaPart 830 9 = 3286659945740538921784392 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_10 : alphaPart 830 10 = 4742857951623177137222168 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_11 : alphaPart 830 11 = 5531997980500626298483091 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_12 : alphaPart 830 12 = 6803991980960548307620235 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_13 : alphaPart 830 13 = 6220850538981758912140971 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_14 : alphaPart 830 14 = 6840821144413061375174121 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_15 : alphaPart 830 15 = 5389800834887083861319541 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_16 : alphaPart 830 16 = 6120242184754070363591240 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_17 : alphaPart 830 17 = 4913640854240192828899489 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_18 : alphaPart 830 18 = 4924530183213937802533871 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_19 : alphaPart 830 19 = 4625712845177726881518392 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_20 : alphaPart 830 20 = 4310353827359379513742033 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_21 : alphaPart 830 21 = 6121517702796244776430293 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_22 : alphaPart 830 22 = 5650402317960837956988243 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_23 : alphaPart 830 23 = 4552597243994809673463546 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_24 : alphaPart 830 24 = 3772170206001357652606749 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_25 : alphaPart 830 25 = 6089663146664805168933812 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_26 : alphaPart 830 26 = 5437725409637487920097767 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_27 : alphaPart 830 27 = 5173137290033426630639937 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_28 : alphaPart 830 28 = 4823378834925930701782120 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_29 : alphaPart 830 29 = 5705670946884898935157037 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_30 : alphaPart 830 30 = 5107907227865163853809912 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_31 : alphaPart 830 31 = 5398900522258331011481560 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_32 : alphaPart 830 32 = 3447493990216738887627088 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_33 : alphaPart 830 33 = 4168191158647931382434721 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_34 : alphaPart 830 34 = 4807631887607285636543234 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_35 : alphaPart 830 35 = 5805126946814475354948498 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_36 : alphaPart 830 36 = 4720958716271950288265834 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_37 : alphaPart 830 37 = 3529209136059271859605917 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_38 : alphaPart 830 38 = 5922914588717787165953039 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_39 : alphaPart 830 39 = 6698614607795780244495815 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_40 : alphaPart 830 40 = 4269752956929189186608105 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_41 : alphaPart 830 41 = 5314045096020782289211559 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_42 : alphaPart 830 42 = 4704828297581775757549175 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_43 : alphaPart 830 43 = 5726725866962384570117420 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_44 : alphaPart 830 44 = 4497842226196190882498956 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_45 : alphaPart 830 45 = 5997886393885863949839688 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_46 : alphaPart 830 46 = 4950754485579467523616149 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_47 : alphaPart 830 47 = 4520785323895452517996353 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_48 : alphaPart 830 48 = 5448706241777252600078173 := by
  rw [alpha_special_eq_830]
  decide +kernel
theorem alpha_part_830_49 : alphaPart 830 49 = 6741857226186120227570591 := by
  rw [alpha_special_eq_830]
  decide +kernel

def alphaValues830 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5474465521735351237001764 else (if b < 2 then 4755027628310517984318214 else 4674755222915072446473012)) else (if b < 4 then 5295143287339679219163934 else (if b < 5 then 5894445080703683497854431 else 5427023239728650193622874))) else (if b < 9 then (if b < 7 then 5206663895717595198093819 else (if b < 8 then 5447968079790409680624065 else 7228385033819205171330589)) else (if b < 10 then 3286659945740538921784392 else (if b < 11 then 4742857951623177137222168 else 5531997980500626298483091)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6803991980960548307620235 else (if b < 14 then 6220850538981758912140971 else 6840821144413061375174121)) else (if b < 16 then 5389800834887083861319541 else (if b < 17 then 6120242184754070363591240 else 4913640854240192828899489))) else (if b < 21 then (if b < 19 then 4924530183213937802533871 else (if b < 20 then 4625712845177726881518392 else 4310353827359379513742033)) else (if b < 23 then (if b < 22 then 6121517702796244776430293 else 5650402317960837956988243) else (if b < 24 then 4552597243994809673463546 else 3772170206001357652606749))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6089663146664805168933812 else (if b < 27 then 5437725409637487920097767 else 5173137290033426630639937)) else (if b < 29 then 4823378834925930701782120 else (if b < 30 then 5705670946884898935157037 else 5107907227865163853809912))) else (if b < 34 then (if b < 32 then 5398900522258331011481560 else (if b < 33 then 3447493990216738887627088 else 4168191158647931382434721)) else (if b < 35 then 4807631887607285636543234 else (if b < 36 then 5805126946814475354948498 else 4720958716271950288265834)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3529209136059271859605917 else (if b < 39 then 5922914588717787165953039 else 6698614607795780244495815)) else (if b < 41 then 4269752956929189186608105 else (if b < 42 then 5314045096020782289211559 else 4704828297581775757549175))) else (if b < 46 then (if b < 44 then 5726725866962384570117420 else (if b < 45 then 4497842226196190882498956 else 5997886393885863949839688)) else (if b < 48 then (if b < 47 then 4950754485579467523616149 else 4520785323895452517996353) else (if b < 49 then 5448706241777252600078173 else 6741857226186120227570591))))))

theorem alpha_row_830 : alphaRow 830 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 830 380000000000000000000000000 alphaValues830
  · intro b
    fin_cases b
    · exact alpha_part_830_0
    · exact alpha_part_830_1
    · exact alpha_part_830_2
    · exact alpha_part_830_3
    · exact alpha_part_830_4
    · exact alpha_part_830_5
    · exact alpha_part_830_6
    · exact alpha_part_830_7
    · exact alpha_part_830_8
    · exact alpha_part_830_9
    · exact alpha_part_830_10
    · exact alpha_part_830_11
    · exact alpha_part_830_12
    · exact alpha_part_830_13
    · exact alpha_part_830_14
    · exact alpha_part_830_15
    · exact alpha_part_830_16
    · exact alpha_part_830_17
    · exact alpha_part_830_18
    · exact alpha_part_830_19
    · exact alpha_part_830_20
    · exact alpha_part_830_21
    · exact alpha_part_830_22
    · exact alpha_part_830_23
    · exact alpha_part_830_24
    · exact alpha_part_830_25
    · exact alpha_part_830_26
    · exact alpha_part_830_27
    · exact alpha_part_830_28
    · exact alpha_part_830_29
    · exact alpha_part_830_30
    · exact alpha_part_830_31
    · exact alpha_part_830_32
    · exact alpha_part_830_33
    · exact alpha_part_830_34
    · exact alpha_part_830_35
    · exact alpha_part_830_36
    · exact alpha_part_830_37
    · exact alpha_part_830_38
    · exact alpha_part_830_39
    · exact alpha_part_830_40
    · exact alpha_part_830_41
    · exact alpha_part_830_42
    · exact alpha_part_830_43
    · exact alpha_part_830_44
    · exact alpha_part_830_45
    · exact alpha_part_830_46
    · exact alpha_part_830_47
    · exact alpha_part_830_48
    · exact alpha_part_830_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
