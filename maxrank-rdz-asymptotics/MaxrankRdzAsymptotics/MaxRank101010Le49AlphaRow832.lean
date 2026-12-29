module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized832 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178583759744120678123178898 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_832 (col : Nat) : specialized832 col = jrNat 832 col := by
  rfl

def alphaSpecial832 (b : Nat) : Nat :=
  sumNat (fun j => (specialized832 (20*b+j) - if 832 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_832 (b : Nat) : alphaPart 832 b = alphaSpecial832 b := by
  unfold alphaPart alphaSpecial832
  simp only [specialized_correct_832]

theorem alpha_part_832_0 : alphaPart 832 0 = 5951716306102397554223127 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_1 : alphaPart 832 1 = 5616787664068067222176796 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_2 : alphaPart 832 2 = 5801220015794349070309583 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_3 : alphaPart 832 3 = 5648987815415776674867285 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_4 : alphaPart 832 4 = 5735763931990313987816088 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_5 : alphaPart 832 5 = 7458491816561952511205343 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_6 : alphaPart 832 6 = 5338701943564588354513607 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_7 : alphaPart 832 7 = 5573921395039345547622423 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_8 : alphaPart 832 8 = 5706728415006441757794594 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_9 : alphaPart 832 9 = 3840226976955209666224103 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_10 : alphaPart 832 10 = 6257664829104756531942299 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_11 : alphaPart 832 11 = 4991085638614688398917844 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_12 : alphaPart 832 12 = 7383884233285778371736481 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_13 : alphaPart 832 13 = 5590737054667349117954926 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_14 : alphaPart 832 14 = 6447336500429714149902363 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_15 : alphaPart 832 15 = 5997436436498718624728167 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_16 : alphaPart 832 16 = 5008415408285124971872304 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_17 : alphaPart 832 17 = 6925966382298028182131164 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_18 : alphaPart 832 18 = 5580903880430393811468456 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_19 : alphaPart 832 19 = 4240943806560480243447963 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_20 : alphaPart 832 20 = 6691765333198824223809586 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_21 : alphaPart 832 21 = 6088804200326328006397080 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_22 : alphaPart 832 22 = 6694585069481709627059663 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_23 : alphaPart 832 23 = 6093463713166428927818880 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_24 : alphaPart 832 24 = 6706162893293145567581640 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_25 : alphaPart 832 25 = 6688423861010679155026614 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_26 : alphaPart 832 26 = 4927048922655483955915858 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_27 : alphaPart 832 27 = 6253681519224044054150830 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_28 : alphaPart 832 28 = 5582457898252375774705746 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_29 : alphaPart 832 29 = 4913632196785090494405295 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_30 : alphaPart 832 30 = 6345560960155145245206669 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_31 : alphaPart 832 31 = 5295677155986816624533945 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_32 : alphaPart 832 32 = 6886815118636433457970921 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_33 : alphaPart 832 33 = 5362464156538486412331258 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_34 : alphaPart 832 34 = 6184954701732834474660750 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_35 : alphaPart 832 35 = 4831285046008777077465223 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_36 : alphaPart 832 36 = 6175419935425071788646374 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_37 : alphaPart 832 37 = 6669922196871004739458255 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_38 : alphaPart 832 38 = 5508275823787397249772910 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_39 : alphaPart 832 39 = 7712380149123275275573218 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_40 : alphaPart 832 40 = 6409644610241748366963813 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_41 : alphaPart 832 41 = 6387848311076365335198872 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_42 : alphaPart 832 42 = 9132085451680846742683361 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_43 : alphaPart 832 43 = 6047942406949741313089980 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_44 : alphaPart 832 44 = 4741610616116874383310347 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_45 : alphaPart 832 45 = 5403701057889060110476006 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_46 : alphaPart 832 46 = 5557517364576182202750367 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_47 : alphaPart 832 47 = 6088816616264545127409506 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_48 : alphaPart 832 48 = 5777594352274507964202518 := by
  rw [alpha_special_eq_832]
  decide +kernel
theorem alpha_part_832_49 : alphaPart 832 49 = 6244325476991788828835834 := by
  rw [alpha_special_eq_832]
  decide +kernel

def alphaValues832 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5951716306102397554223127 else (if b < 2 then 5616787664068067222176796 else 5801220015794349070309583)) else (if b < 4 then 5648987815415776674867285 else (if b < 5 then 5735763931990313987816088 else 7458491816561952511205343))) else (if b < 9 then (if b < 7 then 5338701943564588354513607 else (if b < 8 then 5573921395039345547622423 else 5706728415006441757794594)) else (if b < 10 then 3840226976955209666224103 else (if b < 11 then 6257664829104756531942299 else 4991085638614688398917844)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7383884233285778371736481 else (if b < 14 then 5590737054667349117954926 else 6447336500429714149902363)) else (if b < 16 then 5997436436498718624728167 else (if b < 17 then 5008415408285124971872304 else 6925966382298028182131164))) else (if b < 21 then (if b < 19 then 5580903880430393811468456 else (if b < 20 then 4240943806560480243447963 else 6691765333198824223809586)) else (if b < 23 then (if b < 22 then 6088804200326328006397080 else 6694585069481709627059663) else (if b < 24 then 6093463713166428927818880 else 6706162893293145567581640))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6688423861010679155026614 else (if b < 27 then 4927048922655483955915858 else 6253681519224044054150830)) else (if b < 29 then 5582457898252375774705746 else (if b < 30 then 4913632196785090494405295 else 6345560960155145245206669))) else (if b < 34 then (if b < 32 then 5295677155986816624533945 else (if b < 33 then 6886815118636433457970921 else 5362464156538486412331258)) else (if b < 35 then 6184954701732834474660750 else (if b < 36 then 4831285046008777077465223 else 6175419935425071788646374)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6669922196871004739458255 else (if b < 39 then 5508275823787397249772910 else 7712380149123275275573218)) else (if b < 41 then 6409644610241748366963813 else (if b < 42 then 6387848311076365335198872 else 9132085451680846742683361))) else (if b < 46 then (if b < 44 then 6047942406949741313089980 else (if b < 45 then 4741610616116874383310347 else 5403701057889060110476006)) else (if b < 48 then (if b < 47 then 5557517364576182202750367 else 6088816616264545127409506) else (if b < 49 then 5777594352274507964202518 else 6244325476991788828835834))))))

