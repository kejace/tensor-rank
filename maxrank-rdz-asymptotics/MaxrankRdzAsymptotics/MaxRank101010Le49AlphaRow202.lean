module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized202 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1087780451761028334606771 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r982 col / rDen col % 65536))) + (1061811244677573965698036 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r992 col / rDen col % 65536))) + (1173284491718217914929825 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1002 col / rDen col % 65536))) + (1217332645537858658535670 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1012 col / rDen col % 65536))) + (1366763731625032677799258 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1022 col / rDen col % 65536))) + (1127553448970847587736320 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1032 col / rDen col % 65536))) + (1261578564950029490411878 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1042 col / rDen col % 65536))) + (1298529668135532023321728 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1052 col / rDen col % 65536))) + (1327448102624693975233432 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1062 col / rDen col % 65536))) + (1171908560645059014190259 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1072 col / rDen col % 65536))) + (1272037271550939283786456 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1082 col / rDen col % 65536))) + (1170841313032490501856532 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1092 col / rDen col % 65536))) + (1245141795261827794563705 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1102 col / rDen col % 65536))) + (1119800679301679646022052 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1112 col / rDen col % 65536))) + (1105697464324694697659056 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1122 col / rDen col % 65536))) + (1254194475907143841884552 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1132 col / rDen col % 65536))) + (1190668615472368910764475 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1142 col / rDen col % 65536))) + (1249566616272826120388032 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1152 col / rDen col % 65536))) + (1251651267166892794275056 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1162 col / rDen col % 65536))) + (1220897310372316890195856 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1172 col / rDen col % 65536))) + (1225920132973717140480988 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1182 col / rDen col % 65536))) + (1174670226847719902142312 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1192 col / rDen col % 65536))) + (1188851400855569177600766 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1202 col / rDen col % 65536))) + (1164102705932543672992754 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1212 col / rDen col % 65536))) + (1170205246514967469487581 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1222 col / rDen col % 65536))) + (1092679635682067609971258 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1232 col / rDen col % 65536))) + (1276379378978908514432706 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1242 col / rDen col % 65536))) + (1220836710063171538947327 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1252 col / rDen col % 65536))) + (1274921020141398428891938 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1262 col / rDen col % 65536))) + (1218957799319750670993528 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1272 col / rDen col % 65536))) + (1237085869058012999278696 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1282 col / rDen col % 65536))) + (1136073792086339022928694 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1292 col / rDen col % 65536))) + (1235938630834182312803308 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1302 col / rDen col % 65536))) + (1230951367178488936989976 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1312 col / rDen col % 65536))) + (1277778784663886504049664 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1322 col / rDen col % 65536))) + (1306752527397033269957096 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1332 col / rDen col % 65536))) + (1142508084855595138110128 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1342 col / rDen col % 65536))) + (1168920146498664555102713 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1352 col / rDen col % 65536))) + (1186515603564162272770651 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1362 col / rDen col % 65536))) + (1255049269316117250683544 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1372 col / rDen col % 65536))) + (1276965009416776195229386 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1382 col / rDen col % 65536))) + (1326163507854398185164304 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1392 col / rDen col % 65536))) + (1126738198433646595729553 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1402 col / rDen col % 65536))) + (1220757724732810769047788 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1412 col / rDen col % 65536))) + (1394531544704980416903948 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1422 col / rDen col % 65536))) + (1121571854809343169119546 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1432 col / rDen col % 65536))) + (1231985342223768361282176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1442 col / rDen col % 65536))) + (1234539747662837298679408 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1452 col / rDen col % 65536))) + (1128572322168379473126196 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177121214067631996840635735 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_202 (col : Nat) : specialized202 col = jrNat 202 col := by
  rfl

def alphaSpecial202 (b : Nat) : Nat :=
  sumNat (fun j => (specialized202 (20*b+j) - if 202 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_202 (b : Nat) : alphaPart 202 b = alphaSpecial202 b := by
  unfold alphaPart alphaSpecial202
  simp only [specialized_correct_202]

theorem alpha_part_202_0 : alphaPart 202 0 = 5533843863038857335612692 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_1 : alphaPart 202 1 = 5323259658258583804560974 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_2 : alphaPart 202 2 = 5997099270951901762345375 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_3 : alphaPart 202 3 = 4581060327084654990504742 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_4 : alphaPart 202 4 = 5357904707381398891339979 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_5 : alphaPart 202 5 = 6755197090155541133097925 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_6 : alphaPart 202 6 = 6308024189922245472991128 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_7 : alphaPart 202 7 = 4951392345043996476704820 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_8 : alphaPart 202 8 = 4386692252590596838431719 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_9 : alphaPart 202 9 = 4808143161094645669101885 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_10 : alphaPart 202 10 = 6612837105332136201872759 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_11 : alphaPart 202 11 = 4536155592819276414827755 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_12 : alphaPart 202 12 = 4380659310252021165771657 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_13 : alphaPart 202 13 = 5113280432802854572658139 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_14 : alphaPart 202 14 = 3859311654111675499368566 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_15 : alphaPart 202 15 = 3961629750182557045688662 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_16 : alphaPart 202 16 = 5846748749241058048719470 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_17 : alphaPart 202 17 = 6289583837459567809054201 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_18 : alphaPart 202 18 = 4269930929477465515647911 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_19 : alphaPart 202 19 = 5586113678870087213845385 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_20 : alphaPart 202 20 = 5570054149491392083790555 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_21 : alphaPart 202 21 = 6183566613787191338827041 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_22 : alphaPart 202 22 = 5253099907814265687658279 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_23 : alphaPart 202 23 = 3602080022185803863740783 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_24 : alphaPart 202 24 = 3274780588410212165892378 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_25 : alphaPart 202 25 = 5370548137715864668847972 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_26 : alphaPart 202 26 = 6155470440994123930970234 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_27 : alphaPart 202 27 = 7276731292563907195424763 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_28 : alphaPart 202 28 = 4693423825745112699620818 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_29 : alphaPart 202 29 = 5836233702760684766258113 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_30 : alphaPart 202 30 = 6018446149807071301751009 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_31 : alphaPart 202 31 = 4893185185995689486466396 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_32 : alphaPart 202 32 = 4187084972751437776547469 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_33 : alphaPart 202 33 = 3770376739142054869356804 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_34 : alphaPart 202 34 = 4818153424617301053129300 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_35 : alphaPart 202 35 = 4937894861529142208585465 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_36 : alphaPart 202 36 = 3796181508308745909284527 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_37 : alphaPart 202 37 = 5521946545771869668831781 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_38 : alphaPart 202 38 = 7478587785209238371200072 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_39 : alphaPart 202 39 = 4778622681950587419581572 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_40 : alphaPart 202 40 = 4790663083207498296192720 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_41 : alphaPart 202 41 = 6071749359375497836640872 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_42 : alphaPart 202 42 = 5740630556186280891253305 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_43 : alphaPart 202 43 = 4466650243463583557967444 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_44 : alphaPart 202 44 = 6692115941194641809797558 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_45 : alphaPart 202 45 = 4689441784229699913899441 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_46 : alphaPart 202 46 = 4494511546222914890544650 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_47 : alphaPart 202 47 = 3852666918004845865314477 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_48 : alphaPart 202 48 = 5536289367659810600686965 := by
  rw [alpha_special_eq_202]
  decide +kernel
theorem alpha_part_202_49 : alphaPart 202 49 = 5830960498176501674816053 := by
  rw [alpha_special_eq_202]
  decide +kernel

def alphaValues202 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5533843863038857335612692 else (if b < 2 then 5323259658258583804560974 else 5997099270951901762345375)) else (if b < 4 then 4581060327084654990504742 else (if b < 5 then 5357904707381398891339979 else 6755197090155541133097925))) else (if b < 9 then (if b < 7 then 6308024189922245472991128 else (if b < 8 then 4951392345043996476704820 else 4386692252590596838431719)) else (if b < 10 then 4808143161094645669101885 else (if b < 11 then 6612837105332136201872759 else 4536155592819276414827755)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4380659310252021165771657 else (if b < 14 then 5113280432802854572658139 else 3859311654111675499368566)) else (if b < 16 then 3961629750182557045688662 else (if b < 17 then 5846748749241058048719470 else 6289583837459567809054201))) else (if b < 21 then (if b < 19 then 4269930929477465515647911 else (if b < 20 then 5586113678870087213845385 else 5570054149491392083790555)) else (if b < 23 then (if b < 22 then 6183566613787191338827041 else 5253099907814265687658279) else (if b < 24 then 3602080022185803863740783 else 3274780588410212165892378))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5370548137715864668847972 else (if b < 27 then 6155470440994123930970234 else 7276731292563907195424763)) else (if b < 29 then 4693423825745112699620818 else (if b < 30 then 5836233702760684766258113 else 6018446149807071301751009))) else (if b < 34 then (if b < 32 then 4893185185995689486466396 else (if b < 33 then 4187084972751437776547469 else 3770376739142054869356804)) else (if b < 35 then 4818153424617301053129300 else (if b < 36 then 4937894861529142208585465 else 3796181508308745909284527)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5521946545771869668831781 else (if b < 39 then 7478587785209238371200072 else 4778622681950587419581572)) else (if b < 41 then 4790663083207498296192720 else (if b < 42 then 6071749359375497836640872 else 5740630556186280891253305))) else (if b < 46 then (if b < 44 then 4466650243463583557967444 else (if b < 45 then 6692115941194641809797558 else 4689441784229699913899441)) else (if b < 48 then (if b < 47 then 4494511546222914890544650 else 3852666918004845865314477) else (if b < 49 then 5536289367659810600686965 else 5830960498176501674816053))))))

