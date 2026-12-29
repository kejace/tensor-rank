module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized207 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176343961467014009238137273 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_207 (col : Nat) : specialized207 col = jrNat 207 col := by
  rfl

def alphaSpecial207 (b : Nat) : Nat :=
  sumNat (fun j => (specialized207 (20*b+j) - if 207 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_207 (b : Nat) : alphaPart 207 b = alphaSpecial207 b := by
  unfold alphaPart alphaSpecial207
  simp only [specialized_correct_207]

theorem alpha_part_207_0 : alphaPart 207 0 = 5420029406958783199702018 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_1 : alphaPart 207 1 = 7364226319067615018968634 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_2 : alphaPart 207 2 = 6529093877751617997142997 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_3 : alphaPart 207 3 = 6614293535788931873341849 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_4 : alphaPart 207 4 = 6152744231831526359733187 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_5 : alphaPart 207 5 = 5499290393032833036436600 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_6 : alphaPart 207 6 = 6068158540274022802275640 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_7 : alphaPart 207 7 = 5295773550567747374037568 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_8 : alphaPart 207 8 = 6470939317599112722761730 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_9 : alphaPart 207 9 = 7246599152459111047407765 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_10 : alphaPart 207 10 = 4899536665174052687177129 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_11 : alphaPart 207 11 = 6644831705256390838014760 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_12 : alphaPart 207 12 = 5316443670123524476880986 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_13 : alphaPart 207 13 = 6278179216928531897050871 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_14 : alphaPart 207 14 = 6299135850974759944459956 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_15 : alphaPart 207 15 = 5809622990501611533031043 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_16 : alphaPart 207 16 = 5208288550116001257826326 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_17 : alphaPart 207 17 = 7126678172061117083748910 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_18 : alphaPart 207 18 = 5622450616759188127488041 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_19 : alphaPart 207 19 = 5859085163837443867074013 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_20 : alphaPart 207 20 = 5658530958986060140738113 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_21 : alphaPart 207 21 = 6608210074422499216922479 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_22 : alphaPart 207 22 = 6598542492838360563694470 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_23 : alphaPart 207 23 = 6201646441966788909043137 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_24 : alphaPart 207 24 = 8099272355050175924110996 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_25 : alphaPart 207 25 = 7320373364205479567597353 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_26 : alphaPart 207 26 = 7861076056298971800263446 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_27 : alphaPart 207 27 = 7451766701516850031533575 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_28 : alphaPart 207 28 = 6209332256121659906168588 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_29 : alphaPart 207 29 = 6692706644651579190445854 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_30 : alphaPart 207 30 = 5890078784350670522753249 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_31 : alphaPart 207 31 = 6299018204387474554946135 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_32 : alphaPart 207 32 = 6078483708949459665254002 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_33 : alphaPart 207 33 = 7270888771363193880455085 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_34 : alphaPart 207 34 = 6414270236517817634951590 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_35 : alphaPart 207 35 = 5330299058989200613315973 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_36 : alphaPart 207 36 = 3438390532748975528999620 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_37 : alphaPart 207 37 = 7014423367461010568637852 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_38 : alphaPart 207 38 = 5959210825529133688277935 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_39 : alphaPart 207 39 = 6332325881410106420457997 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_40 : alphaPart 207 40 = 5990355794472076947504233 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_41 : alphaPart 207 41 = 6215355984544456046925243 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_42 : alphaPart 207 42 = 6110191674917817207356558 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_43 : alphaPart 207 43 = 6607111185818161746696242 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_44 : alphaPart 207 44 = 5752148201261868769256846 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_45 : alphaPart 207 45 = 7984247618130496028334077 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_46 : alphaPart 207 46 = 4760552802273623131360608 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_47 : alphaPart 207 47 = 7695708027282167524186797 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_48 : alphaPart 207 48 = 8013258613514542589769140 := by
  rw [alpha_special_eq_207]
  decide +kernel
theorem alpha_part_207_49 : alphaPart 207 49 = 5144835136499041994555130 := by
  rw [alpha_special_eq_207]
  decide +kernel

def alphaValues207 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5420029406958783199702018 else (if b < 2 then 7364226319067615018968634 else 6529093877751617997142997)) else (if b < 4 then 6614293535788931873341849 else (if b < 5 then 6152744231831526359733187 else 5499290393032833036436600))) else (if b < 9 then (if b < 7 then 6068158540274022802275640 else (if b < 8 then 5295773550567747374037568 else 6470939317599112722761730)) else (if b < 10 then 7246599152459111047407765 else (if b < 11 then 4899536665174052687177129 else 6644831705256390838014760)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5316443670123524476880986 else (if b < 14 then 6278179216928531897050871 else 6299135850974759944459956)) else (if b < 16 then 5809622990501611533031043 else (if b < 17 then 5208288550116001257826326 else 7126678172061117083748910))) else (if b < 21 then (if b < 19 then 5622450616759188127488041 else (if b < 20 then 5859085163837443867074013 else 5658530958986060140738113)) else (if b < 23 then (if b < 22 then 6608210074422499216922479 else 6598542492838360563694470) else (if b < 24 then 6201646441966788909043137 else 8099272355050175924110996))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7320373364205479567597353 else (if b < 27 then 7861076056298971800263446 else 7451766701516850031533575)) else (if b < 29 then 6209332256121659906168588 else (if b < 30 then 6692706644651579190445854 else 5890078784350670522753249))) else (if b < 34 then (if b < 32 then 6299018204387474554946135 else (if b < 33 then 6078483708949459665254002 else 7270888771363193880455085)) else (if b < 35 then 6414270236517817634951590 else (if b < 36 then 5330299058989200613315973 else 3438390532748975528999620)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7014423367461010568637852 else (if b < 39 then 5959210825529133688277935 else 6332325881410106420457997)) else (if b < 41 then 5990355794472076947504233 else (if b < 42 then 6215355984544456046925243 else 6110191674917817207356558))) else (if b < 46 then (if b < 44 then 6607111185818161746696242 else (if b < 45 then 5752148201261868769256846 else 7984247618130496028334077)) else (if b < 48 then (if b < 47 then 4760552802273623131360608 else 7695708027282167524186797) else (if b < 49 then 8013258613514542589769140 else 5144835136499041994555130))))))

