module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized227 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177226638186423129580588676 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_227 (col : Nat) : specialized227 col = jrNat 227 col := by
  rfl

def alphaSpecial227 (b : Nat) : Nat :=
  sumNat (fun j => (specialized227 (20*b+j) - if 227 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_227 (b : Nat) : alphaPart 227 b = alphaSpecial227 b := by
  unfold alphaPart alphaSpecial227
  simp only [specialized_correct_227]

theorem alpha_part_227_0 : alphaPart 227 0 = 5539670453784404520689640 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_1 : alphaPart 227 1 = 4262041255901904450000040 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_2 : alphaPart 227 2 = 5555401236373805925392339 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_3 : alphaPart 227 3 = 6548295984947406625838904 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_4 : alphaPart 227 4 = 5091024221280246439779649 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_5 : alphaPart 227 5 = 6033389611173397397178934 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_6 : alphaPart 227 6 = 4464082679818988014132526 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_7 : alphaPart 227 7 = 6545876829367679559320993 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_8 : alphaPart 227 8 = 7311639728271035701428680 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_9 : alphaPart 227 9 = 8515972884242254256571866 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_10 : alphaPart 227 10 = 5936501761655806111538306 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_11 : alphaPart 227 11 = 8711741928199983219574979 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_12 : alphaPart 227 12 = 7112890657006969369331900 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_13 : alphaPart 227 13 = 6724554124118349819460076 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_14 : alphaPart 227 14 = 6863124035490280581511885 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_15 : alphaPart 227 15 = 4188040966273415446194070 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_16 : alphaPart 227 16 = 6129122064499513111133521 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_17 : alphaPart 227 17 = 7937741465048089843060303 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_18 : alphaPart 227 18 = 6589449229537772585630794 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_19 : alphaPart 227 19 = 6088342352435601769477946 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_20 : alphaPart 227 20 = 6516209732718162851482528 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_21 : alphaPart 227 21 = 5563536485642457070426561 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_22 : alphaPart 227 22 = 4529128479141301164655240 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_23 : alphaPart 227 23 = 5788243435902657342165277 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_24 : alphaPart 227 24 = 7688243594292035437022614 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_25 : alphaPart 227 25 = 4402595342101580316751892 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_26 : alphaPart 227 26 = 4982181805610819241162336 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_27 : alphaPart 227 27 = 6530830747624799197491371 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_28 : alphaPart 227 28 = 7436784887693244545532244 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_29 : alphaPart 227 29 = 6952698802885695456586223 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_30 : alphaPart 227 30 = 5770561596635023402343891 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_31 : alphaPart 227 31 = 5888731464538524190823539 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_32 : alphaPart 227 32 = 4292944089812144717679777 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_33 : alphaPart 227 33 = 8392252511665015918092916 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_34 : alphaPart 227 34 = 5778070499409203117633885 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_35 : alphaPart 227 35 = 5852063665594521212789580 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_36 : alphaPart 227 36 = 4639825710026629315349583 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_37 : alphaPart 227 37 = 6162824150095196885827007 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_38 : alphaPart 227 38 = 7796335996422282620097008 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_39 : alphaPart 227 39 = 4632766762989704669084943 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_40 : alphaPart 227 40 = 4696488950853681909315105 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_41 : alphaPart 227 41 = 5592871677343341486651017 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_42 : alphaPart 227 42 = 6586491055383178495278224 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_43 : alphaPart 227 43 = 6134914010094728611325353 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_44 : alphaPart 227 44 = 6671493812216621821116588 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_45 : alphaPart 227 45 = 7748345546019454343427855 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_46 : alphaPart 227 46 = 7021244495267394186871333 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_47 : alphaPart 227 47 = 5387580904702015840175634 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_48 : alphaPart 227 48 = 4694229480431631657676114 := by
  rw [alpha_special_eq_227]
  decide +kernel
theorem alpha_part_227_49 : alphaPart 227 49 = 6318753214418194068160656 := by
  rw [alpha_special_eq_227]
  decide +kernel

def alphaValues227 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5539670453784404520689640 else (if b < 2 then 4262041255901904450000040 else 5555401236373805925392339)) else (if b < 4 then 6548295984947406625838904 else (if b < 5 then 5091024221280246439779649 else 6033389611173397397178934))) else (if b < 9 then (if b < 7 then 4464082679818988014132526 else (if b < 8 then 6545876829367679559320993 else 7311639728271035701428680)) else (if b < 10 then 8515972884242254256571866 else (if b < 11 then 5936501761655806111538306 else 8711741928199983219574979)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7112890657006969369331900 else (if b < 14 then 6724554124118349819460076 else 6863124035490280581511885)) else (if b < 16 then 4188040966273415446194070 else (if b < 17 then 6129122064499513111133521 else 7937741465048089843060303))) else (if b < 21 then (if b < 19 then 6589449229537772585630794 else (if b < 20 then 6088342352435601769477946 else 6516209732718162851482528)) else (if b < 23 then (if b < 22 then 5563536485642457070426561 else 4529128479141301164655240) else (if b < 24 then 5788243435902657342165277 else 7688243594292035437022614))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4402595342101580316751892 else (if b < 27 then 4982181805610819241162336 else 6530830747624799197491371)) else (if b < 29 then 7436784887693244545532244 else (if b < 30 then 6952698802885695456586223 else 5770561596635023402343891))) else (if b < 34 then (if b < 32 then 5888731464538524190823539 else (if b < 33 then 4292944089812144717679777 else 8392252511665015918092916)) else (if b < 35 then 5778070499409203117633885 else (if b < 36 then 5852063665594521212789580 else 4639825710026629315349583)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6162824150095196885827007 else (if b < 39 then 7796335996422282620097008 else 4632766762989704669084943)) else (if b < 41 then 4696488950853681909315105 else (if b < 42 then 5592871677343341486651017 else 6586491055383178495278224))) else (if b < 46 then (if b < 44 then 6134914010094728611325353 else (if b < 45 then 6671493812216621821116588 else 7748345546019454343427855)) else (if b < 48 then (if b < 47 then 7021244495267394186871333 else 5387580904702015840175634) else (if b < 49 then 4694229480431631657676114 else 6318753214418194068160656))))))