theorem alpha_row_832 : alphaRow 832 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 832 380000000000000000000000000 alphaValues832
  · intro b
    fin_cases b
    · exact alpha_part_832_0
    · exact alpha_part_832_1
    · exact alpha_part_832_2
    · exact alpha_part_832_3
    · exact alpha_part_832_4
    · exact alpha_part_832_5
    · exact alpha_part_832_6
    · exact alpha_part_832_7
    · exact alpha_part_832_8
    · exact alpha_part_832_9
    · exact alpha_part_832_10
    · exact alpha_part_832_11
    · exact alpha_part_832_12
    · exact alpha_part_832_13
    · exact alpha_part_832_14
    · exact alpha_part_832_15
    · exact alpha_part_832_16
    · exact alpha_part_832_17
    · exact alpha_part_832_18
    · exact alpha_part_832_19
    · exact alpha_part_832_20
    · exact alpha_part_832_21
    · exact alpha_part_832_22
    · exact alpha_part_832_23
    · exact alpha_part_832_24
    · exact alpha_part_832_25
    · exact alpha_part_832_26
    · exact alpha_part_832_27
    · exact alpha_part_832_28
    · exact alpha_part_832_29
    · exact alpha_part_832_30
    · exact alpha_part_832_31
    · exact alpha_part_832_32
    · exact alpha_part_832_33
    · exact alpha_part_832_34
    · exact alpha_part_832_35
    · exact alpha_part_832_36
    · exact alpha_part_832_37
    · exact alpha_part_832_38
    · exact alpha_part_832_39
    · exact alpha_part_832_40
    · exact alpha_part_832_41
    · exact alpha_part_832_42
    · exact alpha_part_832_43
    · exact alpha_part_832_44
    · exact alpha_part_832_45
    · exact alpha_part_832_46
    · exact alpha_part_832_47
    · exact alpha_part_832_48
    · exact alpha_part_832_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
