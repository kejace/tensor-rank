module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized222 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178998653616144898268394612 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_222 (col : Nat) : specialized222 col = jrNat 222 col := by
  rfl

def alphaSpecial222 (b : Nat) : Nat :=
  sumNat (fun j => (specialized222 (20*b+j) - if 222 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_222 (b : Nat) : alphaPart 222 b = alphaSpecial222 b := by
  unfold alphaPart alphaSpecial222
  simp only [specialized_correct_222]

theorem alpha_part_222_0 : alphaPart 222 0 = 6487819939466373075136344 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_1 : alphaPart 222 1 = 5032737684573977354355690 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_2 : alphaPart 222 2 = 5369837176565074632101549 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_3 : alphaPart 222 3 = 6014916563440806007708678 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_4 : alphaPart 222 4 = 5472228938907675664777401 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_5 : alphaPart 222 5 = 6740234519283303320282325 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_6 : alphaPart 222 6 = 5752957669549888649360659 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_7 : alphaPart 222 7 = 5024290064794236969281855 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_8 : alphaPart 222 8 = 4594109966611655379955530 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_9 : alphaPart 222 9 = 4615730916065111125290639 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_10 : alphaPart 222 10 = 4808339248829585355222625 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_11 : alphaPart 222 11 = 4521210945794837532686247 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_12 : alphaPart 222 12 = 4333966282189630208857884 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_13 : alphaPart 222 13 = 5812587745708598248709325 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_14 : alphaPart 222 14 = 4728061734457259516585813 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_15 : alphaPart 222 15 = 4316844964851994657281350 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_16 : alphaPart 222 16 = 5937899632943400825159584 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_17 : alphaPart 222 17 = 5559952187910267296357035 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_18 : alphaPart 222 18 = 5602927765787785368588224 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_19 : alphaPart 222 19 = 5978473192935153158468724 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_20 : alphaPart 222 20 = 4307772021442768950991782 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_21 : alphaPart 222 21 = 4821701354883714346672692 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_22 : alphaPart 222 22 = 5306298237931766108298674 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_23 : alphaPart 222 23 = 6224303863923846863220586 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_24 : alphaPart 222 24 = 4340221766301043407991476 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_25 : alphaPart 222 25 = 4580826840434579501598397 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_26 : alphaPart 222 26 = 3484772599243846144884376 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_27 : alphaPart 222 27 = 6083662685978344584074177 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_28 : alphaPart 222 28 = 4270689176538618309994234 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_29 : alphaPart 222 29 = 4853437790791076959530130 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_30 : alphaPart 222 30 = 3668192507445277482498889 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_31 : alphaPart 222 31 = 5009892096571712157889003 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_32 : alphaPart 222 32 = 4552372048443170923840633 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_33 : alphaPart 222 33 = 5423755792857583679701383 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_34 : alphaPart 222 34 = 4447585717075684752014142 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_35 : alphaPart 222 35 = 5770005784944635706923806 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_36 : alphaPart 222 36 = 4810361491542451641608938 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_37 : alphaPart 222 37 = 6880177200564725431155863 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_38 : alphaPart 222 38 = 4979444262793645682970841 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_39 : alphaPart 222 39 = 4582771343854461593260566 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_40 : alphaPart 222 40 = 5193316550330657376981693 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_41 : alphaPart 222 41 = 5822931789555150661896054 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_42 : alphaPart 222 42 = 4382560361082169409963148 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_43 : alphaPart 222 43 = 3811564332154752722969016 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_44 : alphaPart 222 44 = 5481147100088624891699731 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_45 : alphaPart 222 45 = 4411749482876951384339945 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_46 : alphaPart 222 46 = 3988693110947578495044463 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_47 : alphaPart 222 47 = 5495832785496174600665034 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_48 : alphaPart 222 48 = 4769005464606740036393365 := by
  rw [alpha_special_eq_222]
  decide +kernel
theorem alpha_part_222_49 : alphaPart 222 49 = 4890517035767284729757592 := by
  rw [alpha_special_eq_222]
  decide +kernel

def alphaValues222 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6487819939466373075136344 else (if b < 2 then 5032737684573977354355690 else 5369837176565074632101549)) else (if b < 4 then 6014916563440806007708678 else (if b < 5 then 5472228938907675664777401 else 6740234519283303320282325))) else (if b < 9 then (if b < 7 then 5752957669549888649360659 else (if b < 8 then 5024290064794236969281855 else 4594109966611655379955530)) else (if b < 10 then 4615730916065111125290639 else (if b < 11 then 4808339248829585355222625 else 4521210945794837532686247)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4333966282189630208857884 else (if b < 14 then 5812587745708598248709325 else 4728061734457259516585813)) else (if b < 16 then 4316844964851994657281350 else (if b < 17 then 5937899632943400825159584 else 5559952187910267296357035))) else (if b < 21 then (if b < 19 then 5602927765787785368588224 else (if b < 20 then 5978473192935153158468724 else 4307772021442768950991782)) else (if b < 23 then (if b < 22 then 4821701354883714346672692 else 5306298237931766108298674) else (if b < 24 then 6224303863923846863220586 else 4340221766301043407991476))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4580826840434579501598397 else (if b < 27 then 3484772599243846144884376 else 6083662685978344584074177)) else (if b < 29 then 4270689176538618309994234 else (if b < 30 then 4853437790791076959530130 else 3668192507445277482498889))) else (if b < 34 then (if b < 32 then 5009892096571712157889003 else (if b < 33 then 4552372048443170923840633 else 5423755792857583679701383)) else (if b < 35 then 4447585717075684752014142 else (if b < 36 then 5770005784944635706923806 else 4810361491542451641608938)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6880177200564725431155863 else (if b < 39 then 4979444262793645682970841 else 4582771343854461593260566)) else (if b < 41 then 5193316550330657376981693 else (if b < 42 then 5822931789555150661896054 else 4382560361082169409963148))) else (if b < 46 then (if b < 44 then 3811564332154752722969016 else (if b < 45 then 5481147100088624891699731 else 4411749482876951384339945)) else (if b < 48 then (if b < 47 then 3988693110947578495044463 else 5495832785496174600665034) else (if b < 49 then 4769005464606740036393365 else 4890517035767284729757592))))))