theorem alpha_row_227 : alphaRow 227 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 227 380000000000000000000000000 alphaValues227
  · intro b
    fin_cases b
    · exact alpha_part_227_0
    · exact alpha_part_227_1
    · exact alpha_part_227_2
    · exact alpha_part_227_3
    · exact alpha_part_227_4
    · exact alpha_part_227_5
    · exact alpha_part_227_6
    · exact alpha_part_227_7
    · exact alpha_part_227_8
    · exact alpha_part_227_9
    · exact alpha_part_227_10
    · exact alpha_part_227_11
    · exact alpha_part_227_12
    · exact alpha_part_227_13
    · exact alpha_part_227_14
    · exact alpha_part_227_15
    · exact alpha_part_227_16
    · exact alpha_part_227_17
    · exact alpha_part_227_18
    · exact alpha_part_227_19
    · exact alpha_part_227_20
    · exact alpha_part_227_21
    · exact alpha_part_227_22
    · exact alpha_part_227_23
    · exact alpha_part_227_24
    · exact alpha_part_227_25
    · exact alpha_part_227_26
    · exact alpha_part_227_27
    · exact alpha_part_227_28
    · exact alpha_part_227_29
    · exact alpha_part_227_30
    · exact alpha_part_227_31
    · exact alpha_part_227_32
    · exact alpha_part_227_33
    · exact alpha_part_227_34
    · exact alpha_part_227_35
    · exact alpha_part_227_36
    · exact alpha_part_227_37
    · exact alpha_part_227_38
    · exact alpha_part_227_39
    · exact alpha_part_227_40
    · exact alpha_part_227_41
    · exact alpha_part_227_42
    · exact alpha_part_227_43
    · exact alpha_part_227_44
    · exact alpha_part_227_45
    · exact alpha_part_227_46
    · exact alpha_part_227_47
    · exact alpha_part_227_48
    · exact alpha_part_227_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
