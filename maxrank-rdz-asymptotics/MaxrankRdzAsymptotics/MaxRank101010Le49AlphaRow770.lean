module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized770 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r497 col / rDen col % 65536) + 1156032924416640980734558 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r507 col / rDen col % 65536) + 1183381499385593435542158 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r517 col / rDen col % 65536) + 1034445038671730445779428 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r527 col / rDen col % 65536) + 1308938843847544659815084 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r537 col / rDen col % 65536) + 1331102291918921010912468 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r547 col / rDen col % 65536) + 1153321723108104298306031 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r557 col / rDen col % 65536) + 1165152626899445167038754 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r567 col / rDen col % 65536) + 1205593436821348995765952 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r577 col / rDen col % 65536) + 1266018206327814750725408 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r587 col / rDen col % 65536) + 1212194368699881253502140 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r597 col / rDen col % 65536) + 1212457495345047657396121 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r607 col / rDen col % 65536) + 1198906727064321594649976 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r617 col / rDen col % 65536) + 1204581528428072381742302 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r627 col / rDen col % 65536) + 1257953656395780190784127 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r637 col / rDen col % 65536) + 853038597806945610571721 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r647 col / rDen col % 65536) + 1186559103158500142971688 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r657 col / rDen col % 65536) + 1122826666935700047500767 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r667 col / rDen col % 65536) + 1241595496095304219660048 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r677 col / rDen col % 65536) + 1316979579775292168093059 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r687 col / rDen col % 65536) + 1304193538696576439250700 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r697 col / rDen col % 65536) + 1200864184917137105571583 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r707 col / rDen col % 65536) + 1217827658252747428239948 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r717 col / rDen col % 65536) + 1107844791454576542031336 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r727 col / rDen col % 65536) + 1476798600213462021261161 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r737 col / rDen col % 65536) + 1367950149605782027370047 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r747 col / rDen col % 65536) + 1210719174062358088612408 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r757 col / rDen col % 65536) + 1222106231892250600417297 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r767 col / rDen col % 65536) + 1185174506147147819561118 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r777 col / rDen col % 65536) + 1205211988203891846618397 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r787 col / rDen col % 65536) + 1256481705715628085787648 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r797 col / rDen col % 65536) + 1324152783334751058386336 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r807 col / rDen col % 65536) + 1121825432379527761987168 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r817 col / rDen col % 65536) + 1165570862668494278834727 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r827 col / rDen col % 65536) + 1382562413911977101840632 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r837 col / rDen col % 65536) + 1275874816030784182127408 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r847 col / rDen col % 65536) + 1229805771928717698848864 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r857 col / rDen col % 65536) + 1226905318175945912236061 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r867 col / rDen col % 65536) + 1090151983679687348952712 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r877 col / rDen col % 65536) + 1248817723236126688082736 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r887 col / rDen col % 65536) + 1220515798026163843863292 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r897 col / rDen col % 65536) + 1294990886439990852899488 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r907 col / rDen col % 65536) + 1154790322390909315748548 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r917 col / rDen col % 65536) + 1196510677038072521010895 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r927 col / rDen col % 65536) + 1068555512556685805073691 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r937 col / rDen col % 65536) + 1366630505898168709520716 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r947 col / rDen col % 65536) + 1211680967097415605926370 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r957 col / rDen col % 65536) + 1230177082093238846232166 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r967 col / rDen col % 65536) + 1185854679231885239290472 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r977 col / rDen col % 65536) + 1120950494430970478292868 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179126941665756343708326560 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_770 (col : Nat) : specialized770 col = jrNat 770 col := by
  rfl

