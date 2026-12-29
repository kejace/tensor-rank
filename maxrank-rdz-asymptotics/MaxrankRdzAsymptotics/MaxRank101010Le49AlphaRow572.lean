module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized572 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178931364777747031129726793 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_572 (col : Nat) : specialized572 col = jrNat 572 col := by
  rfl

def alphaSpecial572 (b : Nat) : Nat :=
  sumNat (fun j => (specialized572 (20*b+j) - if 572 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_572 (b : Nat) : alphaPart 572 b = alphaSpecial572 b := by
  unfold alphaPart alphaSpecial572
  simp only [specialized_correct_572]

theorem alpha_part_572_0 : alphaPart 572 0 = 6621896473968448890409083 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_1 : alphaPart 572 1 = 6134473270055345568426528 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_2 : alphaPart 572 2 = 5095828065800582066443040 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_3 : alphaPart 572 3 = 4181212468090028434952813 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_4 : alphaPart 572 4 = 3636116623791855530123011 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_5 : alphaPart 572 5 = 6897480652240327486148502 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_6 : alphaPart 572 6 = 3663803909219514664629304 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_7 : alphaPart 572 7 = 4960765728383480849950005 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_8 : alphaPart 572 8 = 5202559629906306515407770 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_9 : alphaPart 572 9 = 5544553550584112551266429 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_10 : alphaPart 572 10 = 4518056383266025836739224 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_11 : alphaPart 572 11 = 5024380115493112460660209 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_12 : alphaPart 572 12 = 5418303771834548309723201 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_13 : alphaPart 572 13 = 5908595088937723704257094 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_14 : alphaPart 572 14 = 5393779589774478353090355 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_15 : alphaPart 572 15 = 6449579676175654390888066 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_16 : alphaPart 572 16 = 5249899855014450674205843 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_17 : alphaPart 572 17 = 5036976861992506525708312 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_18 : alphaPart 572 18 = 5847264974001740855514375 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_19 : alphaPart 572 19 = 3442081327275114463058055 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_20 : alphaPart 572 20 = 4777342681580705263904429 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_21 : alphaPart 572 21 = 5386975805896628372431541 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_22 : alphaPart 572 22 = 5951241038226278391210278 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_23 : alphaPart 572 23 = 4436424528484540841211867 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_24 : alphaPart 572 24 = 3096474079338355517455783 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_25 : alphaPart 572 25 = 5135643552767987720921092 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_26 : alphaPart 572 26 = 5392560827171221266496599 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_27 : alphaPart 572 27 = 4831687313245032743933131 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_28 : alphaPart 572 28 = 4506768788550716589962395 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_29 : alphaPart 572 29 = 3527769446733258438970417 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_30 : alphaPart 572 30 = 5057665469989366356095319 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_31 : alphaPart 572 31 = 5769238859212716763193703 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_32 : alphaPart 572 32 = 5474251301031250750090541 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_33 : alphaPart 572 33 = 5062409136415052471723831 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_34 : alphaPart 572 34 = 4346062815555502901737084 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_35 : alphaPart 572 35 = 4222977404598802856025305 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_36 : alphaPart 572 36 = 3774767837934774005911452 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_37 : alphaPart 572 37 = 3997347008037686701883269 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_38 : alphaPart 572 38 = 5898580116690182442924882 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_39 : alphaPart 572 39 = 4660048801181124777163178 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_40 : alphaPart 572 40 = 5242071001168609273063798 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_41 : alphaPart 572 41 = 5960491431660810159154313 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_42 : alphaPart 572 42 = 4838633835506724828450206 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_43 : alphaPart 572 43 = 4572404369487849286397913 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_44 : alphaPart 572 44 = 4167369930849082184570740 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_45 : alphaPart 572 45 = 4989831768438576057213915 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_46 : alphaPart 572 46 = 4661532744996687786279084 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_47 : alphaPart 572 47 = 3251570652584837410574353 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_48 : alphaPart 572 48 = 5239545958962741556576277 := by
  rw [alpha_special_eq_572]
  decide +kernel
theorem alpha_part_572_49 : alphaPart 572 49 = 4569323410653663694432425 := by
  rw [alpha_special_eq_572]
  decide +kernel

def alphaValues572 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6621896473968448890409083 else (if b < 2 then 6134473270055345568426528 else 5095828065800582066443040)) else (if b < 4 then 4181212468090028434952813 else (if b < 5 then 3636116623791855530123011 else 6897480652240327486148502))) else (if b < 9 then (if b < 7 then 3663803909219514664629304 else (if b < 8 then 4960765728383480849950005 else 5202559629906306515407770)) else (if b < 10 then 5544553550584112551266429 else (if b < 11 then 4518056383266025836739224 else 5024380115493112460660209)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5418303771834548309723201 else (if b < 14 then 5908595088937723704257094 else 5393779589774478353090355)) else (if b < 16 then 6449579676175654390888066 else (if b < 17 then 5249899855014450674205843 else 5036976861992506525708312))) else (if b < 21 then (if b < 19 then 5847264974001740855514375 else (if b < 20 then 3442081327275114463058055 else 4777342681580705263904429)) else (if b < 23 then (if b < 22 then 5386975805896628372431541 else 5951241038226278391210278) else (if b < 24 then 4436424528484540841211867 else 3096474079338355517455783))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5135643552767987720921092 else (if b < 27 then 5392560827171221266496599 else 4831687313245032743933131)) else (if b < 29 then 4506768788550716589962395 else (if b < 30 then 3527769446733258438970417 else 5057665469989366356095319))) else (if b < 34 then (if b < 32 then 5769238859212716763193703 else (if b < 33 then 5474251301031250750090541 else 5062409136415052471723831)) else (if b < 35 then 4346062815555502901737084 else (if b < 36 then 4222977404598802856025305 else 3774767837934774005911452)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3997347008037686701883269 else (if b < 39 then 5898580116690182442924882 else 4660048801181124777163178)) else (if b < 41 then 5242071001168609273063798 else (if b < 42 then 5960491431660810159154313 else 4838633835506724828450206))) else (if b < 46 then (if b < 44 then 4572404369487849286397913 else (if b < 45 then 4167369930849082184570740 else 4989831768438576057213915)) else (if b < 48 then (if b < 47 then 4661532744996687786279084 else 3251570652584837410574353) else (if b < 49 then 5239545958962741556576277 else 4569323410653663694432425))))))

