module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized866 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217613814240234218512176 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r986 col / rDen col % 65536))) + (1205895431868804384486367 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r996 col / rDen col % 65536))) + (1281556113302148928169517 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1006 col / rDen col % 65536))) + (1226535018141836886648174 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1016 col / rDen col % 65536))) + (1157475799354755057491186 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1026 col / rDen col % 65536))) + (1287230837921956339987984 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1036 col / rDen col % 65536))) + (1203123243028293695949984 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1046 col / rDen col % 65536))) + (1238593870479197041403716 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1056 col / rDen col % 65536))) + (1161785865210353746514206 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1066 col / rDen col % 65536))) + (1256214484121749524312679 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1076 col / rDen col % 65536))) + (1015073070418501025100223 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1086 col / rDen col % 65536))) + (1304065181640130929199324 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1096 col / rDen col % 65536))) + (1237163706145490366036287 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1106 col / rDen col % 65536))) + (1222940696049306245388412 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1116 col / rDen col % 65536))) + (1240454595537055906492468 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1126 col / rDen col % 65536))) + (999021483503847108881104 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1136 col / rDen col % 65536))) + (1324454976137074102431970 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1146 col / rDen col % 65536))) + (1363399146571244918669722 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1156 col / rDen col % 65536))) + (1252098960643574088574408 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1166 col / rDen col % 65536))) + (1129145717137386127536818 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1176 col / rDen col % 65536))) + (1208344904427264036879865 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1186 col / rDen col % 65536))) + (1209651223182225853731206 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1196 col / rDen col % 65536))) + (1289802454657178970228727 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1206 col / rDen col % 65536))) + (1312805268481128760070320 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1216 col / rDen col % 65536))) + (1207589731642304800735074 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1226 col / rDen col % 65536))) + (1204205502411827764868847 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1236 col / rDen col % 65536))) + (1208653018040083733945200 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1246 col / rDen col % 65536))) + (1202275450622448796694056 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1256 col / rDen col % 65536))) + (1010129120024996845778641 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1266 col / rDen col % 65536))) + (1204467636956355749592202 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1276 col / rDen col % 65536))) + (1155983367097589920927888 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1286 col / rDen col % 65536))) + (1242180234990604560298564 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1296 col / rDen col % 65536))) + (1150671286614618291921334 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1306 col / rDen col % 65536))) + (1112289743200418584533357 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1316 col / rDen col % 65536))) + (1456546301280281167793040 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1326 col / rDen col % 65536))) + (1210159496664294328077079 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1336 col / rDen col % 65536))) + (1176856946676742912365742 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1346 col / rDen col % 65536))) + (1174754998015701544211152 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1356 col / rDen col % 65536))) + (1303583069976310863084639 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1366 col / rDen col % 65536))) + (1128314719022910587768076 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1376 col / rDen col % 65536))) + (1171429434499864014618298 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1386 col / rDen col % 65536))) + (1436224819023085479573735 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1396 col / rDen col % 65536))) + (1218070459054507186169728 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1406 col / rDen col % 65536))) + (1068245267837444645923308 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1416 col / rDen col % 65536))) + (1180784043216520026035044 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1426 col / rDen col % 65536))) + (1213703282162287041678744 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1436 col / rDen col % 65536))) + (1263058700601467946515700 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1446 col / rDen col % 65536))) + (1168277451890427722349037 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1456 col / rDen col % 65536))) + (1314274883260287631577203 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178563900053947203628120887 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_866 (col : Nat) : specialized866 col = jrNat 866 col := by
  rfl

def alphaSpecial866 (b : Nat) : Nat :=
  sumNat (fun j => (specialized866 (20*b+j) - if 866 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_866 (b : Nat) : alphaPart 866 b = alphaSpecial866 b := by
  unfold alphaPart alphaSpecial866
  simp only [specialized_correct_866]

theorem alpha_part_866_0 : alphaPart 866 0 = 4468609474191020284782741 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_1 : alphaPart 866 1 = 5422469852173592996761077 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_2 : alphaPart 866 2 = 4351819056880970094242018 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_3 : alphaPart 866 3 = 5344465009806823580168655 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_4 : alphaPart 866 4 = 5203659200355387582597826 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_5 : alphaPart 866 5 = 3992442032038104401707168 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_6 : alphaPart 866 6 = 4828339630406521719889801 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_7 : alphaPart 866 7 = 5095065951034149864776320 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_8 : alphaPart 866 8 = 3931830595342414348941811 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_9 : alphaPart 866 9 = 3836197439890451752507947 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_10 : alphaPart 866 10 = 4720097303035005837694646 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_11 : alphaPart 866 11 = 5281058442926738029002616 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_12 : alphaPart 866 12 = 4832937853910777862535477 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_13 : alphaPart 866 13 = 4549709961205457645406929 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_14 : alphaPart 866 14 = 5731697677535483707176097 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_15 : alphaPart 866 15 = 5088448248238952347366418 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_16 : alphaPart 866 16 = 4902488731445125127661191 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_17 : alphaPart 866 17 = 3238326824727375932343997 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_18 : alphaPart 866 18 = 5466576182637553804908435 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_19 : alphaPart 866 19 = 4703855013502423184017329 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_20 : alphaPart 866 20 = 5036425364260839822780483 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_21 : alphaPart 866 21 = 3869305149688425554335046 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_22 : alphaPart 866 22 = 4101749146435219443302434 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_23 : alphaPart 866 23 = 5126450363871621272634576 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_24 : alphaPart 866 24 = 6977272639711262472654987 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_25 : alphaPart 866 25 = 4058407994527750107072864 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_26 : alphaPart 866 26 = 3421680467151434415692358 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_27 : alphaPart 866 27 = 5110039374327504425144695 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_28 : alphaPart 866 28 = 3855116161455734006738360 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_29 : alphaPart 866 29 = 4759710879588585188686705 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_30 : alphaPart 866 30 = 4544948118641217259393728 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_31 : alphaPart 866 31 = 5089043565784382783058186 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_32 : alphaPart 866 32 = 6244217469182699490802923 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_33 : alphaPart 866 33 = 5960928462385329649094053 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_34 : alphaPart 866 34 = 3942290822948678559731344 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_35 : alphaPart 866 35 = 5494658404125824015552432 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_36 : alphaPart 866 36 = 4163717095349373539642489 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_37 : alphaPart 866 37 = 4196909579291717938090407 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_38 : alphaPart 866 38 = 5922686519088894151424754 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_39 : alphaPart 866 39 = 4406768267871458681402166 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_40 : alphaPart 866 40 = 3240659202399471546753626 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_41 : alphaPart 866 41 = 3908460305356950732221257 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_42 : alphaPart 866 42 = 5325064820750235575657753 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_43 : alphaPart 866 43 = 4650923109586466847111395 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_44 : alphaPart 866 44 = 3777373954058649990851826 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_45 : alphaPart 866 45 = 5714644584005547642791193 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_46 : alphaPart 866 46 = 3960433494736568079139025 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_47 : alphaPart 866 47 = 4759998767586684798073051 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_48 : alphaPart 866 48 = 4790339484296278910166812 := by
  rw [alpha_special_eq_866]
  decide +kernel
theorem alpha_part_866_49 : alphaPart 866 49 = 4907983519644655503224257 := by
  rw [alpha_special_eq_866]
  decide +kernel

def alphaValues866 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4468609474191020284782741 else (if b < 2 then 5422469852173592996761077 else 4351819056880970094242018)) else (if b < 4 then 5344465009806823580168655 else (if b < 5 then 5203659200355387582597826 else 3992442032038104401707168))) else (if b < 9 then (if b < 7 then 4828339630406521719889801 else (if b < 8 then 5095065951034149864776320 else 3931830595342414348941811)) else (if b < 10 then 3836197439890451752507947 else (if b < 11 then 4720097303035005837694646 else 5281058442926738029002616)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4832937853910777862535477 else (if b < 14 then 4549709961205457645406929 else 5731697677535483707176097)) else (if b < 16 then 5088448248238952347366418 else (if b < 17 then 4902488731445125127661191 else 3238326824727375932343997))) else (if b < 21 then (if b < 19 then 5466576182637553804908435 else (if b < 20 then 4703855013502423184017329 else 5036425364260839822780483)) else (if b < 23 then (if b < 22 then 3869305149688425554335046 else 4101749146435219443302434) else (if b < 24 then 5126450363871621272634576 else 6977272639711262472654987))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4058407994527750107072864 else (if b < 27 then 3421680467151434415692358 else 5110039374327504425144695)) else (if b < 29 then 3855116161455734006738360 else (if b < 30 then 4759710879588585188686705 else 4544948118641217259393728))) else (if b < 34 then (if b < 32 then 5089043565784382783058186 else (if b < 33 then 6244217469182699490802923 else 5960928462385329649094053)) else (if b < 35 then 3942290822948678559731344 else (if b < 36 then 5494658404125824015552432 else 4163717095349373539642489)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4196909579291717938090407 else (if b < 39 then 5922686519088894151424754 else 4406768267871458681402166)) else (if b < 41 then 3240659202399471546753626 else (if b < 42 then 3908460305356950732221257 else 5325064820750235575657753))) else (if b < 46 then (if b < 44 then 4650923109586466847111395 else (if b < 45 then 3777373954058649990851826 else 5714644584005547642791193)) else (if b < 48 then (if b < 47 then 3960433494736568079139025 else 4759998767586684798073051) else (if b < 49 then 4790339484296278910166812 else 4907983519644655503224257))))))

