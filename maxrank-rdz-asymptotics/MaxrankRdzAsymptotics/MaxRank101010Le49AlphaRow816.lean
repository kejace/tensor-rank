module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized816 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1216435108431161853885976 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r986 col / rDen col % 65536))) + (1199840360696705564068765 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r996 col / rDen col % 65536))) + (1231284649838184580009969 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1006 col / rDen col % 65536))) + (1196435163275900980527858 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1016 col / rDen col % 65536))) + (1125902880023855619686066 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1026 col / rDen col % 65536))) + (1141019259954419640320389 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1036 col / rDen col % 65536))) + (1210548284478354330929664 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1046 col / rDen col % 65536))) + (1369677840383836551341704 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1056 col / rDen col % 65536))) + (1171620610787511430070257 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1066 col / rDen col % 65536))) + (840689317347740787285643 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1076 col / rDen col % 65536))) + (1231888300741860228247894 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1086 col / rDen col % 65536))) + (1302391517191840175604452 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1096 col / rDen col % 65536))) + (1233152758615817464484743 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1106 col / rDen col % 65536))) + (1206687458648698748714116 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1116 col / rDen col % 65536))) + (1432061599690445732615083 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1126 col / rDen col % 65536))) + (1169384363282131588213414 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1136 col / rDen col % 65536))) + (1290443793697640920648870 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1146 col / rDen col % 65536))) + (1234264633802608650094673 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1156 col / rDen col % 65536))) + (1203364260749072628373111 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1166 col / rDen col % 65536))) + (1228319721332047817842614 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1176 col / rDen col % 65536))) + (1182560265168183076699867 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1186 col / rDen col % 65536))) + (1208008141687108798377303 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1196 col / rDen col % 65536))) + (1085560800364209054086446 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1206 col / rDen col % 65536))) + (1319967153591846127099096 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1216 col / rDen col % 65536))) + (1202407590284287961190538 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1226 col / rDen col % 65536))) + (1168711447212477918002189 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1236 col / rDen col % 65536))) + (1241902166384467787627515 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1246 col / rDen col % 65536))) + (1244329432844941594097908 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1256 col / rDen col % 65536))) + (1274915721443003085930823 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1266 col / rDen col % 65536))) + (1202196088091717877450536 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1276 col / rDen col % 65536))) + (1220175891526519831517716 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1286 col / rDen col % 65536))) + (1173855483246538324641820 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1296 col / rDen col % 65536))) + (1374542522044222815565345 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1306 col / rDen col % 65536))) + (1241770136353229051818451 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1316 col / rDen col % 65536))) + (1104973162356992613002144 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1326 col / rDen col % 65536))) + (1200337221678877567641388 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1336 col / rDen col % 65536))) + (1080878944056964017774518 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1346 col / rDen col % 65536))) + (1199053188913635772880832 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1356 col / rDen col % 65536))) + (1252148960771114340904067 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1366 col / rDen col % 65536))) + (1184279719344336284012534 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1376 col / rDen col % 65536))) + (1221788302965761410514086 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1386 col / rDen col % 65536))) + (1061943898912589610862438 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1396 col / rDen col % 65536))) + (1196368823728589214685298 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1406 col / rDen col % 65536))) + (1119554683538070073246676 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1416 col / rDen col % 65536))) + (1162726332296193668793892 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1426 col / rDen col % 65536))) + (1109524185793381247798430 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1436 col / rDen col % 65536))) + (824797525754520466437405 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1446 col / rDen col % 65536))) + (1223232072033074084212579 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1456 col / rDen col % 65536))) + (1201519847310441791411797 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176260886535402290230582431 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_816 (col : Nat) : specialized816 col = jrNat 816 col := by
  rfl

def alphaSpecial816 (b : Nat) : Nat :=
  sumNat (fun j => (specialized816 (20*b+j) - if 816 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_816 (b : Nat) : alphaPart 816 b = alphaSpecial816 b := by
  unfold alphaPart alphaSpecial816
  simp only [specialized_correct_816]

theorem alpha_part_816_0 : alphaPart 816 0 = 5476694555761317440794856 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_1 : alphaPart 816 1 = 5364944002039427232064490 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_2 : alphaPart 816 2 = 4702710705196158143591888 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_3 : alphaPart 816 3 = 5364313372076399963995263 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_4 : alphaPart 816 4 = 4350790439990962616121836 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_5 : alphaPart 816 5 = 5313519282410875833226549 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_6 : alphaPart 816 6 = 5472193567126463632785896 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_7 : alphaPart 816 7 = 4699216793747544359257494 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_8 : alphaPart 816 8 = 5483488004233006110401418 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_9 : alphaPart 816 9 = 4399542560123416484377947 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_10 : alphaPart 816 10 = 4808564639457952820178090 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_11 : alphaPart 816 11 = 6623540743419963877993591 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_12 : alphaPart 816 12 = 5279204841923510780097444 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_13 : alphaPart 816 13 = 5875259598339734169961807 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_14 : alphaPart 816 14 = 5378931337329947348737664 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_15 : alphaPart 816 15 = 4673044010177791083236370 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_16 : alphaPart 816 16 = 5097855695208098424121664 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_17 : alphaPart 816 17 = 4483944685499057589841695 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_18 : alphaPart 816 18 = 4967572556315096094282438 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_19 : alphaPart 816 19 = 4781771298283996901775546 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_20 : alphaPart 816 20 = 4717457063832742685238702 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_21 : alphaPart 816 21 = 4996507888835885330976731 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_22 : alphaPart 816 22 = 5951721165867094774784747 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_23 : alphaPart 816 23 = 5498899771081766528322343 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_24 : alphaPart 816 24 = 4938959838859975355857466 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_25 : alphaPart 816 25 = 5307108397333954134349835 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_26 : alphaPart 816 26 = 4460283322679674694390674 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_27 : alphaPart 816 27 = 6432796871922280759171627 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_28 : alphaPart 816 28 = 5607463286652225938068773 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_29 : alphaPart 816 29 = 5370988978635347875491604 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_30 : alphaPart 816 30 = 4544237236078850615916535 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_31 : alphaPart 816 31 = 6713827286038567457747699 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_32 : alphaPart 816 32 = 5117410139565831464326792 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_33 : alphaPart 816 33 = 3701892377205883453543303 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_34 : alphaPart 816 34 = 4342453811497712133417162 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_35 : alphaPart 816 35 = 3215096573476844766711447 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_36 : alphaPart 816 36 = 5168377182639720426685247 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_37 : alphaPart 816 37 = 5667723537024794334547668 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_38 : alphaPart 816 38 = 5906350812885636637186099 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_39 : alphaPart 816 39 = 3842379759166312661976991 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_40 : alphaPart 816 40 = 5136117965191308424326351 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_41 : alphaPart 816 41 = 5077954096858919873874339 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_42 : alphaPart 816 42 = 4407553484270765706763450 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_43 : alphaPart 816 43 = 6056076625066305118019726 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_44 : alphaPart 816 44 = 4164139675357924816794698 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_45 : alphaPart 816 45 = 4534527711452511769376316 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_46 : alphaPart 816 46 = 3942683753828365370929396 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_47 : alphaPart 816 47 = 7168080774562846706407592 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_48 : alphaPart 816 48 = 6478284985546858104383421 := by
  rw [alpha_special_eq_816]
  decide +kernel
theorem alpha_part_816_49 : alphaPart 816 49 = 2977184721158283380016431 := by
  rw [alpha_special_eq_816]
  decide +kernel

def alphaValues816 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5476694555761317440794856 else (if b < 2 then 5364944002039427232064490 else 4702710705196158143591888)) else (if b < 4 then 5364313372076399963995263 else (if b < 5 then 4350790439990962616121836 else 5313519282410875833226549))) else (if b < 9 then (if b < 7 then 5472193567126463632785896 else (if b < 8 then 4699216793747544359257494 else 5483488004233006110401418)) else (if b < 10 then 4399542560123416484377947 else (if b < 11 then 4808564639457952820178090 else 6623540743419963877993591)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5279204841923510780097444 else (if b < 14 then 5875259598339734169961807 else 5378931337329947348737664)) else (if b < 16 then 4673044010177791083236370 else (if b < 17 then 5097855695208098424121664 else 4483944685499057589841695))) else (if b < 21 then (if b < 19 then 4967572556315096094282438 else (if b < 20 then 4781771298283996901775546 else 4717457063832742685238702)) else (if b < 23 then (if b < 22 then 4996507888835885330976731 else 5951721165867094774784747) else (if b < 24 then 5498899771081766528322343 else 4938959838859975355857466))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5307108397333954134349835 else (if b < 27 then 4460283322679674694390674 else 6432796871922280759171627)) else (if b < 29 then 5607463286652225938068773 else (if b < 30 then 5370988978635347875491604 else 4544237236078850615916535))) else (if b < 34 then (if b < 32 then 6713827286038567457747699 else (if b < 33 then 5117410139565831464326792 else 3701892377205883453543303)) else (if b < 35 then 4342453811497712133417162 else (if b < 36 then 3215096573476844766711447 else 5168377182639720426685247)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5667723537024794334547668 else (if b < 39 then 5906350812885636637186099 else 3842379759166312661976991)) else (if b < 41 then 5136117965191308424326351 else (if b < 42 then 5077954096858919873874339 else 4407553484270765706763450))) else (if b < 46 then (if b < 44 then 6056076625066305118019726 else (if b < 45 then 4164139675357924816794698 else 4534527711452511769376316)) else (if b < 48 then (if b < 47 then 3942683753828365370929396 else 7168080774562846706407592) else (if b < 49 then 6478284985546858104383421 else 2977184721158283380016431))))))

