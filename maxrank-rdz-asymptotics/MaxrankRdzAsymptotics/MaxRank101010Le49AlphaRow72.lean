module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized72 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 180015530100356229753907210 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_72 (col : Nat) : specialized72 col = jrNat 72 col := by
  rfl

def alphaSpecial72 (b : Nat) : Nat :=
  sumNat (fun j => (specialized72 (20*b+j) - if 72 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_72 (b : Nat) : alphaPart 72 b = alphaSpecial72 b := by
  unfold alphaPart alphaSpecial72
  simp only [specialized_correct_72]

theorem alpha_part_72_0 : alphaPart 72 0 = 6895832623964603764742221 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_1 : alphaPart 72 1 = 8932756664487616331560675 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_2 : alphaPart 72 2 = 6758672998466864368655588 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_3 : alphaPart 72 3 = 5690355530304293931114897 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_4 : alphaPart 72 4 = 4442636112671948412530042 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_5 : alphaPart 72 5 = 6257124523603138169428323 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_6 : alphaPart 72 6 = 5608637209639288962559713 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_7 : alphaPart 72 7 = 7624477407857443014489619 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_8 : alphaPart 72 8 = 5213268596225674978056529 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_9 : alphaPart 72 9 = 5955582138976385731882861 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_10 : alphaPart 72 10 = 6942003300632772781122804 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_11 : alphaPart 72 11 = 5584266318185958414074382 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_12 : alphaPart 72 12 = 7000081102217856475512770 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_13 : alphaPart 72 13 = 7469985867411587961562706 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_14 : alphaPart 72 14 = 5971136114974003766395318 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_15 : alphaPart 72 15 = 4267745949896366667602676 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_16 : alphaPart 72 16 = 6299183357689400025936561 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_17 : alphaPart 72 17 = 6123400052042864235684422 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_18 : alphaPart 72 18 = 5735217541214213565869279 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_19 : alphaPart 72 19 = 5997438030892145966102629 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_20 : alphaPart 72 20 = 4005876020442642233971505 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_21 : alphaPart 72 21 = 7144733319222544217538513 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_22 : alphaPart 72 22 = 6498794913794244750201239 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_23 : alphaPart 72 23 = 6605315044576324174863371 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_24 : alphaPart 72 24 = 5318602584622224313629095 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_25 : alphaPart 72 25 = 7247684671211453579973534 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_26 : alphaPart 72 26 = 6704108828329179984702723 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_27 : alphaPart 72 27 = 6098303318872904167924178 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_28 : alphaPart 72 28 = 6459974203398596019810705 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_29 : alphaPart 72 29 = 7036768803038777008403713 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_30 : alphaPart 72 30 = 6817021013887494035859287 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_31 : alphaPart 72 31 = 7464698024353949365052250 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_32 : alphaPart 72 32 = 7392462309293912440942754 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_33 : alphaPart 72 33 = 6481047031911928382190271 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_34 : alphaPart 72 34 = 4856945480890447634544214 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_35 : alphaPart 72 35 = 5173605233018610110124062 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_36 : alphaPart 72 36 = 6095367608194884629062115 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_37 : alphaPart 72 37 = 7469494185694476598762466 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_38 : alphaPart 72 38 = 3938644716374746805732918 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_39 : alphaPart 72 39 = 6149547763001565902533938 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_40 : alphaPart 72 40 = 6536045557525620497838738 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_41 : alphaPart 72 41 = 5592141046078476569698553 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_42 : alphaPart 72 42 = 7087827376787093666517804 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_43 : alphaPart 72 43 = 6270864289267384884853823 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_44 : alphaPart 72 44 = 4886806433686521798208339 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_45 : alphaPart 72 45 = 6108177110896481429195142 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_46 : alphaPart 72 46 = 4598246601774096096246676 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_47 : alphaPart 72 47 = 4805783374944886519300753 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_48 : alphaPart 72 48 = 4788876162810438579472613 := by
  rw [alpha_special_eq_72]
  decide +kernel
theorem alpha_part_72_49 : alphaPart 72 49 = 7354350537847978156783664 := by
  rw [alpha_special_eq_72]
  decide +kernel

def alphaValues72 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6895832623964603764742221 else (if b < 2 then 8932756664487616331560675 else 6758672998466864368655588)) else (if b < 4 then 5690355530304293931114897 else (if b < 5 then 4442636112671948412530042 else 6257124523603138169428323))) else (if b < 9 then (if b < 7 then 5608637209639288962559713 else (if b < 8 then 7624477407857443014489619 else 5213268596225674978056529)) else (if b < 10 then 5955582138976385731882861 else (if b < 11 then 6942003300632772781122804 else 5584266318185958414074382)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7000081102217856475512770 else (if b < 14 then 7469985867411587961562706 else 5971136114974003766395318)) else (if b < 16 then 4267745949896366667602676 else (if b < 17 then 6299183357689400025936561 else 6123400052042864235684422))) else (if b < 21 then (if b < 19 then 5735217541214213565869279 else (if b < 20 then 5997438030892145966102629 else 4005876020442642233971505)) else (if b < 23 then (if b < 22 then 7144733319222544217538513 else 6498794913794244750201239) else (if b < 24 then 6605315044576324174863371 else 5318602584622224313629095))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7247684671211453579973534 else (if b < 27 then 6704108828329179984702723 else 6098303318872904167924178)) else (if b < 29 then 6459974203398596019810705 else (if b < 30 then 7036768803038777008403713 else 6817021013887494035859287))) else (if b < 34 then (if b < 32 then 7464698024353949365052250 else (if b < 33 then 7392462309293912440942754 else 6481047031911928382190271)) else (if b < 35 then 4856945480890447634544214 else (if b < 36 then 5173605233018610110124062 else 6095367608194884629062115)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7469494185694476598762466 else (if b < 39 then 3938644716374746805732918 else 6149547763001565902533938)) else (if b < 41 then 6536045557525620497838738 else (if b < 42 then 5592141046078476569698553 else 7087827376787093666517804))) else (if b < 46 then (if b < 44 then 6270864289267384884853823 else (if b < 45 then 4886806433686521798208339 else 6108177110896481429195142)) else (if b < 48 then (if b < 47 then 4598246601774096096246676 else 4805783374944886519300753) else (if b < 49 then 4788876162810438579472613 else 7354350537847978156783664))))))

