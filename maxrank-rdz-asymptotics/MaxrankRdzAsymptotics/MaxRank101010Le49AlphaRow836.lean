module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized836 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177874474120363085740048882 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_836 (col : Nat) : specialized836 col = jrNat 836 col := by
  rfl

def alphaSpecial836 (b : Nat) : Nat :=
  sumNat (fun j => (specialized836 (20*b+j) - if 836 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_836 (b : Nat) : alphaPart 836 b = alphaSpecial836 b := by
  unfold alphaPart alphaSpecial836
  simp only [specialized_correct_836]

theorem alpha_part_836_0 : alphaPart 836 0 = 6172526477418509435002127 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_1 : alphaPart 836 1 = 7537025701431548869220540 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_2 : alphaPart 836 2 = 3812221091031825008549248 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_3 : alphaPart 836 3 = 6521801688282332379586597 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_4 : alphaPart 836 4 = 4957338731203811810089769 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_5 : alphaPart 836 5 = 5499523411005409362995903 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_6 : alphaPart 836 6 = 4638581133299659770104232 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_7 : alphaPart 836 7 = 6309056271245539904435223 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_8 : alphaPart 836 8 = 6886134585165763756657147 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_9 : alphaPart 836 9 = 4223052071190453255303190 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_10 : alphaPart 836 10 = 4606323056914778725900437 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_11 : alphaPart 836 11 = 5870675597395924459777059 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_12 : alphaPart 836 12 = 5958091484977384481374993 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_13 : alphaPart 836 13 = 6977396331139904797561666 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_14 : alphaPart 836 14 = 4642744300440544490468900 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_15 : alphaPart 836 15 = 6425208065774618561693721 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_16 : alphaPart 836 16 = 5752602177927032095753717 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_17 : alphaPart 836 17 = 5897537732171447326185171 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_18 : alphaPart 836 18 = 6069940022267140294566114 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_19 : alphaPart 836 19 = 5471995099100685099238420 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_20 : alphaPart 836 20 = 5340168953751135895381853 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_21 : alphaPart 836 21 = 4951792131293596993993461 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_22 : alphaPart 836 22 = 6952278237604430471250989 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_23 : alphaPart 836 23 = 5288097504974319992918166 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_24 : alphaPart 836 24 = 7010625939144015058431885 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_25 : alphaPart 836 25 = 5364059240941881798705428 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_26 : alphaPart 836 26 = 4425967051011146567711274 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_27 : alphaPart 836 27 = 6603549262974435451382140 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_28 : alphaPart 836 28 = 7145479336864015509963266 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_29 : alphaPart 836 29 = 6509791493663236937334695 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_30 : alphaPart 836 30 = 5809550999560933964074257 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_31 : alphaPart 836 31 = 4670690300611469677375051 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_32 : alphaPart 836 32 = 7702829610240348083737697 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_33 : alphaPart 836 33 = 6159930142318612985640580 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_34 : alphaPart 836 34 = 5741148409756209604567018 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_35 : alphaPart 836 35 = 5668148383209512642321384 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_36 : alphaPart 836 36 = 4477973127430701652212503 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_37 : alphaPart 836 37 = 5187447525290237794277952 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_38 : alphaPart 836 38 = 5692235706864209490531841 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_39 : alphaPart 836 39 = 5629364708841983871692017 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_40 : alphaPart 836 40 = 3984052462513842205345106 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_41 : alphaPart 836 41 = 5133332806622266142341305 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_42 : alphaPart 836 42 = 5118034333399092592215972 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_43 : alphaPart 836 43 = 4607112782843221683479555 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_44 : alphaPart 836 44 = 5300811173742410599516799 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_45 : alphaPart 836 45 = 4834600979113382776347791 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_46 : alphaPart 836 46 = 7051990807254812136491984 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_47 : alphaPart 836 47 = 3927232615145776236894494 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_48 : alphaPart 836 48 = 3470105140568153986396052 := by
  rw [alpha_special_eq_836]
  decide +kernel
theorem alpha_part_836_49 : alphaPart 836 49 = 5792047355129738617972020 := by
  rw [alpha_special_eq_836]
  decide +kernel

def alphaValues836 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6172526477418509435002127 else (if b < 2 then 7537025701431548869220540 else 3812221091031825008549248)) else (if b < 4 then 6521801688282332379586597 else (if b < 5 then 4957338731203811810089769 else 5499523411005409362995903))) else (if b < 9 then (if b < 7 then 4638581133299659770104232 else (if b < 8 then 6309056271245539904435223 else 6886134585165763756657147)) else (if b < 10 then 4223052071190453255303190 else (if b < 11 then 4606323056914778725900437 else 5870675597395924459777059)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5958091484977384481374993 else (if b < 14 then 6977396331139904797561666 else 4642744300440544490468900)) else (if b < 16 then 6425208065774618561693721 else (if b < 17 then 5752602177927032095753717 else 5897537732171447326185171))) else (if b < 21 then (if b < 19 then 6069940022267140294566114 else (if b < 20 then 5471995099100685099238420 else 5340168953751135895381853)) else (if b < 23 then (if b < 22 then 4951792131293596993993461 else 6952278237604430471250989) else (if b < 24 then 5288097504974319992918166 else 7010625939144015058431885))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5364059240941881798705428 else (if b < 27 then 4425967051011146567711274 else 6603549262974435451382140)) else (if b < 29 then 7145479336864015509963266 else (if b < 30 then 6509791493663236937334695 else 5809550999560933964074257))) else (if b < 34 then (if b < 32 then 4670690300611469677375051 else (if b < 33 then 7702829610240348083737697 else 6159930142318612985640580)) else (if b < 35 then 5741148409756209604567018 else (if b < 36 then 5668148383209512642321384 else 4477973127430701652212503)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5187447525290237794277952 else (if b < 39 then 5692235706864209490531841 else 5629364708841983871692017)) else (if b < 41 then 3984052462513842205345106 else (if b < 42 then 5133332806622266142341305 else 5118034333399092592215972))) else (if b < 46 then (if b < 44 then 4607112782843221683479555 else (if b < 45 then 5300811173742410599516799 else 4834600979113382776347791)) else (if b < 48 then (if b < 47 then 7051990807254812136491984 else 3927232615145776236894494) else (if b < 49 then 3470105140568153986396052 else 5792047355129738617972020))))))

