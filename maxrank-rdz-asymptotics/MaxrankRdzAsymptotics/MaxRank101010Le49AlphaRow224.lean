module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized224 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224538641379619907146950 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r984 col / rDen col % 65536))) + (1537582445330622257180496 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r994 col / rDen col % 65536))) + (1273340017525943372323396 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1004 col / rDen col % 65536))) + (1196990462121188264932516 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1014 col / rDen col % 65536))) + (1232390783133150401113276 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1024 col / rDen col % 65536))) + (1274883418196443490754559 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1034 col / rDen col % 65536))) + (1098174760440878200487475 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1044 col / rDen col % 65536))) + (1163798910715551755858536 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1054 col / rDen col % 65536))) + (1179626914065454614425584 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1064 col / rDen col % 65536))) + (1222947615861664661805340 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1074 col / rDen col % 65536))) + (1001655309707041116037576 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1084 col / rDen col % 65536))) + (1210343823888846798365152 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1094 col / rDen col % 65536))) + (1316000921909281951229332 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1104 col / rDen col % 65536))) + (1217304610705215850758576 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1114 col / rDen col % 65536))) + (1158724550361548239908376 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1124 col / rDen col % 65536))) + (1074110338088565457422250 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1134 col / rDen col % 65536))) + (1249377542129722715302456 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1144 col / rDen col % 65536))) + (1269129793315003182838034 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1154 col / rDen col % 65536))) + (1323094163103400556103911 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1164 col / rDen col % 65536))) + (1102209979774492675172164 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1174 col / rDen col % 65536))) + (1234325700940835041562437 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1184 col / rDen col % 65536))) + (1181160505156002162531826 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1194 col / rDen col % 65536))) + (1019655983416126591080900 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1204 col / rDen col % 65536))) + (1147128202921877865671478 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1214 col / rDen col % 65536))) + (1272212800662591463117110 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1224 col / rDen col % 65536))) + (1304855212302921558815161 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1234 col / rDen col % 65536))) + (1214203733442703427846884 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1244 col / rDen col % 65536))) + (817589940425079720533986 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1254 col / rDen col % 65536))) + (852873490847381522379214 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1264 col / rDen col % 65536))) + (1215499670482309264344706 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1274 col / rDen col % 65536))) + (1117338148173872112149286 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1284 col / rDen col % 65536))) + (1269333431781908891843869 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1294 col / rDen col % 65536))) + (1356575230906096999893300 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1304 col / rDen col % 65536))) + (1238601165567487489769464 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1314 col / rDen col % 65536))) + (1209000904178160361631119 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1324 col / rDen col % 65536))) + (1323382176283709077031218 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1334 col / rDen col % 65536))) + (1302542216060559364397776 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1344 col / rDen col % 65536))) + (1114225910426783950292992 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1354 col / rDen col % 65536))) + (1214086064614802783710225 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1364 col / rDen col % 65536))) + (1238226104197905877060264 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1374 col / rDen col % 65536))) + (1156096353726476228642721 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1384 col / rDen col % 65536))) + (1210001334605512356757922 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1394 col / rDen col % 65536))) + (1174794141879727225507456 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1404 col / rDen col % 65536))) + (1034107926576262627075476 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1414 col / rDen col % 65536))) + (1222397691446762831620624 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1424 col / rDen col % 65536))) + (1215165827958887278088704 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1434 col / rDen col % 65536))) + (1206951305021978127755785 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1444 col / rDen col % 65536))) + (1215604032775030982193503 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1454 col / rDen col % 65536))) + (1244477011399720743267536 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177773836696813461248313841 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_224 (col : Nat) : specialized224 col = jrNat 224 col := by
  rfl

def alphaSpecial224 (b : Nat) : Nat :=
  sumNat (fun j => (specialized224 (20*b+j) - if 224 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_224 (b : Nat) : alphaPart 224 b = alphaSpecial224 b := by
  unfold alphaPart alphaSpecial224
  simp only [specialized_correct_224]

theorem alpha_part_224_0 : alphaPart 224 0 = 4219653368626970477907678 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_1 : alphaPart 224 1 = 5793210529755475657751512 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_2 : alphaPart 224 2 = 5260105185966134759014175 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_3 : alphaPart 224 3 = 4344053887687203880801942 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_4 : alphaPart 224 4 = 4614155357122467446570717 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_5 : alphaPart 224 5 = 3306855457042064791082918 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_6 : alphaPart 224 6 = 4787818388457577444536994 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_7 : alphaPart 224 7 = 5349244320473553809732078 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_8 : alphaPart 224 8 = 5502468573985682022900309 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_9 : alphaPart 224 9 = 4879261314987106912176047 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_10 : alphaPart 224 10 = 3339571579999685858560977 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_11 : alphaPart 224 11 = 5338020652497477055688474 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_12 : alphaPart 224 12 = 5171998138762367586152651 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_13 : alphaPart 224 13 = 5668960396743583706574865 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_14 : alphaPart 224 14 = 4818118795725428052144014 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_15 : alphaPart 224 15 = 8092078005909026144856086 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_16 : alphaPart 224 16 = 7630974065042289113234464 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_17 : alphaPart 224 17 = 5705508676182914345063070 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_18 : alphaPart 224 18 = 6559833367021221319054393 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_19 : alphaPart 224 19 = 5406515965825560336526734 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_20 : alphaPart 224 20 = 6487880042397944139329352 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_21 : alphaPart 224 21 = 5882612195770077163793557 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_22 : alphaPart 224 22 = 6701171775474556642569187 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_23 : alphaPart 224 23 = 6218199000272374358584876 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_24 : alphaPart 224 24 = 6598377820567751948424561 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_25 : alphaPart 224 25 = 6092916768590315635933438 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_26 : alphaPart 224 26 = 3180048461593516064309543 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_27 : alphaPart 224 27 = 5678507217570278801092754 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_28 : alphaPart 224 28 = 4798989299214490941382957 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_29 : alphaPart 224 29 = 5244303561894834514211576 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_30 : alphaPart 224 30 = 5775251688715870689364640 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_31 : alphaPart 224 31 = 5269121919165572776664757 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_32 : alphaPart 224 32 = 5474020888618739964456369 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_33 : alphaPart 224 33 = 6289166967534890860775886 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_34 : alphaPart 224 34 = 7087054186309469441824719 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_35 : alphaPart 224 35 = 7219291846238688179697674 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_36 : alphaPart 224 36 = 6549860248307961632470236 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_37 : alphaPart 224 37 = 5158692699435904965626865 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_38 : alphaPart 224 38 = 5744486669410883161689548 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_39 : alphaPart 224 39 = 4959167086400507387663200 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_40 : alphaPart 224 40 = 5493926582923363380344501 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_41 : alphaPart 224 41 = 7538580877780608249887026 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_42 : alphaPart 224 42 = 4804681607818474304412949 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_43 : alphaPart 224 43 = 5599590384313616582289070 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_44 : alphaPart 224 44 = 5536261876562958740236209 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_45 : alphaPart 224 45 = 5720099116455197945265448 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_46 : alphaPart 224 46 = 5817858290195869679930250 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_47 : alphaPart 224 47 = 5320380049239363556621050 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_48 : alphaPart 224 48 = 5879030291689498313142300 := by
  rw [alpha_special_eq_224]
  decide +kernel
theorem alpha_part_224_49 : alphaPart 224 49 = 6208628694976080046192041 := by
  rw [alpha_special_eq_224]
  decide +kernel

def alphaValues224 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4219653368626970477907678 else (if b < 2 then 5793210529755475657751512 else 5260105185966134759014175)) else (if b < 4 then 4344053887687203880801942 else (if b < 5 then 4614155357122467446570717 else 3306855457042064791082918))) else (if b < 9 then (if b < 7 then 4787818388457577444536994 else (if b < 8 then 5349244320473553809732078 else 5502468573985682022900309)) else (if b < 10 then 4879261314987106912176047 else (if b < 11 then 3339571579999685858560977 else 5338020652497477055688474)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5171998138762367586152651 else (if b < 14 then 5668960396743583706574865 else 4818118795725428052144014)) else (if b < 16 then 8092078005909026144856086 else (if b < 17 then 7630974065042289113234464 else 5705508676182914345063070))) else (if b < 21 then (if b < 19 then 6559833367021221319054393 else (if b < 20 then 5406515965825560336526734 else 6487880042397944139329352)) else (if b < 23 then (if b < 22 then 5882612195770077163793557 else 6701171775474556642569187) else (if b < 24 then 6218199000272374358584876 else 6598377820567751948424561))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6092916768590315635933438 else (if b < 27 then 3180048461593516064309543 else 5678507217570278801092754)) else (if b < 29 then 4798989299214490941382957 else (if b < 30 then 5244303561894834514211576 else 5775251688715870689364640))) else (if b < 34 then (if b < 32 then 5269121919165572776664757 else (if b < 33 then 5474020888618739964456369 else 6289166967534890860775886)) else (if b < 35 then 7087054186309469441824719 else (if b < 36 then 7219291846238688179697674 else 6549860248307961632470236)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5158692699435904965626865 else (if b < 39 then 5744486669410883161689548 else 4959167086400507387663200)) else (if b < 41 then 5493926582923363380344501 else (if b < 42 then 7538580877780608249887026 else 4804681607818474304412949))) else (if b < 46 then (if b < 44 then 5599590384313616582289070 else (if b < 45 then 5536261876562958740236209 else 5720099116455197945265448)) else (if b < 48 then (if b < 47 then 5817858290195869679930250 else 5320380049239363556621050) else (if b < 49 then 5879030291689498313142300 else 6208628694976080046192041))))))

