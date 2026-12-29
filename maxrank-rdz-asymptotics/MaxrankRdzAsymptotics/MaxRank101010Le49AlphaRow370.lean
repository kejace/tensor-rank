module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized370 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178478184099761455558279127 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_370 (col : Nat) : specialized370 col = jrNat 370 col := by
  rfl

def alphaSpecial370 (b : Nat) : Nat :=
  sumNat (fun j => (specialized370 (20*b+j) - if 370 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_370 (b : Nat) : alphaPart 370 b = alphaSpecial370 b := by
  unfold alphaPart alphaSpecial370
  simp only [specialized_correct_370]

theorem alpha_part_370_0 : alphaPart 370 0 = 5321129439613277532708238 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_1 : alphaPart 370 1 = 4448015082772990319778646 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_2 : alphaPart 370 2 = 4086172097204850329613016 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_3 : alphaPart 370 3 = 4170878951756399597183933 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_4 : alphaPart 370 4 = 3813797216306364135019525 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_5 : alphaPart 370 5 = 3220537157405923638573630 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_6 : alphaPart 370 6 = 5182776678267767336144333 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_7 : alphaPart 370 7 = 4948948768607001351634237 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_8 : alphaPart 370 8 = 4907442053979419920281906 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_9 : alphaPart 370 9 = 3724820429689054817879546 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_10 : alphaPart 370 10 = 4707300499034363604006371 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_11 : alphaPart 370 11 = 4757034760738055370959775 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_12 : alphaPart 370 12 = 4345034768712245298713943 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_13 : alphaPart 370 13 = 3660349116725355915564776 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_14 : alphaPart 370 14 = 3815287297693045070940941 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_15 : alphaPart 370 15 = 4895478048585262393176577 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_16 : alphaPart 370 16 = 4722979632334472478289620 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_17 : alphaPart 370 17 = 5090806463234414018420318 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_18 : alphaPart 370 18 = 5410028304721976435065410 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_19 : alphaPart 370 19 = 4406460805973136124629463 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_20 : alphaPart 370 20 = 4347931832447407489254659 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_21 : alphaPart 370 21 = 5443365142661203975171122 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_22 : alphaPart 370 22 = 4795582156609686543037514 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_23 : alphaPart 370 23 = 4134366877231556202072949 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_24 : alphaPart 370 24 = 4426585056753814156669146 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_25 : alphaPart 370 25 = 5431110414152359451487205 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_26 : alphaPart 370 26 = 4236943040294329561719109 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_27 : alphaPart 370 27 = 5292280305117639123573784 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_28 : alphaPart 370 28 = 3886562920296132647667162 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_29 : alphaPart 370 29 = 4195012043242800589593384 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_30 : alphaPart 370 30 = 5357508302717462659615900 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_31 : alphaPart 370 31 = 3401304279055931623423246 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_32 : alphaPart 370 32 = 4380246732137647783904586 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_33 : alphaPart 370 33 = 5305729259103176816025103 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_34 : alphaPart 370 34 = 5136965672501862053709231 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_35 : alphaPart 370 35 = 6063404965369974154209782 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_36 : alphaPart 370 36 = 4894453127922895891979980 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_37 : alphaPart 370 37 = 3135492933722202537983703 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_38 : alphaPart 370 38 = 5376616031882633438866728 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_39 : alphaPart 370 39 = 4400648074547797911542951 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_40 : alphaPart 370 40 = 4580297828677169584916544 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_41 : alphaPart 370 41 = 3261298176341012843602155 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_42 : alphaPart 370 42 = 5939622065331579497127821 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_43 : alphaPart 370 43 = 4654694919538973609330147 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_44 : alphaPart 370 44 = 4582274470187359330686130 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_45 : alphaPart 370 45 = 4554290097741170708528309 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_46 : alphaPart 370 46 = 4651764173287148656033937 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_47 : alphaPart 370 47 = 4999994030886838849847932 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_48 : alphaPart 370 48 = 3338378691059977532597749 := by
  rw [alpha_special_eq_370]
  decide +kernel
theorem alpha_part_370_49 : alphaPart 370 49 = 5313710604890930113970949 := by
  rw [alpha_special_eq_370]
  decide +kernel

def alphaValues370 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5321129439613277532708238 else (if b < 2 then 4448015082772990319778646 else 4086172097204850329613016)) else (if b < 4 then 4170878951756399597183933 else (if b < 5 then 3813797216306364135019525 else 3220537157405923638573630))) else (if b < 9 then (if b < 7 then 5182776678267767336144333 else (if b < 8 then 4948948768607001351634237 else 4907442053979419920281906)) else (if b < 10 then 3724820429689054817879546 else (if b < 11 then 4707300499034363604006371 else 4757034760738055370959775)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4345034768712245298713943 else (if b < 14 then 3660349116725355915564776 else 3815287297693045070940941)) else (if b < 16 then 4895478048585262393176577 else (if b < 17 then 4722979632334472478289620 else 5090806463234414018420318))) else (if b < 21 then (if b < 19 then 5410028304721976435065410 else (if b < 20 then 4406460805973136124629463 else 4347931832447407489254659)) else (if b < 23 then (if b < 22 then 5443365142661203975171122 else 4795582156609686543037514) else (if b < 24 then 4134366877231556202072949 else 4426585056753814156669146))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5431110414152359451487205 else (if b < 27 then 4236943040294329561719109 else 5292280305117639123573784)) else (if b < 29 then 3886562920296132647667162 else (if b < 30 then 4195012043242800589593384 else 5357508302717462659615900))) else (if b < 34 then (if b < 32 then 3401304279055931623423246 else (if b < 33 then 4380246732137647783904586 else 5305729259103176816025103)) else (if b < 35 then 5136965672501862053709231 else (if b < 36 then 6063404965369974154209782 else 4894453127922895891979980)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3135492933722202537983703 else (if b < 39 then 5376616031882633438866728 else 4400648074547797911542951)) else (if b < 41 then 4580297828677169584916544 else (if b < 42 then 3261298176341012843602155 else 5939622065331579497127821))) else (if b < 46 then (if b < 44 then 4654694919538973609330147 else (if b < 45 then 4582274470187359330686130 else 4554290097741170708528309)) else (if b < 48 then (if b < 47 then 4651764173287148656033937 else 4999994030886838849847932) else (if b < 49 then 3338378691059977532597749 else 5313710604890930113970949))))))

