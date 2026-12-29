module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized856 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178871809564485406826804307 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_856 (col : Nat) : specialized856 col = jrNat 856 col := by
  rfl

def alphaSpecial856 (b : Nat) : Nat :=
  sumNat (fun j => (specialized856 (20*b+j) - if 856 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_856 (b : Nat) : alphaPart 856 b = alphaSpecial856 b := by
  unfold alphaPart alphaSpecial856
  simp only [specialized_correct_856]

theorem alpha_part_856_0 : alphaPart 856 0 = 6236485742125136859366611 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_1 : alphaPart 856 1 = 7511646025151807268679834 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_2 : alphaPart 856 2 = 6574356151672636612012206 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_3 : alphaPart 856 3 = 7209104873279037218170540 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_4 : alphaPart 856 4 = 6485705592688496525147441 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_5 : alphaPart 856 5 = 6213928666566303688827888 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_6 : alphaPart 856 6 = 6649769030754093845741879 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_7 : alphaPart 856 7 = 4775249481902131791933071 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_8 : alphaPart 856 8 = 5046762600435792059037603 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_9 : alphaPart 856 9 = 6068970101812131634458874 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_10 : alphaPart 856 10 = 5401316735342417415586551 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_11 : alphaPart 856 11 = 5635137228230761155548530 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_12 : alphaPart 856 12 = 5746404856793920382719069 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_13 : alphaPart 856 13 = 5743319183688204969968913 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_14 : alphaPart 856 14 = 5942087007257060268850839 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_15 : alphaPart 856 15 = 5839917082528865494794683 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_16 : alphaPart 856 16 = 5531731657222409390253074 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_17 : alphaPart 856 17 = 5534971943652180109891537 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_18 : alphaPart 856 18 = 4769705184476039949789190 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_19 : alphaPart 856 19 = 8286030762107181023189416 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_20 : alphaPart 856 20 = 6123027371923796621654318 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_21 : alphaPart 856 21 = 5163817323283051553858234 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_22 : alphaPart 856 22 = 7383419463860943824802586 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_23 : alphaPart 856 23 = 7504930730097300732737826 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_24 : alphaPart 856 24 = 7279571040071654183699518 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_25 : alphaPart 856 25 = 5062130014814487365196126 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_26 : alphaPart 856 26 = 6527824876611059348714561 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_27 : alphaPart 856 27 = 5269512934866672889614214 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_28 : alphaPart 856 28 = 6632386383583155941073219 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_29 : alphaPart 856 29 = 4903882204742413736117782 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_30 : alphaPart 856 30 = 4889511207133130941333713 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_31 : alphaPart 856 31 = 5696379318394029831631075 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_32 : alphaPart 856 32 = 4843289352169832104904510 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_33 : alphaPart 856 33 = 5035848310158335996909128 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_34 : alphaPart 856 34 = 5590892423703388273016700 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_35 : alphaPart 856 35 = 7024847130055169960722951 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_36 : alphaPart 856 36 = 5106780730620364671457497 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_37 : alphaPart 856 37 = 6862910938656853291309641 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_38 : alphaPart 856 38 = 4659821687320668574974709 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_39 : alphaPart 856 39 = 7492487777624437619787544 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_40 : alphaPart 856 40 = 7004082563138831079100645 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_41 : alphaPart 856 41 = 5020605415920321868176189 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_42 : alphaPart 856 42 = 5556021865985173297996702 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_43 : alphaPart 856 43 = 5875160676020191656546545 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_44 : alphaPart 856 44 = 6641723201530932836244452 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_45 : alphaPart 856 45 = 6328952109197815312631291 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_46 : alphaPart 856 46 = 6637210569319668633422869 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_47 : alphaPart 856 47 = 6246989098330999600627560 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_48 : alphaPart 856 48 = 4159481079106519815043714 := by
  rw [alpha_special_eq_856]
  decide +kernel
theorem alpha_part_856_49 : alphaPart 856 49 = 8065336392222459434846479 := by
  rw [alpha_special_eq_856]
  decide +kernel

def alphaValues856 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6236485742125136859366611 else (if b < 2 then 7511646025151807268679834 else 6574356151672636612012206)) else (if b < 4 then 7209104873279037218170540 else (if b < 5 then 6485705592688496525147441 else 6213928666566303688827888))) else (if b < 9 then (if b < 7 then 6649769030754093845741879 else (if b < 8 then 4775249481902131791933071 else 5046762600435792059037603)) else (if b < 10 then 6068970101812131634458874 else (if b < 11 then 5401316735342417415586551 else 5635137228230761155548530)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5746404856793920382719069 else (if b < 14 then 5743319183688204969968913 else 5942087007257060268850839)) else (if b < 16 then 5839917082528865494794683 else (if b < 17 then 5531731657222409390253074 else 5534971943652180109891537))) else (if b < 21 then (if b < 19 then 4769705184476039949789190 else (if b < 20 then 8286030762107181023189416 else 6123027371923796621654318)) else (if b < 23 then (if b < 22 then 5163817323283051553858234 else 7383419463860943824802586) else (if b < 24 then 7504930730097300732737826 else 7279571040071654183699518))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5062130014814487365196126 else (if b < 27 then 6527824876611059348714561 else 5269512934866672889614214)) else (if b < 29 then 6632386383583155941073219 else (if b < 30 then 4903882204742413736117782 else 4889511207133130941333713))) else (if b < 34 then (if b < 32 then 5696379318394029831631075 else (if b < 33 then 4843289352169832104904510 else 5035848310158335996909128)) else (if b < 35 then 5590892423703388273016700 else (if b < 36 then 7024847130055169960722951 else 5106780730620364671457497)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6862910938656853291309641 else (if b < 39 then 4659821687320668574974709 else 7492487777624437619787544)) else (if b < 41 then 7004082563138831079100645 else (if b < 42 then 5020605415920321868176189 else 5556021865985173297996702))) else (if b < 46 then (if b < 44 then 5875160676020191656546545 else (if b < 45 then 6641723201530932836244452 else 6328952109197815312631291)) else (if b < 48 then (if b < 47 then 6637210569319668633422869 else 6246989098330999600627560) else (if b < 49 then 4159481079106519815043714 else 8065336392222459434846479))))))

