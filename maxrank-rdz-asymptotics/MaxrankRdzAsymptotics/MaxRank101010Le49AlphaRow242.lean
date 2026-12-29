module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized242 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177389497032783064933310730 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_242 (col : Nat) : specialized242 col = jrNat 242 col := by
  rfl

def alphaSpecial242 (b : Nat) : Nat :=
  sumNat (fun j => (specialized242 (20*b+j) - if 242 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_242 (b : Nat) : alphaPart 242 b = alphaSpecial242 b := by
  unfold alphaPart alphaSpecial242
  simp only [specialized_correct_242]

theorem alpha_part_242_0 : alphaPart 242 0 = 5921963774208793871436288 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_1 : alphaPart 242 1 = 6894437789202757534281727 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_2 : alphaPart 242 2 = 7417115879604944338549070 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_3 : alphaPart 242 3 = 5028294489191296899933066 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_4 : alphaPart 242 4 = 6406813578126550735649747 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_5 : alphaPart 242 5 = 6504807969253106057970460 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_6 : alphaPart 242 6 = 5802275084895276921405699 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_7 : alphaPart 242 7 = 5751959665613527913562756 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_8 : alphaPart 242 8 = 6027595702151022225265296 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_9 : alphaPart 242 9 = 5503745647929619327254584 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_10 : alphaPart 242 10 = 5534060373196830445618688 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_11 : alphaPart 242 11 = 5302089812095524926315243 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_12 : alphaPart 242 12 = 7262874788495722821585285 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_13 : alphaPart 242 13 = 5647821462943572171872368 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_14 : alphaPart 242 14 = 6434389671090493409716263 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_15 : alphaPart 242 15 = 4605582527189938390447730 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_16 : alphaPart 242 16 = 5082191599589199040450022 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_17 : alphaPart 242 17 = 6780875972822825739758826 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_18 : alphaPart 242 18 = 5111963838772700529665633 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_19 : alphaPart 242 19 = 5184317049881133385582099 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_20 : alphaPart 242 20 = 6157842520140940340350164 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_21 : alphaPart 242 21 = 4793153820432699428627750 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_22 : alphaPart 242 22 = 6414024854313014107809704 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_23 : alphaPart 242 23 = 5454659978719185693383723 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_24 : alphaPart 242 24 = 6633772719826127068596938 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_25 : alphaPart 242 25 = 4454257835824322438161583 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_26 : alphaPart 242 26 = 6230922327192158745633011 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_27 : alphaPart 242 27 = 5121740926317020523218050 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_28 : alphaPart 242 28 = 4986042227404994046974108 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_29 : alphaPart 242 29 = 6148123962444296482354240 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_30 : alphaPart 242 30 = 5463848587817656554647832 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_31 : alphaPart 242 31 = 4937465701821516267191114 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_32 : alphaPart 242 32 = 7741166587621178464910555 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_33 : alphaPart 242 33 = 7609704081638189278719281 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_34 : alphaPart 242 34 = 5833753567867586538159494 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_35 : alphaPart 242 35 = 5526615240409233469311410 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_36 : alphaPart 242 36 = 5477059369258727582898401 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_37 : alphaPart 242 37 = 5551020088950919609812868 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_38 : alphaPart 242 38 = 4756387909190579942990545 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_39 : alphaPart 242 39 = 5270710409776823744728339 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_40 : alphaPart 242 40 = 6332998810421005416668918 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_41 : alphaPart 242 41 = 5821697114105285740736338 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_42 : alphaPart 242 42 = 6873306159599612879057342 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_43 : alphaPart 242 43 = 9368669776364591894514590 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_44 : alphaPart 242 44 = 6125089551319564821789999 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_45 : alphaPart 242 45 = 6615592847642383416754033 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_46 : alphaPart 242 46 = 5743618265302498411273379 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_47 : alphaPart 242 47 = 5135040532293295642452576 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_48 : alphaPart 242 48 = 3440285462889049031636945 := by
  rw [alpha_special_eq_242]
  decide +kernel
theorem alpha_part_242_49 : alphaPart 242 49 = 4198478711628314041253465 := by
  rw [alpha_special_eq_242]
  decide +kernel

def alphaValues242 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5921963774208793871436288 else (if b < 2 then 6894437789202757534281727 else 7417115879604944338549070)) else (if b < 4 then 5028294489191296899933066 else (if b < 5 then 6406813578126550735649747 else 6504807969253106057970460))) else (if b < 9 then (if b < 7 then 5802275084895276921405699 else (if b < 8 then 5751959665613527913562756 else 6027595702151022225265296)) else (if b < 10 then 5503745647929619327254584 else (if b < 11 then 5534060373196830445618688 else 5302089812095524926315243)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7262874788495722821585285 else (if b < 14 then 5647821462943572171872368 else 6434389671090493409716263)) else (if b < 16 then 4605582527189938390447730 else (if b < 17 then 5082191599589199040450022 else 6780875972822825739758826))) else (if b < 21 then (if b < 19 then 5111963838772700529665633 else (if b < 20 then 5184317049881133385582099 else 6157842520140940340350164)) else (if b < 23 then (if b < 22 then 4793153820432699428627750 else 6414024854313014107809704) else (if b < 24 then 5454659978719185693383723 else 6633772719826127068596938))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4454257835824322438161583 else (if b < 27 then 6230922327192158745633011 else 5121740926317020523218050)) else (if b < 29 then 4986042227404994046974108 else (if b < 30 then 6148123962444296482354240 else 5463848587817656554647832))) else (if b < 34 then (if b < 32 then 4937465701821516267191114 else (if b < 33 then 7741166587621178464910555 else 7609704081638189278719281)) else (if b < 35 then 5833753567867586538159494 else (if b < 36 then 5526615240409233469311410 else 5477059369258727582898401)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5551020088950919609812868 else (if b < 39 then 4756387909190579942990545 else 5270710409776823744728339)) else (if b < 41 then 6332998810421005416668918 else (if b < 42 then 5821697114105285740736338 else 6873306159599612879057342))) else (if b < 46 then (if b < 44 then 9368669776364591894514590 else (if b < 45 then 6125089551319564821789999 else 6615592847642383416754033)) else (if b < 48 then (if b < 47 then 5743618265302498411273379 else 5135040532293295642452576) else (if b < 49 then 3440285462889049031636945 else 4198478711628314041253465))))))

