module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized442 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r494 col / rDen col % 65536) + 1170472080885899338664381 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r504 col / rDen col % 65536) + 1133839592424243580947271 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r514 col / rDen col % 65536) + 1311737331297143637498088 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r524 col / rDen col % 65536) + 1276677541735756290195426 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r534 col / rDen col % 65536) + 1238920809154753360196935 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r544 col / rDen col % 65536) + 1065356863436000242412479 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r554 col / rDen col % 65536) + 1156829462273032882990744 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r564 col / rDen col % 65536) + 1204825956776025691140604 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r574 col / rDen col % 65536) + 1241013499618856153030056 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r584 col / rDen col % 65536) + 1157862653819860085141008 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r594 col / rDen col % 65536) + 1143361760799265637824792 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r604 col / rDen col % 65536) + 1107017176432132114840072 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r614 col / rDen col % 65536) + 1119300845344635917319245 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r624 col / rDen col % 65536) + 1147659699129012357380950 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r634 col / rDen col % 65536) + 1261680306129916757924926 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r644 col / rDen col % 65536) + 1203325007684332646299246 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r654 col / rDen col % 65536) + 1217868615378381142738640 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r664 col / rDen col % 65536) + 1321382562620274054473686 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r674 col / rDen col % 65536) + 1228126077759589896571096 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r684 col / rDen col % 65536) + 992667444205709132156176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r694 col / rDen col % 65536) + 1257898574908262044834336 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r704 col / rDen col % 65536) + 1045517210490059549988274 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r714 col / rDen col % 65536) + 1198392019071094661896130 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r724 col / rDen col % 65536) + 1202226693772161459797867 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r734 col / rDen col % 65536) + 1189568614734955621297424 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r744 col / rDen col % 65536) + 1226618171535185477084278 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r754 col / rDen col % 65536) + 1214425312984609968866656 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r764 col / rDen col % 65536) + 1149096850357705346592083 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r774 col / rDen col % 65536) + 1161531721064965251708336 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r784 col / rDen col % 65536) + 1195658949452173949163620 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r794 col / rDen col % 65536) + 991567276853895239578200 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r804 col / rDen col % 65536) + 1021549544722825383330984 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r814 col / rDen col % 65536) + 1148646382721558126213336 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r824 col / rDen col % 65536) + 1256397793412309365647616 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r834 col / rDen col % 65536) + 1205949371883416431844704 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r844 col / rDen col % 65536) + 1236396892206346741190193 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r854 col / rDen col % 65536) + 1295567087074875839137010 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r864 col / rDen col % 65536) + 1171083729014474756411140 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r874 col / rDen col % 65536) + 1268059821897392869994788 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r884 col / rDen col % 65536) + 1225891195135375979701744 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r894 col / rDen col % 65536) + 1229079925250002118987806 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r904 col / rDen col % 65536) + 1244615779406784069861039 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r914 col / rDen col % 65536) + 1133478908933997810901844 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r924 col / rDen col % 65536) + 1262474715709201215450391 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r934 col / rDen col % 65536) + 1251798194774467950818100 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r944 col / rDen col % 65536) + 1205392278920793671807904 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r954 col / rDen col % 65536) + 1348897629140754887524580 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r964 col / rDen col % 65536) + 1252334097322935778298152 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r974 col / rDen col % 65536) + 1207298301907394256520720 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176817090294433845129195006 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_442 (col : Nat) : specialized442 col = jrNat 442 col := by
  rfl