theorem alpha_row_207 : alphaRow 207 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 207 380000000000000000000000000 alphaValues207
  · intro b
    fin_cases b
    · exact alpha_part_207_0
    · exact alpha_part_207_1
    · exact alpha_part_207_2
    · exact alpha_part_207_3
    · exact alpha_part_207_4
    · exact alpha_part_207_5
    · exact alpha_part_207_6
    · exact alpha_part_207_7
    · exact alpha_part_207_8
    · exact alpha_part_207_9
    · exact alpha_part_207_10
    · exact alpha_part_207_11
    · exact alpha_part_207_12
    · exact alpha_part_207_13
    · exact alpha_part_207_14
    · exact alpha_part_207_15
    · exact alpha_part_207_16
    · exact alpha_part_207_17
    · exact alpha_part_207_18
    · exact alpha_part_207_19
    · exact alpha_part_207_20
    · exact alpha_part_207_21
    · exact alpha_part_207_22
    · exact alpha_part_207_23
    · exact alpha_part_207_24
    · exact alpha_part_207_25
    · exact alpha_part_207_26
    · exact alpha_part_207_27
    · exact alpha_part_207_28
    · exact alpha_part_207_29
    · exact alpha_part_207_30
    · exact alpha_part_207_31
    · exact alpha_part_207_32
    · exact alpha_part_207_33
    · exact alpha_part_207_34
    · exact alpha_part_207_35
    · exact alpha_part_207_36
    · exact alpha_part_207_37
    · exact alpha_part_207_38
    · exact alpha_part_207_39
    · exact alpha_part_207_40
    · exact alpha_part_207_41
    · exact alpha_part_207_42
    · exact alpha_part_207_43
    · exact alpha_part_207_44
    · exact alpha_part_207_45
    · exact alpha_part_207_46
    · exact alpha_part_207_47
    · exact alpha_part_207_48
    · exact alpha_part_207_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