theorem alpha_row_242 : alphaRow 242 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 242 380000000000000000000000000 alphaValues242
  · intro b
    fin_cases b
    · exact alpha_part_242_0
    · exact alpha_part_242_1
    · exact alpha_part_242_2
    · exact alpha_part_242_3
    · exact alpha_part_242_4
    · exact alpha_part_242_5
    · exact alpha_part_242_6
    · exact alpha_part_242_7
    · exact alpha_part_242_8
    · exact alpha_part_242_9
    · exact alpha_part_242_10
    · exact alpha_part_242_11
    · exact alpha_part_242_12
    · exact alpha_part_242_13
    · exact alpha_part_242_14
    · exact alpha_part_242_15
    · exact alpha_part_242_16
    · exact alpha_part_242_17
    · exact alpha_part_242_18
    · exact alpha_part_242_19
    · exact alpha_part_242_20
    · exact alpha_part_242_21
    · exact alpha_part_242_22
    · exact alpha_part_242_23
    · exact alpha_part_242_24
    · exact alpha_part_242_25
    · exact alpha_part_242_26
    · exact alpha_part_242_27
    · exact alpha_part_242_28
    · exact alpha_part_242_29
    · exact alpha_part_242_30
    · exact alpha_part_242_31
    · exact alpha_part_242_32
    · exact alpha_part_242_33
    · exact alpha_part_242_34
    · exact alpha_part_242_35
    · exact alpha_part_242_36
    · exact alpha_part_242_37
    · exact alpha_part_242_38
    · exact alpha_part_242_39
    · exact alpha_part_242_40
    · exact alpha_part_242_41
    · exact alpha_part_242_42
    · exact alpha_part_242_43
    · exact alpha_part_242_44
    · exact alpha_part_242_45
    · exact alpha_part_242_46
    · exact alpha_part_242_47
    · exact alpha_part_242_48
    · exact alpha_part_242_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
