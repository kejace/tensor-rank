module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized221 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178540763875861391782678630 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_221 (col : Nat) : specialized221 col = jrNat 221 col := by
  rfl

def alphaSpecial221 (b : Nat) : Nat :=
  sumNat (fun j => (specialized221 (20*b+j) - if 221 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_221 (b : Nat) : alphaPart 221 b = alphaSpecial221 b := by
  unfold alphaPart alphaSpecial221
  simp only [specialized_correct_221]

theorem alpha_part_221_0 : alphaPart 221 0 = 5351390769768456338518527 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_1 : alphaPart 221 1 = 4196545267988915107314121 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_2 : alphaPart 221 2 = 5138412680806009048040250 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_3 : alphaPart 221 3 = 4116662842294856463732104 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_4 : alphaPart 221 4 = 3688294757309492575064133 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_5 : alphaPart 221 5 = 4380318953509898983515409 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_6 : alphaPart 221 6 = 5413698479156904849471091 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_7 : alphaPart 221 7 = 4506467603273327328373323 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_8 : alphaPart 221 8 = 3455984034204170894724071 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_9 : alphaPart 221 9 = 5269715135096605810214752 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_10 : alphaPart 221 10 = 6193124881832708668241341 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_11 : alphaPart 221 11 = 6858635049453148878904581 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_12 : alphaPart 221 12 = 4326735580953209581923482 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_13 : alphaPart 221 13 = 3624402925092063050256685 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_14 : alphaPart 221 14 = 3740603928953832209034137 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_15 : alphaPart 221 15 = 5121841758621011563577033 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_16 : alphaPart 221 16 = 4808194822766603521608907 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_17 : alphaPart 221 17 = 3602720784642112936257828 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_18 : alphaPart 221 18 = 5183173619391674086790954 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_19 : alphaPart 221 19 = 5303755528958681922583451 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_20 : alphaPart 221 20 = 4438040600174706400406613 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_21 : alphaPart 221 21 = 5318497548950385608490061 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_22 : alphaPart 221 22 = 5424667238405766591503818 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_23 : alphaPart 221 23 = 5120583116913496833580321 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_24 : alphaPart 221 24 = 3962053854739876020988557 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_25 : alphaPart 221 25 = 4372683822797198757713719 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_26 : alphaPart 221 26 = 4226562556046896793194162 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_27 : alphaPart 221 27 = 5491703266869359680676416 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_28 : alphaPart 221 28 = 4755355696371497754630119 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_29 : alphaPart 221 29 = 5083789541805689344450983 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_30 : alphaPart 221 30 = 3418221422980611539137471 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_31 : alphaPart 221 31 = 6498036150185469567530478 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_32 : alphaPart 221 32 = 6559392355751279755485252 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_33 : alphaPart 221 33 = 5196312497599307085399561 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_34 : alphaPart 221 34 = 6012202740263391422600051 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_35 : alphaPart 221 35 = 5046375250104550121651414 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_36 : alphaPart 221 36 = 4039205152352716483645038 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_37 : alphaPart 221 37 = 4463212343820080800822956 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_38 : alphaPart 221 38 = 3913215376227667663007918 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_39 : alphaPart 221 39 = 6029628751463919818456032 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_40 : alphaPart 221 40 = 5167753766725750317267537 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_41 : alphaPart 221 41 = 3593687970888140639304104 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_42 : alphaPart 221 42 = 5430583075079392244281901 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_43 : alphaPart 221 43 = 4493362029348753354535667 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_44 : alphaPart 221 44 = 4841277968756576973863365 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_45 : alphaPart 221 45 = 4708474852125047918073727 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_46 : alphaPart 221 46 = 7610796581038538819615691 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_47 : alphaPart 221 47 = 5504366356440504224677072 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_48 : alphaPart 221 48 = 5206514188909911055343391 := by
  rw [alpha_special_eq_221]
  decide +kernel
theorem alpha_part_221_49 : alphaPart 221 49 = 4871621166636145334527703 := by
  rw [alpha_special_eq_221]
  decide +kernel

def alphaValues221 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5351390769768456338518527 else (if b < 2 then 4196545267988915107314121 else 5138412680806009048040250)) else (if b < 4 then 4116662842294856463732104 else (if b < 5 then 3688294757309492575064133 else 4380318953509898983515409))) else (if b < 9 then (if b < 7 then 5413698479156904849471091 else (if b < 8 then 4506467603273327328373323 else 3455984034204170894724071)) else (if b < 10 then 5269715135096605810214752 else (if b < 11 then 6193124881832708668241341 else 6858635049453148878904581)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4326735580953209581923482 else (if b < 14 then 3624402925092063050256685 else 3740603928953832209034137)) else (if b < 16 then 5121841758621011563577033 else (if b < 17 then 4808194822766603521608907 else 3602720784642112936257828))) else (if b < 21 then (if b < 19 then 5183173619391674086790954 else (if b < 20 then 5303755528958681922583451 else 4438040600174706400406613)) else (if b < 23 then (if b < 22 then 5318497548950385608490061 else 5424667238405766591503818) else (if b < 24 then 5120583116913496833580321 else 3962053854739876020988557))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4372683822797198757713719 else (if b < 27 then 4226562556046896793194162 else 5491703266869359680676416)) else (if b < 29 then 4755355696371497754630119 else (if b < 30 then 5083789541805689344450983 else 3418221422980611539137471))) else (if b < 34 then (if b < 32 then 6498036150185469567530478 else (if b < 33 then 6559392355751279755485252 else 5196312497599307085399561)) else (if b < 35 then 6012202740263391422600051 else (if b < 36 then 5046375250104550121651414 else 4039205152352716483645038)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4463212343820080800822956 else (if b < 39 then 3913215376227667663007918 else 6029628751463919818456032)) else (if b < 41 then 5167753766725750317267537 else (if b < 42 then 3593687970888140639304104 else 5430583075079392244281901))) else (if b < 46 then (if b < 44 then 4493362029348753354535667 else (if b < 45 then 4841277968756576973863365 else 4708474852125047918073727)) else (if b < 48 then (if b < 47 then 7610796581038538819615691 else 5504366356440504224677072) else (if b < 49 then 5206514188909911055343391 else 4871621166636145334527703))))))

