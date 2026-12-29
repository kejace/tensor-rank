module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized241 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352945948816748262392284 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r981 col / rDen col % 65536))) + (1241667899012047345978876 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r991 col / rDen col % 65536))) + (1044505112841003046978445 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1001 col / rDen col % 65536))) + (1360438888275514333445562 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1011 col / rDen col % 65536))) + (1038619295685474429538165 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1021 col / rDen col % 65536))) + (1159575901307472533199250 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1031 col / rDen col % 65536))) + (1072714903314046359428006 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1041 col / rDen col % 65536))) + (1269067285712460555447732 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1051 col / rDen col % 65536))) + (1034305079035085225296696 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1061 col / rDen col % 65536))) + (1205074023982839425907352 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1071 col / rDen col % 65536))) + (1170288735517490422136149 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1081 col / rDen col % 65536))) + (1139846946274921893810010 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1091 col / rDen col % 65536))) + (1343158894954137286780871 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1101 col / rDen col % 65536))) + (1220693452618269106566562 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1111 col / rDen col % 65536))) + (1211100065885397686671876 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1121 col / rDen col % 65536))) + (1211441478284997140948971 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1131 col / rDen col % 65536))) + (1262704324117723888837976 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1141 col / rDen col % 65536))) + (1403884244588410864688085 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1151 col / rDen col % 65536))) + (1263334249932768480651480 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1161 col / rDen col % 65536))) + (1359029250547733014106176 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1171 col / rDen col % 65536))) + (1300852491422291431817236 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1181 col / rDen col % 65536))) + (1156056086559004483185568 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1191 col / rDen col % 65536))) + (1150724711769490970514962 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1201 col / rDen col % 65536))) + (1211917172449615890747028 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1211 col / rDen col % 65536))) + (1260558359240276578656496 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1221 col / rDen col % 65536))) + (1146353792416693563640946 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1231 col / rDen col % 65536))) + (1207583552623098062431072 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1241 col / rDen col % 65536))) + (1204850446722666612903255 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1251 col / rDen col % 65536))) + (1209802619061918792071145 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1261 col / rDen col % 65536))) + (1143708175168717439032616 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1271 col / rDen col % 65536))) + (1278130489981734888020952 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1281 col / rDen col % 65536))) + (1242636255416679997611422 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1291 col / rDen col % 65536))) + (1344609266014568590007500 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1301 col / rDen col % 65536))) + (1281848139089561880005250 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1311 col / rDen col % 65536))) + (1185307085165502007046410 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1321 col / rDen col % 65536))) + (1211170749782742387397330 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1331 col / rDen col % 65536))) + (1288790776460570343647612 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1341 col / rDen col % 65536))) + (1176101241042727386294700 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1351 col / rDen col % 65536))) + (1209914813616672244222696 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1361 col / rDen col % 65536))) + (1207977166484101543732324 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1371 col / rDen col % 65536))) + (1165319203389133229291191 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1381 col / rDen col % 65536))) + (1166115689997362622053909 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1391 col / rDen col % 65536))) + (1153591458199161773597850 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1401 col / rDen col % 65536))) + (1286186888082279059018638 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1411 col / rDen col % 65536))) + (1068620978521260409180100 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1421 col / rDen col % 65536))) + (1208480855481449329080544 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1431 col / rDen col % 65536))) + (1207865785886840485016058 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1441 col / rDen col % 65536))) + (1222801088582583498731524 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1451 col / rDen col % 65536))) + (1207445122198986715585692 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178696607041203048305062863 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_241 (col : Nat) : specialized241 col = jrNat 241 col := by
  rfl

def alphaSpecial241 (b : Nat) : Nat :=
  sumNat (fun j => (specialized241 (20*b+j) - if 241 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_241 (b : Nat) : alphaPart 241 b = alphaSpecial241 b := by
  unfold alphaPart alphaSpecial241
  simp only [specialized_correct_241]

theorem alpha_part_241_0 : alphaPart 241 0 = 6346722063242220811213371 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_1 : alphaPart 241 1 = 5226901423051322503178098 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_2 : alphaPart 241 2 = 5719074296542549805283923 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_3 : alphaPart 241 3 = 4817031660088822728158294 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_4 : alphaPart 241 4 = 7885677331605167419869012 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_5 : alphaPart 241 5 = 6163822664039353130822968 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_6 : alphaPart 241 6 = 4956666036221482339610250 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_7 : alphaPart 241 7 = 4626357756560416619030242 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_8 : alphaPart 241 8 = 4395255399879205305144545 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_9 : alphaPart 241 9 = 4721846956003784826334002 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_10 : alphaPart 241 10 = 5632428145022496655659224 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_11 : alphaPart 241 11 = 4260139674029880318401498 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_12 : alphaPart 241 12 = 6049352654776260972804488 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_13 : alphaPart 241 13 = 5163809767414081014791237 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_14 : alphaPart 241 14 = 3891151032796871508987369 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_15 : alphaPart 241 15 = 4622750648653344143141304 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_16 : alphaPart 241 16 = 3766286838160230732840855 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_17 : alphaPart 241 17 = 5610319281250297533463254 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_18 : alphaPart 241 18 = 3707482218394596284795830 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_19 : alphaPart 241 19 = 4646763855358082616544340 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_20 : alphaPart 241 20 = 5195064701557519453866226 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_21 : alphaPart 241 21 = 4169269294059781261107078 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_22 : alphaPart 241 22 = 4936166768118779547379399 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_23 : alphaPart 241 23 = 4231791628055852810457889 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_24 : alphaPart 241 24 = 5472043985005644512011195 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_25 : alphaPart 241 25 = 5996452127343155935514070 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_26 : alphaPart 241 26 = 4755775213029008566056222 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_27 : alphaPart 241 27 = 4473036521912173864087146 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_28 : alphaPart 241 28 = 4864436619790449704780700 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_29 : alphaPart 241 29 = 5611861646430856076034533 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_30 : alphaPart 241 30 = 4075955859205170477427469 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_31 : alphaPart 241 31 = 4722890786848198374292408 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_32 : alphaPart 241 32 = 4256532387534422289197941 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_33 : alphaPart 241 33 = 5744644284099357088096914 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_34 : alphaPart 241 34 = 4354543365320831742085454 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_35 : alphaPart 241 35 = 3590633111100270174812304 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_36 : alphaPart 241 36 = 7124832375251978675102809 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_37 : alphaPart 241 37 = 3948937504410726781891947 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_38 : alphaPart 241 38 = 5883100698385734882564162 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_39 : alphaPart 241 39 = 6999953924236704820342391 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_40 : alphaPart 241 40 = 5927918957242991127524084 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_41 : alphaPart 241 41 = 4789548509551175293768640 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_42 : alphaPart 241 42 = 5446260104753695098161771 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_43 : alphaPart 241 43 = 5022210138150651509477425 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_44 : alphaPart 241 44 = 6032108645293352177869589 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_45 : alphaPart 241 45 = 4953150959174315026034414 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_46 : alphaPart 241 46 = 4795251957063396939140161 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_47 : alphaPart 241 47 = 4968677874642847848245479 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_48 : alphaPart 241 48 = 6241602527164288382649005 := by
  rw [alpha_special_eq_241]
  decide +kernel
theorem alpha_part_241_49 : alphaPart 241 49 = 4047035648265600922622987 := by
  rw [alpha_special_eq_241]
  decide +kernel

def alphaValues241 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6346722063242220811213371 else (if b < 2 then 5226901423051322503178098 else 5719074296542549805283923)) else (if b < 4 then 4817031660088822728158294 else (if b < 5 then 7885677331605167419869012 else 6163822664039353130822968))) else (if b < 9 then (if b < 7 then 4956666036221482339610250 else (if b < 8 then 4626357756560416619030242 else 4395255399879205305144545)) else (if b < 10 then 4721846956003784826334002 else (if b < 11 then 5632428145022496655659224 else 4260139674029880318401498)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6049352654776260972804488 else (if b < 14 then 5163809767414081014791237 else 3891151032796871508987369)) else (if b < 16 then 4622750648653344143141304 else (if b < 17 then 3766286838160230732840855 else 5610319281250297533463254))) else (if b < 21 then (if b < 19 then 3707482218394596284795830 else (if b < 20 then 4646763855358082616544340 else 5195064701557519453866226)) else (if b < 23 then (if b < 22 then 4169269294059781261107078 else 4936166768118779547379399) else (if b < 24 then 4231791628055852810457889 else 5472043985005644512011195))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5996452127343155935514070 else (if b < 27 then 4755775213029008566056222 else 4473036521912173864087146)) else (if b < 29 then 4864436619790449704780700 else (if b < 30 then 5611861646430856076034533 else 4075955859205170477427469))) else (if b < 34 then (if b < 32 then 4722890786848198374292408 else (if b < 33 then 4256532387534422289197941 else 5744644284099357088096914)) else (if b < 35 then 4354543365320831742085454 else (if b < 36 then 3590633111100270174812304 else 7124832375251978675102809)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3948937504410726781891947 else (if b < 39 then 5883100698385734882564162 else 6999953924236704820342391)) else (if b < 41 then 5927918957242991127524084 else (if b < 42 then 4789548509551175293768640 else 5446260104753695098161771))) else (if b < 46 then (if b < 44 then 5022210138150651509477425 else (if b < 45 then 6032108645293352177869589 else 4953150959174315026034414)) else (if b < 48 then (if b < 47 then 4795251957063396939140161 else 4968677874642847848245479) else (if b < 49 then 6241602527164288382649005 else 4047035648265600922622987))))))