theorem alpha_row_222 : alphaRow 222 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 222 380000000000000000000000000 alphaValues222
  · intro b
    fin_cases b
    · exact alpha_part_222_0
    · exact alpha_part_222_1
    · exact alpha_part_222_2
    · exact alpha_part_222_3
    · exact alpha_part_222_4
    · exact alpha_part_222_5
    · exact alpha_part_222_6
    · exact alpha_part_222_7
    · exact alpha_part_222_8
    · exact alpha_part_222_9
    · exact alpha_part_222_10
    · exact alpha_part_222_11
    · exact alpha_part_222_12
    · exact alpha_part_222_13
    · exact alpha_part_222_14
    · exact alpha_part_222_15
    · exact alpha_part_222_16
    · exact alpha_part_222_17
    · exact alpha_part_222_18
    · exact alpha_part_222_19
    · exact alpha_part_222_20
    · exact alpha_part_222_21
    · exact alpha_part_222_22
    · exact alpha_part_222_23
    · exact alpha_part_222_24
    · exact alpha_part_222_25
    · exact alpha_part_222_26
    · exact alpha_part_222_27
    · exact alpha_part_222_28
    · exact alpha_part_222_29
    · exact alpha_part_222_30
    · exact alpha_part_222_31
    · exact alpha_part_222_32
    · exact alpha_part_222_33
    · exact alpha_part_222_34
    · exact alpha_part_222_35
    · exact alpha_part_222_36
    · exact alpha_part_222_37
    · exact alpha_part_222_38
    · exact alpha_part_222_39
    · exact alpha_part_222_40
    · exact alpha_part_222_41
    · exact alpha_part_222_42
    · exact alpha_part_222_43
    · exact alpha_part_222_44
    · exact alpha_part_222_45
    · exact alpha_part_222_46
    · exact alpha_part_222_47
    · exact alpha_part_222_48
    · exact alpha_part_222_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