theorem alpha_row_221 : alphaRow 221 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 221 380000000000000000000000000 alphaValues221
  · intro b
    fin_cases b
    · exact alpha_part_221_0
    · exact alpha_part_221_1
    · exact alpha_part_221_2
    · exact alpha_part_221_3
    · exact alpha_part_221_4
    · exact alpha_part_221_5
    · exact alpha_part_221_6
    · exact alpha_part_221_7
    · exact alpha_part_221_8
    · exact alpha_part_221_9
    · exact alpha_part_221_10
    · exact alpha_part_221_11
    · exact alpha_part_221_12
    · exact alpha_part_221_13
    · exact alpha_part_221_14
    · exact alpha_part_221_15
    · exact alpha_part_221_16
    · exact alpha_part_221_17
    · exact alpha_part_221_18
    · exact alpha_part_221_19
    · exact alpha_part_221_20
    · exact alpha_part_221_21
    · exact alpha_part_221_22
    · exact alpha_part_221_23
    · exact alpha_part_221_24
    · exact alpha_part_221_25
    · exact alpha_part_221_26
    · exact alpha_part_221_27
    · exact alpha_part_221_28
    · exact alpha_part_221_29
    · exact alpha_part_221_30
    · exact alpha_part_221_31
    · exact alpha_part_221_32
    · exact alpha_part_221_33
    · exact alpha_part_221_34
    · exact alpha_part_221_35
    · exact alpha_part_221_36
    · exact alpha_part_221_37
    · exact alpha_part_221_38
    · exact alpha_part_221_39
    · exact alpha_part_221_40
    · exact alpha_part_221_41
    · exact alpha_part_221_42
    · exact alpha_part_221_43
    · exact alpha_part_221_44
    · exact alpha_part_221_45
    · exact alpha_part_221_46
    · exact alpha_part_221_47
    · exact alpha_part_221_48
    · exact alpha_part_221_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