theorem alpha_row_241 : alphaRow 241 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 241 380000000000000000000000000 alphaValues241
  · intro b
    fin_cases b
    · exact alpha_part_241_0
    · exact alpha_part_241_1
    · exact alpha_part_241_2
    · exact alpha_part_241_3
    · exact alpha_part_241_4
    · exact alpha_part_241_5
    · exact alpha_part_241_6
    · exact alpha_part_241_7
    · exact alpha_part_241_8
    · exact alpha_part_241_9
    · exact alpha_part_241_10
    · exact alpha_part_241_11
    · exact alpha_part_241_12
    · exact alpha_part_241_13
    · exact alpha_part_241_14
    · exact alpha_part_241_15
    · exact alpha_part_241_16
    · exact alpha_part_241_17
    · exact alpha_part_241_18
    · exact alpha_part_241_19
    · exact alpha_part_241_20
    · exact alpha_part_241_21
    · exact alpha_part_241_22
    · exact alpha_part_241_23
    · exact alpha_part_241_24
    · exact alpha_part_241_25
    · exact alpha_part_241_26
    · exact alpha_part_241_27
    · exact alpha_part_241_28
    · exact alpha_part_241_29
    · exact alpha_part_241_30
    · exact alpha_part_241_31
    · exact alpha_part_241_32
    · exact alpha_part_241_33
    · exact alpha_part_241_34
    · exact alpha_part_241_35
    · exact alpha_part_241_36
    · exact alpha_part_241_37
    · exact alpha_part_241_38
    · exact alpha_part_241_39
    · exact alpha_part_241_40
    · exact alpha_part_241_41
    · exact alpha_part_241_42
    · exact alpha_part_241_43
    · exact alpha_part_241_44
    · exact alpha_part_241_45
    · exact alpha_part_241_46
    · exact alpha_part_241_47
    · exact alpha_part_241_48
    · exact alpha_part_241_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