theorem alpha_row_202 : alphaRow 202 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 202 380000000000000000000000000 alphaValues202
  · intro b
    fin_cases b
    · exact alpha_part_202_0
    · exact alpha_part_202_1
    · exact alpha_part_202_2
    · exact alpha_part_202_3
    · exact alpha_part_202_4
    · exact alpha_part_202_5
    · exact alpha_part_202_6
    · exact alpha_part_202_7
    · exact alpha_part_202_8
    · exact alpha_part_202_9
    · exact alpha_part_202_10
    · exact alpha_part_202_11
    · exact alpha_part_202_12
    · exact alpha_part_202_13
    · exact alpha_part_202_14
    · exact alpha_part_202_15
    · exact alpha_part_202_16
    · exact alpha_part_202_17
    · exact alpha_part_202_18
    · exact alpha_part_202_19
    · exact alpha_part_202_20
    · exact alpha_part_202_21
    · exact alpha_part_202_22
    · exact alpha_part_202_23
    · exact alpha_part_202_24
    · exact alpha_part_202_25
    · exact alpha_part_202_26
    · exact alpha_part_202_27
    · exact alpha_part_202_28
    · exact alpha_part_202_29
    · exact alpha_part_202_30
    · exact alpha_part_202_31
    · exact alpha_part_202_32
    · exact alpha_part_202_33
    · exact alpha_part_202_34
    · exact alpha_part_202_35
    · exact alpha_part_202_36
    · exact alpha_part_202_37
    · exact alpha_part_202_38
    · exact alpha_part_202_39
    · exact alpha_part_202_40
    · exact alpha_part_202_41
    · exact alpha_part_202_42
    · exact alpha_part_202_43
    · exact alpha_part_202_44
    · exact alpha_part_202_45
    · exact alpha_part_202_46
    · exact alpha_part_202_47
    · exact alpha_part_202_48
    · exact alpha_part_202_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
