module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized42 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176513882727053330615619105 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_42 (col : Nat) : specialized42 col = jrNat 42 col := by
  rfl

def alphaSpecial42 (b : Nat) : Nat :=
  sumNat (fun j => (specialized42 (20*b+j) - if 42 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_42 (b : Nat) : alphaPart 42 b = alphaSpecial42 b := by
  unfold alphaPart alphaSpecial42
  simp only [specialized_correct_42]

theorem alpha_part_42_0 : alphaPart 42 0 = 6091200997814795289745801 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_1 : alphaPart 42 1 = 6167442986201645103641518 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_2 : alphaPart 42 2 = 6018625921334579072788781 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_3 : alphaPart 42 3 = 4927910639516670600044667 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_4 : alphaPart 42 4 = 6674179800643656967490110 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_5 : alphaPart 42 5 = 4131802416999143131223532 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_6 : alphaPart 42 6 = 6157226632312930251138511 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_7 : alphaPart 42 7 = 6285604694689183964342400 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_8 : alphaPart 42 8 = 5462161855696587613269618 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_9 : alphaPart 42 9 = 5930055837910527047921040 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_10 : alphaPart 42 10 = 4765585071592197754636657 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_11 : alphaPart 42 11 = 7781657835172493130492313 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_12 : alphaPart 42 12 = 7190531731299062516302045 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_13 : alphaPart 42 13 = 7077983819685203256819230 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_14 : alphaPart 42 14 = 6277707207462631033130690 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_15 : alphaPart 42 15 = 7545460487719025122787540 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_16 : alphaPart 42 16 = 5501636114656198959888656 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_17 : alphaPart 42 17 = 6130929503230903907972159 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_18 : alphaPart 42 18 = 6145296944372849775691863 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_19 : alphaPart 42 19 = 6345762770963960097992275 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_20 : alphaPart 42 20 = 7128864701497216164392461 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_21 : alphaPart 42 21 = 6752356828672016791361698 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_22 : alphaPart 42 22 = 7382034283443537341729836 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_23 : alphaPart 42 23 = 6058488931117010599960268 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_24 : alphaPart 42 24 = 5099481491256942096660291 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_25 : alphaPart 42 25 = 6169663953656570747757786 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_26 : alphaPart 42 26 = 6561806342661232322234540 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_27 : alphaPart 42 27 = 7753650519100741516760898 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_28 : alphaPart 42 28 = 6604416064988296366613534 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_29 : alphaPart 42 29 = 6938360831079810167258178 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_30 : alphaPart 42 30 = 6487212368320859541684100 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_31 : alphaPart 42 31 = 7204350278100758998788819 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_32 : alphaPart 42 32 = 6500073998750451288936829 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_33 : alphaPart 42 33 = 6555201446801934965864959 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_34 : alphaPart 42 34 = 5501811900278854326557513 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_35 : alphaPart 42 35 = 4960653794035132717040880 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_36 : alphaPart 42 36 = 4833835304219947768787326 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_37 : alphaPart 42 37 = 8289550804461127815302346 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_38 : alphaPart 42 38 = 4444307306190949982893677 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_39 : alphaPart 42 39 = 6293408889775093399206629 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_40 : alphaPart 42 40 = 5147674846226267690538796 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_41 : alphaPart 42 41 = 6241754687814273450686342 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_42 : alphaPart 42 42 = 5673828264802332256072436 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_43 : alphaPart 42 43 = 8220829766193427336636034 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_44 : alphaPart 42 44 = 6454969148306303427035106 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_45 : alphaPart 42 45 = 6700450354586250715025531 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_46 : alphaPart 42 46 = 6536686603785137708569661 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_47 : alphaPart 42 47 = 6880767809322243892797302 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_48 : alphaPart 42 48 = 7493242984897712832886291 := by
  rw [alpha_special_eq_42]
  decide +kernel
theorem alpha_part_42_49 : alphaPart 42 49 = 4522709373611615001734872 := by
  rw [alpha_special_eq_42]
  decide +kernel

def alphaValues42 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6091200997814795289745801 else (if b < 2 then 6167442986201645103641518 else 6018625921334579072788781)) else (if b < 4 then 4927910639516670600044667 else (if b < 5 then 6674179800643656967490110 else 4131802416999143131223532))) else (if b < 9 then (if b < 7 then 6157226632312930251138511 else (if b < 8 then 6285604694689183964342400 else 5462161855696587613269618)) else (if b < 10 then 5930055837910527047921040 else (if b < 11 then 4765585071592197754636657 else 7781657835172493130492313)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7190531731299062516302045 else (if b < 14 then 7077983819685203256819230 else 6277707207462631033130690)) else (if b < 16 then 7545460487719025122787540 else (if b < 17 then 5501636114656198959888656 else 6130929503230903907972159))) else (if b < 21 then (if b < 19 then 6145296944372849775691863 else (if b < 20 then 6345762770963960097992275 else 7128864701497216164392461)) else (if b < 23 then (if b < 22 then 6752356828672016791361698 else 7382034283443537341729836) else (if b < 24 then 6058488931117010599960268 else 5099481491256942096660291))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6169663953656570747757786 else (if b < 27 then 6561806342661232322234540 else 7753650519100741516760898)) else (if b < 29 then 6604416064988296366613534 else (if b < 30 then 6938360831079810167258178 else 6487212368320859541684100))) else (if b < 34 then (if b < 32 then 7204350278100758998788819 else (if b < 33 then 6500073998750451288936829 else 6555201446801934965864959)) else (if b < 35 then 5501811900278854326557513 else (if b < 36 then 4960653794035132717040880 else 4833835304219947768787326)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8289550804461127815302346 else (if b < 39 then 4444307306190949982893677 else 6293408889775093399206629)) else (if b < 41 then 5147674846226267690538796 else (if b < 42 then 6241754687814273450686342 else 5673828264802332256072436))) else (if b < 46 then (if b < 44 then 8220829766193427336636034 else (if b < 45 then 6454969148306303427035106 else 6700450354586250715025531)) else (if b < 48 then (if b < 47 then 6536686603785137708569661 else 6880767809322243892797302) else (if b < 49 then 7493242984897712832886291 else 4522709373611615001734872))))))