theorem alpha_row_370 : alphaRow 370 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 370 380000000000000000000000000 alphaValues370
  · intro b
    fin_cases b
    · exact alpha_part_370_0
    · exact alpha_part_370_1
    · exact alpha_part_370_2
    · exact alpha_part_370_3
    · exact alpha_part_370_4
    · exact alpha_part_370_5
    · exact alpha_part_370_6
    · exact alpha_part_370_7
    · exact alpha_part_370_8
    · exact alpha_part_370_9
    · exact alpha_part_370_10
    · exact alpha_part_370_11
    · exact alpha_part_370_12
    · exact alpha_part_370_13
    · exact alpha_part_370_14
    · exact alpha_part_370_15
    · exact alpha_part_370_16
    · exact alpha_part_370_17
    · exact alpha_part_370_18
    · exact alpha_part_370_19
    · exact alpha_part_370_20
    · exact alpha_part_370_21
    · exact alpha_part_370_22
    · exact alpha_part_370_23
    · exact alpha_part_370_24
    · exact alpha_part_370_25
    · exact alpha_part_370_26
    · exact alpha_part_370_27
    · exact alpha_part_370_28
    · exact alpha_part_370_29
    · exact alpha_part_370_30
    · exact alpha_part_370_31
    · exact alpha_part_370_32
    · exact alpha_part_370_33
    · exact alpha_part_370_34
    · exact alpha_part_370_35
    · exact alpha_part_370_36
    · exact alpha_part_370_37
    · exact alpha_part_370_38
    · exact alpha_part_370_39
    · exact alpha_part_370_40
    · exact alpha_part_370_41
    · exact alpha_part_370_42
    · exact alpha_part_370_43
    · exact alpha_part_370_44
    · exact alpha_part_370_45
    · exact alpha_part_370_46
    · exact alpha_part_370_47
    · exact alpha_part_370_48
    · exact alpha_part_370_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