theorem alpha_row_72 : alphaRow 72 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 72 380000000000000000000000000 alphaValues72
  · intro b
    fin_cases b
    · exact alpha_part_72_0
    · exact alpha_part_72_1
    · exact alpha_part_72_2
    · exact alpha_part_72_3
    · exact alpha_part_72_4
    · exact alpha_part_72_5
    · exact alpha_part_72_6
    · exact alpha_part_72_7
    · exact alpha_part_72_8
    · exact alpha_part_72_9
    · exact alpha_part_72_10
    · exact alpha_part_72_11
    · exact alpha_part_72_12
    · exact alpha_part_72_13
    · exact alpha_part_72_14
    · exact alpha_part_72_15
    · exact alpha_part_72_16
    · exact alpha_part_72_17
    · exact alpha_part_72_18
    · exact alpha_part_72_19
    · exact alpha_part_72_20
    · exact alpha_part_72_21
    · exact alpha_part_72_22
    · exact alpha_part_72_23
    · exact alpha_part_72_24
    · exact alpha_part_72_25
    · exact alpha_part_72_26
    · exact alpha_part_72_27
    · exact alpha_part_72_28
    · exact alpha_part_72_29
    · exact alpha_part_72_30
    · exact alpha_part_72_31
    · exact alpha_part_72_32
    · exact alpha_part_72_33
    · exact alpha_part_72_34
    · exact alpha_part_72_35
    · exact alpha_part_72_36
    · exact alpha_part_72_37
    · exact alpha_part_72_38
    · exact alpha_part_72_39
    · exact alpha_part_72_40
    · exact alpha_part_72_41
    · exact alpha_part_72_42
    · exact alpha_part_72_43
    · exact alpha_part_72_44
    · exact alpha_part_72_45
    · exact alpha_part_72_46
    · exact alpha_part_72_47
    · exact alpha_part_72_48
    · exact alpha_part_72_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