theorem alpha_row_866 : alphaRow 866 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 866 380000000000000000000000000 alphaValues866
  · intro b
    fin_cases b
    · exact alpha_part_866_0
    · exact alpha_part_866_1
    · exact alpha_part_866_2
    · exact alpha_part_866_3
    · exact alpha_part_866_4
    · exact alpha_part_866_5
    · exact alpha_part_866_6
    · exact alpha_part_866_7
    · exact alpha_part_866_8
    · exact alpha_part_866_9
    · exact alpha_part_866_10
    · exact alpha_part_866_11
    · exact alpha_part_866_12
    · exact alpha_part_866_13
    · exact alpha_part_866_14
    · exact alpha_part_866_15
    · exact alpha_part_866_16
    · exact alpha_part_866_17
    · exact alpha_part_866_18
    · exact alpha_part_866_19
    · exact alpha_part_866_20
    · exact alpha_part_866_21
    · exact alpha_part_866_22
    · exact alpha_part_866_23
    · exact alpha_part_866_24
    · exact alpha_part_866_25
    · exact alpha_part_866_26
    · exact alpha_part_866_27
    · exact alpha_part_866_28
    · exact alpha_part_866_29
    · exact alpha_part_866_30
    · exact alpha_part_866_31
    · exact alpha_part_866_32
    · exact alpha_part_866_33
    · exact alpha_part_866_34
    · exact alpha_part_866_35
    · exact alpha_part_866_36
    · exact alpha_part_866_37
    · exact alpha_part_866_38
    · exact alpha_part_866_39
    · exact alpha_part_866_40
    · exact alpha_part_866_41
    · exact alpha_part_866_42
    · exact alpha_part_866_43
    · exact alpha_part_866_44
    · exact alpha_part_866_45
    · exact alpha_part_866_46
    · exact alpha_part_866_47
    · exact alpha_part_866_48
    · exact alpha_part_866_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