def alphaSpecial770 (b : Nat) : Nat :=
  sumNat (fun j => (specialized770 (20*b+j) - if 770 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_770 (b : Nat) : alphaPart 770 b = alphaSpecial770 b := by
  unfold alphaPart alphaSpecial770
  simp only [specialized_correct_770]

theorem alpha_part_770_0 : alphaPart 770 0 = 6981312259494793068509994 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_1 : alphaPart 770 1 = 6669361085648563369788477 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_2 : alphaPart 770 2 = 4715824947281674539894774 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_3 : alphaPart 770 3 = 5487446882713002393480768 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_4 : alphaPart 770 4 = 5184513319291737281086203 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_5 : alphaPart 770 5 = 4502308563688560375685365 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_6 : alphaPart 770 6 = 4506666127628903996871134 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_7 : alphaPart 770 7 = 5750552836090825285520126 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_8 : alphaPart 770 8 = 5965836943215253793502969 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_9 : alphaPart 770 9 = 5936319359723272042596680 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_10 : alphaPart 770 10 = 5948952875407068614858377 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_11 : alphaPart 770 11 = 6014207547625097612948676 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_12 : alphaPart 770 12 = 5623350536233543216705461 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_13 : alphaPart 770 13 = 4424527693259067277909666 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_14 : alphaPart 770 14 = 4203649300765091012970590 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_15 : alphaPart 770 15 = 5349626840838216359714905 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_16 : alphaPart 770 16 = 4847912070624789674647412 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_17 : alphaPart 770 17 = 5881829294318248194664496 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_18 : alphaPart 770 18 = 4557004576137708716796857 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_19 : alphaPart 770 19 = 5939508874683277554967209 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_20 : alphaPart 770 20 = 6020510566850475241999340 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_21 : alphaPart 770 21 = 7279424990348785566327388 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_22 : alphaPart 770 22 = 4703409441937108794014290 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_23 : alphaPart 770 23 = 6520339208314925694672321 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_24 : alphaPart 770 24 = 4348021029546017915294890 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_25 : alphaPart 770 25 = 6211677926550190361023665 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_26 : alphaPart 770 26 = 6067525638598470750580891 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_27 : alphaPart 770 27 = 6547548663577726284573826 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_28 : alphaPart 770 28 = 7135742403264584403090544 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_29 : alphaPart 770 29 = 5714749988926202308189842 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_30 : alphaPart 770 30 = 6163408053275677572580037 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_31 : alphaPart 770 31 = 4279894955356582908674466 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_32 : alphaPart 770 32 = 6155034618462725348980252 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_33 : alphaPart 770 33 = 6576532187519965145745370 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_34 : alphaPart 770 34 = 4041012697566827887107942 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_35 : alphaPart 770 35 = 5176868653888279500258183 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_36 : alphaPart 770 36 = 6050162420776841677712725 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_37 : alphaPart 770 37 = 7567256907136276830038442 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_38 : alphaPart 770 38 = 4747436337335672709395136 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_39 : alphaPart 770 39 = 6316363871496496420438991 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_40 : alphaPart 770 40 = 4731931780713204749866434 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_41 : alphaPart 770 41 = 4923457274210455923840691 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_42 : alphaPart 770 42 = 5250513710938567637315406 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_43 : alphaPart 770 43 = 5666972931063407258096984 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_44 : alphaPart 770 44 = 6588373086621728934610405 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_45 : alphaPart 770 45 = 6856990155529022854773780 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_46 : alphaPart 770 46 = 4897955967042141794298733 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_47 : alphaPart 770 47 = 5333932669202215285409359 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_48 : alphaPart 770 48 = 5645071802830250396091415 := by
  rw [alpha_special_eq_770]
  decide +kernel
theorem alpha_part_770_49 : alphaPart 770 49 = 4416492298309945032839842 := by
  rw [alpha_special_eq_770]
  decide +kernel

def alphaValues770 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6981312259494793068509994 else (if b < 2 then 6669361085648563369788477 else 4715824947281674539894774)) else (if b < 4 then 5487446882713002393480768 else (if b < 5 then 5184513319291737281086203 else 4502308563688560375685365))) else (if b < 9 then (if b < 7 then 4506666127628903996871134 else (if b < 8 then 5750552836090825285520126 else 5965836943215253793502969)) else (if b < 10 then 5936319359723272042596680 else (if b < 11 then 5948952875407068614858377 else 6014207547625097612948676)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5623350536233543216705461 else (if b < 14 then 4424527693259067277909666 else 4203649300765091012970590)) else (if b < 16 then 5349626840838216359714905 else (if b < 17 then 4847912070624789674647412 else 5881829294318248194664496))) else (if b < 21 then (if b < 19 then 4557004576137708716796857 else (if b < 20 then 5939508874683277554967209 else 6020510566850475241999340)) else (if b < 23 then (if b < 22 then 7279424990348785566327388 else 4703409441937108794014290) else (if b < 24 then 6520339208314925694672321 else 4348021029546017915294890))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6211677926550190361023665 else (if b < 27 then 6067525638598470750580891 else 6547548663577726284573826)) else (if b < 29 then 7135742403264584403090544 else (if b < 30 then 5714749988926202308189842 else 6163408053275677572580037))) else (if b < 34 then (if b < 32 then 4279894955356582908674466 else (if b < 33 then 6155034618462725348980252 else 6576532187519965145745370)) else (if b < 35 then 4041012697566827887107942 else (if b < 36 then 5176868653888279500258183 else 6050162420776841677712725)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7567256907136276830038442 else (if b < 39 then 4747436337335672709395136 else 6316363871496496420438991)) else (if b < 41 then 4731931780713204749866434 else (if b < 42 then 4923457274210455923840691 else 5250513710938567637315406))) else (if b < 46 then (if b < 44 then 5666972931063407258096984 else (if b < 45 then 6588373086621728934610405 else 6856990155529022854773780)) else (if b < 48 then (if b < 47 then 4897955967042141794298733 else 5333932669202215285409359) else (if b < 49 then 5645071802830250396091415 else 4416492298309945032839842))))))