def alphaSpecial442 (b : Nat) : Nat :=
  sumNat (fun j => (specialized442 (20*b+j) - if 442 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_442 (b : Nat) : alphaPart 442 b = alphaSpecial442 b := by
  unfold alphaPart alphaSpecial442
  simp only [specialized_correct_442]

theorem alpha_part_442_0 : alphaPart 442 0 = 4164376891182522782653450 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_1 : alphaPart 442 1 = 4016273887683405816275455 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_2 : alphaPart 442 2 = 4608658175096416033742256 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_3 : alphaPart 442 3 = 5237610225049418734138333 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_4 : alphaPart 442 4 = 6524386181782627340774656 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_5 : alphaPart 442 5 = 5806118139598844851634933 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_6 : alphaPart 442 6 = 5900874067884353060947529 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_7 : alphaPart 442 7 = 5294164189530364266189922 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_8 : alphaPart 442 8 = 4406477644679135666243048 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_9 : alphaPart 442 9 = 3757757099146477399402520 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_10 : alphaPart 442 10 = 5694274624712212857228991 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_11 : alphaPart 442 11 = 5275364910404967698208007 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_12 : alphaPart 442 12 = 7434920507244435750597603 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_13 : alphaPart 442 13 = 6453743206945727910356382 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_14 : alphaPart 442 14 = 4652782373829423942168091 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_15 : alphaPart 442 15 = 4817892393138704159696255 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_16 : alphaPart 442 16 = 5589654865668439879996658 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_17 : alphaPart 442 17 = 6170881137062875492506100 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_18 : alphaPart 442 18 = 5825365040688443527466053 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_19 : alphaPart 442 19 = 2892327393048605549322565 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_20 : alphaPart 442 20 = 7347519765697707520011876 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_21 : alphaPart 442 21 = 4725212716485402638933756 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_22 : alphaPart 442 22 = 4896857706934704632387264 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_23 : alphaPart 442 23 = 5922857182812687620378134 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_24 : alphaPart 442 24 = 5851504065508550454220770 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_25 : alphaPart 442 25 = 4638974510859595931609873 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_26 : alphaPart 442 26 = 6666205116384848641375417 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_27 : alphaPart 442 27 = 5053606730359323956256134 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_28 : alphaPart 442 28 = 4956877062332363046646856 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_29 : alphaPart 442 29 = 5204732776339295253619671 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_30 : alphaPart 442 30 = 4936463747469433094377933 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_31 : alphaPart 442 31 = 5552742458736024669053796 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_32 : alphaPart 442 32 = 5232636742392862506574413 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_33 : alphaPart 442 33 = 6442108823523071813602186 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_34 : alphaPart 442 34 = 5151183885027840877814567 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_35 : alphaPart 442 35 = 5375717258675021430177238 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_36 : alphaPart 442 36 = 4310976284014201521593545 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_37 : alphaPart 442 37 = 5248683569006570765655204 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_38 : alphaPart 442 38 = 5059346791985863489467176 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_39 : alphaPart 442 39 = 6108079763592916056961096 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_40 : alphaPart 442 40 = 5177103707852950497017358 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_41 : alphaPart 442 41 = 5254543396247993823768297 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_42 : alphaPart 442 42 = 4659793621523806369154155 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_43 : alphaPart 442 43 = 3525908952119816077049403 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_44 : alphaPart 442 44 = 5790486521005785035937708 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_45 : alphaPart 442 45 = 4934988505356665574581455 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_46 : alphaPart 442 46 = 6729687830397993894058369 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_47 : alphaPart 442 47 = 5953070532560853502746042 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_48 : alphaPart 442 48 = 5008291152851565451243509 := by
  rw [alpha_special_eq_442]
  decide +kernel
theorem alpha_part_442_49 : alphaPart 442 49 = 5398583505017210816363408 := by
  rw [alpha_special_eq_442]
  decide +kernel

def alphaValues442 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4164376891182522782653450 else (if b < 2 then 4016273887683405816275455 else 4608658175096416033742256)) else (if b < 4 then 5237610225049418734138333 else (if b < 5 then 6524386181782627340774656 else 5806118139598844851634933))) else (if b < 9 then (if b < 7 then 5900874067884353060947529 else (if b < 8 then 5294164189530364266189922 else 4406477644679135666243048)) else (if b < 10 then 3757757099146477399402520 else (if b < 11 then 5694274624712212857228991 else 5275364910404967698208007)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7434920507244435750597603 else (if b < 14 then 6453743206945727910356382 else 4652782373829423942168091)) else (if b < 16 then 4817892393138704159696255 else (if b < 17 then 5589654865668439879996658 else 6170881137062875492506100))) else (if b < 21 then (if b < 19 then 5825365040688443527466053 else (if b < 20 then 2892327393048605549322565 else 7347519765697707520011876)) else (if b < 23 then (if b < 22 then 4725212716485402638933756 else 4896857706934704632387264) else (if b < 24 then 5922857182812687620378134 else 5851504065508550454220770))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4638974510859595931609873 else (if b < 27 then 6666205116384848641375417 else 5053606730359323956256134)) else (if b < 29 then 4956877062332363046646856 else (if b < 30 then 5204732776339295253619671 else 4936463747469433094377933))) else (if b < 34 then (if b < 32 then 5552742458736024669053796 else (if b < 33 then 5232636742392862506574413 else 6442108823523071813602186)) else (if b < 35 then 5151183885027840877814567 else (if b < 36 then 5375717258675021430177238 else 4310976284014201521593545)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5248683569006570765655204 else (if b < 39 then 5059346791985863489467176 else 6108079763592916056961096)) else (if b < 41 then 5177103707852950497017358 else (if b < 42 then 5254543396247993823768297 else 4659793621523806369154155))) else (if b < 46 then (if b < 44 then 3525908952119816077049403 else (if b < 45 then 5790486521005785035937708 else 4934988505356665574581455)) else (if b < 48 then (if b < 47 then 6729687830397993894058369 else 5953070532560853502746042) else (if b < 49 then 5008291152851565451243509 else 5398583505017210816363408))))))

theorem alpha_row_442 : alphaRow 442 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 442 380000000000000000000000000 alphaValues442
  · intro b
    fin_cases b
    · exact alpha_part_442_0
    · exact alpha_part_442_1
    · exact alpha_part_442_2
    · exact alpha_part_442_3
    · exact alpha_part_442_4
    · exact alpha_part_442_5
    · exact alpha_part_442_6
    · exact alpha_part_442_7
    · exact alpha_part_442_8
    · exact alpha_part_442_9
    · exact alpha_part_442_10
    · exact alpha_part_442_11
    · exact alpha_part_442_12
    · exact alpha_part_442_13
    · exact alpha_part_442_14
    · exact alpha_part_442_15
    · exact alpha_part_442_16
    · exact alpha_part_442_17
    · exact alpha_part_442_18
    · exact alpha_part_442_19
    · exact alpha_part_442_20
    · exact alpha_part_442_21
    · exact alpha_part_442_22
    · exact alpha_part_442_23
    · exact alpha_part_442_24
    · exact alpha_part_442_25
    · exact alpha_part_442_26
    · exact alpha_part_442_27
    · exact alpha_part_442_28
    · exact alpha_part_442_29
    · exact alpha_part_442_30
    · exact alpha_part_442_31
    · exact alpha_part_442_32
    · exact alpha_part_442_33
    · exact alpha_part_442_34
    · exact alpha_part_442_35
    · exact alpha_part_442_36
    · exact alpha_part_442_37
    · exact alpha_part_442_38
    · exact alpha_part_442_39
    · exact alpha_part_442_40
    · exact alpha_part_442_41
    · exact alpha_part_442_42
    · exact alpha_part_442_43
    · exact alpha_part_442_44
    · exact alpha_part_442_45
    · exact alpha_part_442_46
    · exact alpha_part_442_47
    · exact alpha_part_442_48
    · exact alpha_part_442_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