theorem alpha_row_836 : alphaRow 836 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 836 380000000000000000000000000 alphaValues836
  · intro b
    fin_cases b
    · exact alpha_part_836_0
    · exact alpha_part_836_1
    · exact alpha_part_836_2
    · exact alpha_part_836_3
    · exact alpha_part_836_4
    · exact alpha_part_836_5
    · exact alpha_part_836_6
    · exact alpha_part_836_7
    · exact alpha_part_836_8
    · exact alpha_part_836_9
    · exact alpha_part_836_10
    · exact alpha_part_836_11
    · exact alpha_part_836_12
    · exact alpha_part_836_13
    · exact alpha_part_836_14
    · exact alpha_part_836_15
    · exact alpha_part_836_16
    · exact alpha_part_836_17
    · exact alpha_part_836_18
    · exact alpha_part_836_19
    · exact alpha_part_836_20
    · exact alpha_part_836_21
    · exact alpha_part_836_22
    · exact alpha_part_836_23
    · exact alpha_part_836_24
    · exact alpha_part_836_25
    · exact alpha_part_836_26
    · exact alpha_part_836_27
    · exact alpha_part_836_28
    · exact alpha_part_836_29
    · exact alpha_part_836_30
    · exact alpha_part_836_31
    · exact alpha_part_836_32
    · exact alpha_part_836_33
    · exact alpha_part_836_34
    · exact alpha_part_836_35
    · exact alpha_part_836_36
    · exact alpha_part_836_37
    · exact alpha_part_836_38
    · exact alpha_part_836_39
    · exact alpha_part_836_40
    · exact alpha_part_836_41
    · exact alpha_part_836_42
    · exact alpha_part_836_43
    · exact alpha_part_836_44
    · exact alpha_part_836_45
    · exact alpha_part_836_46
    · exact alpha_part_836_47
    · exact alpha_part_836_48
    · exact alpha_part_836_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