theorem alpha_row_816 : alphaRow 816 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 816 380000000000000000000000000 alphaValues816
  · intro b
    fin_cases b
    · exact alpha_part_816_0
    · exact alpha_part_816_1
    · exact alpha_part_816_2
    · exact alpha_part_816_3
    · exact alpha_part_816_4
    · exact alpha_part_816_5
    · exact alpha_part_816_6
    · exact alpha_part_816_7
    · exact alpha_part_816_8
    · exact alpha_part_816_9
    · exact alpha_part_816_10
    · exact alpha_part_816_11
    · exact alpha_part_816_12
    · exact alpha_part_816_13
    · exact alpha_part_816_14
    · exact alpha_part_816_15
    · exact alpha_part_816_16
    · exact alpha_part_816_17
    · exact alpha_part_816_18
    · exact alpha_part_816_19
    · exact alpha_part_816_20
    · exact alpha_part_816_21
    · exact alpha_part_816_22
    · exact alpha_part_816_23
    · exact alpha_part_816_24
    · exact alpha_part_816_25
    · exact alpha_part_816_26
    · exact alpha_part_816_27
    · exact alpha_part_816_28
    · exact alpha_part_816_29
    · exact alpha_part_816_30
    · exact alpha_part_816_31
    · exact alpha_part_816_32
    · exact alpha_part_816_33
    · exact alpha_part_816_34
    · exact alpha_part_816_35
    · exact alpha_part_816_36
    · exact alpha_part_816_37
    · exact alpha_part_816_38
    · exact alpha_part_816_39
    · exact alpha_part_816_40
    · exact alpha_part_816_41
    · exact alpha_part_816_42
    · exact alpha_part_816_43
    · exact alpha_part_816_44
    · exact alpha_part_816_45
    · exact alpha_part_816_46
    · exact alpha_part_816_47
    · exact alpha_part_816_48
    · exact alpha_part_816_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