theorem alpha_row_42 : alphaRow 42 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 42 380000000000000000000000000 alphaValues42
  · intro b
    fin_cases b
    · exact alpha_part_42_0
    · exact alpha_part_42_1
    · exact alpha_part_42_2
    · exact alpha_part_42_3
    · exact alpha_part_42_4
    · exact alpha_part_42_5
    · exact alpha_part_42_6
    · exact alpha_part_42_7
    · exact alpha_part_42_8
    · exact alpha_part_42_9
    · exact alpha_part_42_10
    · exact alpha_part_42_11
    · exact alpha_part_42_12
    · exact alpha_part_42_13
    · exact alpha_part_42_14
    · exact alpha_part_42_15
    · exact alpha_part_42_16
    · exact alpha_part_42_17
    · exact alpha_part_42_18
    · exact alpha_part_42_19
    · exact alpha_part_42_20
    · exact alpha_part_42_21
    · exact alpha_part_42_22
    · exact alpha_part_42_23
    · exact alpha_part_42_24
    · exact alpha_part_42_25
    · exact alpha_part_42_26
    · exact alpha_part_42_27
    · exact alpha_part_42_28
    · exact alpha_part_42_29
    · exact alpha_part_42_30
    · exact alpha_part_42_31
    · exact alpha_part_42_32
    · exact alpha_part_42_33
    · exact alpha_part_42_34
    · exact alpha_part_42_35
    · exact alpha_part_42_36
    · exact alpha_part_42_37
    · exact alpha_part_42_38
    · exact alpha_part_42_39
    · exact alpha_part_42_40
    · exact alpha_part_42_41
    · exact alpha_part_42_42
    · exact alpha_part_42_43
    · exact alpha_part_42_44
    · exact alpha_part_42_45
    · exact alpha_part_42_46
    · exact alpha_part_42_47
    · exact alpha_part_42_48
    · exact alpha_part_42_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