theorem alpha_row_770 : alphaRow 770 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 770 380000000000000000000000000 alphaValues770
  · intro b
    fin_cases b
    · exact alpha_part_770_0
    · exact alpha_part_770_1
    · exact alpha_part_770_2
    · exact alpha_part_770_3
    · exact alpha_part_770_4
    · exact alpha_part_770_5
    · exact alpha_part_770_6
    · exact alpha_part_770_7
    · exact alpha_part_770_8
    · exact alpha_part_770_9
    · exact alpha_part_770_10
    · exact alpha_part_770_11
    · exact alpha_part_770_12
    · exact alpha_part_770_13
    · exact alpha_part_770_14
    · exact alpha_part_770_15
    · exact alpha_part_770_16
    · exact alpha_part_770_17
    · exact alpha_part_770_18
    · exact alpha_part_770_19
    · exact alpha_part_770_20
    · exact alpha_part_770_21
    · exact alpha_part_770_22
    · exact alpha_part_770_23
    · exact alpha_part_770_24
    · exact alpha_part_770_25
    · exact alpha_part_770_26
    · exact alpha_part_770_27
    · exact alpha_part_770_28
    · exact alpha_part_770_29
    · exact alpha_part_770_30
    · exact alpha_part_770_31
    · exact alpha_part_770_32
    · exact alpha_part_770_33
    · exact alpha_part_770_34
    · exact alpha_part_770_35
    · exact alpha_part_770_36
    · exact alpha_part_770_37
    · exact alpha_part_770_38
    · exact alpha_part_770_39
    · exact alpha_part_770_40
    · exact alpha_part_770_41
    · exact alpha_part_770_42
    · exact alpha_part_770_43
    · exact alpha_part_770_44
    · exact alpha_part_770_45
    · exact alpha_part_770_46
    · exact alpha_part_770_47
    · exact alpha_part_770_48
    · exact alpha_part_770_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