theorem alpha_row_224 : alphaRow 224 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 224 380000000000000000000000000 alphaValues224
  · intro b
    fin_cases b
    · exact alpha_part_224_0
    · exact alpha_part_224_1
    · exact alpha_part_224_2
    · exact alpha_part_224_3
    · exact alpha_part_224_4
    · exact alpha_part_224_5
    · exact alpha_part_224_6
    · exact alpha_part_224_7
    · exact alpha_part_224_8
    · exact alpha_part_224_9
    · exact alpha_part_224_10
    · exact alpha_part_224_11
    · exact alpha_part_224_12
    · exact alpha_part_224_13
    · exact alpha_part_224_14
    · exact alpha_part_224_15
    · exact alpha_part_224_16
    · exact alpha_part_224_17
    · exact alpha_part_224_18
    · exact alpha_part_224_19
    · exact alpha_part_224_20
    · exact alpha_part_224_21
    · exact alpha_part_224_22
    · exact alpha_part_224_23
    · exact alpha_part_224_24
    · exact alpha_part_224_25
    · exact alpha_part_224_26
    · exact alpha_part_224_27
    · exact alpha_part_224_28
    · exact alpha_part_224_29
    · exact alpha_part_224_30
    · exact alpha_part_224_31
    · exact alpha_part_224_32
    · exact alpha_part_224_33
    · exact alpha_part_224_34
    · exact alpha_part_224_35
    · exact alpha_part_224_36
    · exact alpha_part_224_37
    · exact alpha_part_224_38
    · exact alpha_part_224_39
    · exact alpha_part_224_40
    · exact alpha_part_224_41
    · exact alpha_part_224_42
    · exact alpha_part_224_43
    · exact alpha_part_224_44
    · exact alpha_part_224_45
    · exact alpha_part_224_46
    · exact alpha_part_224_47
    · exact alpha_part_224_48
    · exact alpha_part_224_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
