module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized842 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r494 col / rDen col % 65536) + 1223484640641800424252262 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r504 col / rDen col % 65536) + 1131189222511082008351801 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r514 col / rDen col % 65536) + 1533194252787988094630184 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r524 col / rDen col % 65536) + 1142665086430127221778492 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r534 col / rDen col % 65536) + 1135826369625049341124675 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r544 col / rDen col % 65536) + 1440977796410647348552494 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r554 col / rDen col % 65536) + 1106162058526566024201726 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r564 col / rDen col % 65536) + 1110165873275532212787064 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r574 col / rDen col % 65536) + 1172582650615679710212376 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r584 col / rDen col % 65536) + 1230229126776700376108152 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r594 col / rDen col % 65536) + 1204361277048584287933852 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r604 col / rDen col % 65536) + 1151439628070168325187228 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r614 col / rDen col % 65536) + 1273171941847363770413966 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r624 col / rDen col % 65536) + 1243679206718262902569888 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r634 col / rDen col % 65536) + 1184341979217880997581351 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r644 col / rDen col % 65536) + 1197711691110556319108626 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r654 col / rDen col % 65536) + 1170079778261048579687060 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r664 col / rDen col % 65536) + 1122470238019591594917565 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r674 col / rDen col % 65536) + 1138865611745062685585188 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r684 col / rDen col % 65536) + 1164133033006390729292176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r694 col / rDen col % 65536) + 1145575262982471765827866 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r704 col / rDen col % 65536) + 1190071368487700386450711 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r714 col / rDen col % 65536) + 1188970572196536185343334 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r724 col / rDen col % 65536) + 1214107189147920528640174 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r734 col / rDen col % 65536) + 1237763083756998561353440 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r744 col / rDen col % 65536) + 1244288273687706469053146 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r754 col / rDen col % 65536) + 1209853405871690157166516 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r764 col / rDen col % 65536) + 1068626230121404890442508 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r774 col / rDen col % 65536) + 1183660266714064848649937 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r784 col / rDen col % 65536) + 1139228506118221712827148 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r794 col / rDen col % 65536) + 1227833441110280849630228 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r804 col / rDen col % 65536) + 1382821974293656213812790 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r814 col / rDen col % 65536) + 1152187244850320288617536 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r824 col / rDen col % 65536) + 1173453371930637324027238 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r834 col / rDen col % 65536) + 1229687274246942660645439 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r844 col / rDen col % 65536) + 1309283762079147272165330 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r854 col / rDen col % 65536) + 1235443077558874940818890 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r864 col / rDen col % 65536) + 1284370873110989268134212 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r874 col / rDen col % 65536) + 1180845934574318194479592 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r884 col / rDen col % 65536) + 1203111946218285213310539 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r894 col / rDen col % 65536) + 1254330707022690302948476 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r904 col / rDen col % 65536) + 1164698139629764950227819 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r914 col / rDen col % 65536) + 1162524643035732570070546 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r924 col / rDen col % 65536) + 1398628137674461249509976 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r934 col / rDen col % 65536) + 1106665116378416772176164 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r944 col / rDen col % 65536) + 1209826655734152024411680 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r954 col / rDen col % 65536) + 1161602153189150636710032 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r964 col / rDen col % 65536) + 1151672130896625671613589 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r974 col / rDen col % 65536) + 1207690939796706295913322 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176683225832066809950674268 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_842 (col : Nat) : specialized842 col = jrNat 842 col := by
  rfl