theorem alpha_row_856 : alphaRow 856 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 856 380000000000000000000000000 alphaValues856
  · intro b
    fin_cases b
    · exact alpha_part_856_0
    · exact alpha_part_856_1
    · exact alpha_part_856_2
    · exact alpha_part_856_3
    · exact alpha_part_856_4
    · exact alpha_part_856_5
    · exact alpha_part_856_6
    · exact alpha_part_856_7
    · exact alpha_part_856_8
    · exact alpha_part_856_9
    · exact alpha_part_856_10
    · exact alpha_part_856_11
    · exact alpha_part_856_12
    · exact alpha_part_856_13
    · exact alpha_part_856_14
    · exact alpha_part_856_15
    · exact alpha_part_856_16
    · exact alpha_part_856_17
    · exact alpha_part_856_18
    · exact alpha_part_856_19
    · exact alpha_part_856_20
    · exact alpha_part_856_21
    · exact alpha_part_856_22
    · exact alpha_part_856_23
    · exact alpha_part_856_24
    · exact alpha_part_856_25
    · exact alpha_part_856_26
    · exact alpha_part_856_27
    · exact alpha_part_856_28
    · exact alpha_part_856_29
    · exact alpha_part_856_30
    · exact alpha_part_856_31
    · exact alpha_part_856_32
    · exact alpha_part_856_33
    · exact alpha_part_856_34
    · exact alpha_part_856_35
    · exact alpha_part_856_36
    · exact alpha_part_856_37
    · exact alpha_part_856_38
    · exact alpha_part_856_39
    · exact alpha_part_856_40
    · exact alpha_part_856_41
    · exact alpha_part_856_42
    · exact alpha_part_856_43
    · exact alpha_part_856_44
    · exact alpha_part_856_45
    · exact alpha_part_856_46
    · exact alpha_part_856_47
    · exact alpha_part_856_48
    · exact alpha_part_856_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