theorem alpha_row_572 : alphaRow 572 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 572 380000000000000000000000000 alphaValues572
  · intro b
    fin_cases b
    · exact alpha_part_572_0
    · exact alpha_part_572_1
    · exact alpha_part_572_2
    · exact alpha_part_572_3
    · exact alpha_part_572_4
    · exact alpha_part_572_5
    · exact alpha_part_572_6
    · exact alpha_part_572_7
    · exact alpha_part_572_8
    · exact alpha_part_572_9
    · exact alpha_part_572_10
    · exact alpha_part_572_11
    · exact alpha_part_572_12
    · exact alpha_part_572_13
    · exact alpha_part_572_14
    · exact alpha_part_572_15
    · exact alpha_part_572_16
    · exact alpha_part_572_17
    · exact alpha_part_572_18
    · exact alpha_part_572_19
    · exact alpha_part_572_20
    · exact alpha_part_572_21
    · exact alpha_part_572_22
    · exact alpha_part_572_23
    · exact alpha_part_572_24
    · exact alpha_part_572_25
    · exact alpha_part_572_26
    · exact alpha_part_572_27
    · exact alpha_part_572_28
    · exact alpha_part_572_29
    · exact alpha_part_572_30
    · exact alpha_part_572_31
    · exact alpha_part_572_32
    · exact alpha_part_572_33
    · exact alpha_part_572_34
    · exact alpha_part_572_35
    · exact alpha_part_572_36
    · exact alpha_part_572_37
    · exact alpha_part_572_38
    · exact alpha_part_572_39
    · exact alpha_part_572_40
    · exact alpha_part_572_41
    · exact alpha_part_572_42
    · exact alpha_part_572_43
    · exact alpha_part_572_44
    · exact alpha_part_572_45
    · exact alpha_part_572_46
    · exact alpha_part_572_47
    · exact alpha_part_572_48
    · exact alpha_part_572_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