def alphaSpecial842 (b : Nat) : Nat :=
  sumNat (fun j => (specialized842 (20*b+j) - if 842 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_842 (b : Nat) : alphaPart 842 b = alphaSpecial842 b := by
  unfold alphaPart alphaSpecial842
  simp only [specialized_correct_842]

theorem alpha_part_842_0 : alphaPart 842 0 = 4671266369337085555700391 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_1 : alphaPart 842 1 = 5347383509253024484369952 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_2 : alphaPart 842 2 = 5008369150466941146863048 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_3 : alphaPart 842 3 = 6017042617711804366816683 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_4 : alphaPart 842 4 = 5123730647396226758491439 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_5 : alphaPart 842 5 = 5955751072434309512902506 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_6 : alphaPart 842 6 = 4860229526736102375012281 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_7 : alphaPart 842 7 = 6183261606713553692611483 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_8 : alphaPart 842 8 = 3792358468494354668834519 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_9 : alphaPart 842 9 = 6169116412061766865642266 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_10 : alphaPart 842 10 = 4289939209081456329062491 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_11 : alphaPart 842 11 = 6482967047103476230411140 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_12 : alphaPart 842 12 = 7332033222447324380678528 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_13 : alphaPart 842 13 = 4694837739953461308375137 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_14 : alphaPart 842 14 = 6846938845024410628337758 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_15 : alphaPart 842 15 = 4479486608519652007407182 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_16 : alphaPart 842 16 = 4907473313664361179448486 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_17 : alphaPart 842 17 = 5670142026161831502802178 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_18 : alphaPart 842 18 = 4018741698444848266729126 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_19 : alphaPart 842 19 = 7153881318015722968058511 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_20 : alphaPart 842 20 = 4857388972373251685787320 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_21 : alphaPart 842 21 = 5298759564698614637842187 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_22 : alphaPart 842 22 = 6067651194668688505683320 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_23 : alphaPart 842 23 = 6118254649320697767395037 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_24 : alphaPart 842 24 = 4449756861965790896415570 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_25 : alphaPart 842 25 = 7301522338504190027681441 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_26 : alphaPart 842 26 = 7275032552865278179648968 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_27 : alphaPart 842 27 = 5974739566125227005330545 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_28 : alphaPart 842 28 = 4971272383981050319047160 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_29 : alphaPart 842 29 = 5737214219854677316754892 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_30 : alphaPart 842 30 = 6905716260710465545170724 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_31 : alphaPart 842 31 = 5505913463144318976198933 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_32 : alphaPart 842 32 = 6323398674970530193372515 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_33 : alphaPart 842 33 = 4929252094793594284210842 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_34 : alphaPart 842 34 = 3599781415175909873247611 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_35 : alphaPart 842 35 = 6704343064267889609931234 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_36 : alphaPart 842 36 = 5244463908863677747576942 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_37 : alphaPart 842 37 = 7221713837485380351064770 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_38 : alphaPart 842 38 = 5462943956163663507543119 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_39 : alphaPart 842 39 = 4559762167874832613447661 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_40 : alphaPart 842 40 = 5653732735907781461500173 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_41 : alphaPart 842 41 = 5029646835489276965384312 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_42 : alphaPart 842 42 = 5757773509121312211829378 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_43 : alphaPart 842 43 = 6150484749096253207319427 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_44 : alphaPart 842 44 = 5828385574588264478587485 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_45 : alphaPart 842 45 = 7097837605108927983084858 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_46 : alphaPart 842 46 = 5577965277434592590583015 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_47 : alphaPart 842 47 = 5928170079570188612958202 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_48 : alphaPart 842 48 = 6326741779855396026969199 := by
  rw [alpha_special_eq_842]
  decide +kernel
theorem alpha_part_842_49 : alphaPart 842 49 = 5089684504583834215702735 := by
  rw [alpha_special_eq_842]
  decide +kernel

def alphaValues842 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4671266369337085555700391 else (if b < 2 then 5347383509253024484369952 else 5008369150466941146863048)) else (if b < 4 then 6017042617711804366816683 else (if b < 5 then 5123730647396226758491439 else 5955751072434309512902506))) else (if b < 9 then (if b < 7 then 4860229526736102375012281 else (if b < 8 then 6183261606713553692611483 else 3792358468494354668834519)) else (if b < 10 then 6169116412061766865642266 else (if b < 11 then 4289939209081456329062491 else 6482967047103476230411140)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7332033222447324380678528 else (if b < 14 then 4694837739953461308375137 else 6846938845024410628337758)) else (if b < 16 then 4479486608519652007407182 else (if b < 17 then 4907473313664361179448486 else 5670142026161831502802178))) else (if b < 21 then (if b < 19 then 4018741698444848266729126 else (if b < 20 then 7153881318015722968058511 else 4857388972373251685787320)) else (if b < 23 then (if b < 22 then 5298759564698614637842187 else 6067651194668688505683320) else (if b < 24 then 6118254649320697767395037 else 4449756861965790896415570))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7301522338504190027681441 else (if b < 27 then 7275032552865278179648968 else 5974739566125227005330545)) else (if b < 29 then 4971272383981050319047160 else (if b < 30 then 5737214219854677316754892 else 6905716260710465545170724))) else (if b < 34 then (if b < 32 then 5505913463144318976198933 else (if b < 33 then 6323398674970530193372515 else 4929252094793594284210842)) else (if b < 35 then 3599781415175909873247611 else (if b < 36 then 6704343064267889609931234 else 5244463908863677747576942)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7221713837485380351064770 else (if b < 39 then 5462943956163663507543119 else 4559762167874832613447661)) else (if b < 41 then 5653732735907781461500173 else (if b < 42 then 5029646835489276965384312 else 5757773509121312211829378))) else (if b < 46 then (if b < 44 then 6150484749096253207319427 else (if b < 45 then 5828385574588264478587485 else 7097837605108927983084858)) else (if b < 48 then (if b < 47 then 5577965277434592590583015 else 5928170079570188612958202) else (if b < 49 then 6326741779855396026969199 else 5089684504583834215702735))))))

theorem alpha_row_842 : alphaRow 842 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 842 380000000000000000000000000 alphaValues842
  · intro b
    fin_cases b
    · exact alpha_part_842_0
    · exact alpha_part_842_1
    · exact alpha_part_842_2
    · exact alpha_part_842_3
    · exact alpha_part_842_4
    · exact alpha_part_842_5
    · exact alpha_part_842_6
    · exact alpha_part_842_7
    · exact alpha_part_842_8
    · exact alpha_part_842_9
    · exact alpha_part_842_10
    · exact alpha_part_842_11
    · exact alpha_part_842_12
    · exact alpha_part_842_13
    · exact alpha_part_842_14
    · exact alpha_part_842_15
    · exact alpha_part_842_16
    · exact alpha_part_842_17
    · exact alpha_part_842_18
    · exact alpha_part_842_19
    · exact alpha_part_842_20
    · exact alpha_part_842_21
    · exact alpha_part_842_22
    · exact alpha_part_842_23
    · exact alpha_part_842_24
    · exact alpha_part_842_25
    · exact alpha_part_842_26
    · exact alpha_part_842_27
    · exact alpha_part_842_28
    · exact alpha_part_842_29
    · exact alpha_part_842_30
    · exact alpha_part_842_31
    · exact alpha_part_842_32
    · exact alpha_part_842_33
    · exact alpha_part_842_34
    · exact alpha_part_842_35
    · exact alpha_part_842_36
    · exact alpha_part_842_37
    · exact alpha_part_842_38
    · exact alpha_part_842_39
    · exact alpha_part_842_40
    · exact alpha_part_842_41
    · exact alpha_part_842_42
    · exact alpha_part_842_43
    · exact alpha_part_842_44
    · exact alpha_part_842_45
    · exact alpha_part_842_46
    · exact alpha_part_842_47
    · exact alpha_part_842_48
    · exact alpha_part_842_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
