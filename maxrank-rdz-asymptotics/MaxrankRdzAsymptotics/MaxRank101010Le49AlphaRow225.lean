module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized225 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179727453822243986784472847 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_225 (col : Nat) : specialized225 col = jrNat 225 col := by
  rfl

def alphaSpecial225 (b : Nat) : Nat :=
  sumNat (fun j => (specialized225 (20*b+j) - if 225 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_225 (b : Nat) : alphaPart 225 b = alphaSpecial225 b := by
  unfold alphaPart alphaSpecial225
  simp only [specialized_correct_225]

theorem alpha_part_225_0 : alphaPart 225 0 = 6608092708274679817682419 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_1 : alphaPart 225 1 = 5400228745220371894535612 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_2 : alphaPart 225 2 = 8566444440812808445720054 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_3 : alphaPart 225 3 = 5093530181766041459121899 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_4 : alphaPart 225 4 = 4902541212082992397092857 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_5 : alphaPart 225 5 = 5907743512751914191910862 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_6 : alphaPart 225 6 = 4778694716332221976348590 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_7 : alphaPart 225 7 = 5451977251326848624592824 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_8 : alphaPart 225 8 = 5359357324960372344650386 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_9 : alphaPart 225 9 = 6838225057592882336511055 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_10 : alphaPart 225 10 = 7188225887723582536625627 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_11 : alphaPart 225 11 = 7675545490285125664332930 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_12 : alphaPart 225 12 = 7034166630238087359413946 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_13 : alphaPart 225 13 = 5587857420626573994702330 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_14 : alphaPart 225 14 = 3957397846691599292598880 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_15 : alphaPart 225 15 = 4963641181426418145393448 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_16 : alphaPart 225 16 = 4635521705009841218498785 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_17 : alphaPart 225 17 = 5468958438122118976161779 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_18 : alphaPart 225 18 = 6576255919707226608824885 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_19 : alphaPart 225 19 = 4811668260821477102300657 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_20 : alphaPart 225 20 = 4458766098099236527490084 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_21 : alphaPart 225 21 = 6818234937280150835563732 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_22 : alphaPart 225 22 = 4432457095899621940257571 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_23 : alphaPart 225 23 = 7956298791963644084549673 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_24 : alphaPart 225 24 = 5751955073016096753924269 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_25 : alphaPart 225 25 = 4552175384582906137118632 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_26 : alphaPart 225 26 = 4574306150789180414900623 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_27 : alphaPart 225 27 = 6235065882681164352391560 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_28 : alphaPart 225 28 = 4631391378096022262761059 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_29 : alphaPart 225 29 = 5570997366377411562315554 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_30 : alphaPart 225 30 = 6096072593201130969542084 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_31 : alphaPart 225 31 = 5077874116968749715334686 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_32 : alphaPart 225 32 = 7889482480844080214607903 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_33 : alphaPart 225 33 = 7134281680968456605106675 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_34 : alphaPart 225 34 = 4587321265120087549222515 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_35 : alphaPart 225 35 = 6092074680831509167147614 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_36 : alphaPart 225 36 = 4942387691432621114797295 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_37 : alphaPart 225 37 = 5471904147654398152058946 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_38 : alphaPart 225 38 = 4869934235195046220887827 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_39 : alphaPart 225 39 = 5340082142902729845324695 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_40 : alphaPart 225 40 = 6151481102143841750752577 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_41 : alphaPart 225 41 = 6214355651924904148453350 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_42 : alphaPart 225 42 = 4832520691636017091006383 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_43 : alphaPart 225 43 = 5812069712529549818594996 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_44 : alphaPart 225 44 = 5030092172254564326989758 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_45 : alphaPart 225 45 = 5494896514665354905936953 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_46 : alphaPart 225 46 = 3997244719241382741172881 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_47 : alphaPart 225 47 = 6003696612521591906336926 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_48 : alphaPart 225 48 = 6461080806314616991289183 := by
  rw [alpha_special_eq_225]
  decide +kernel
theorem alpha_part_225_49 : alphaPart 225 49 = 5287948937818981376021868 := by
  rw [alpha_special_eq_225]
  decide +kernel

def alphaValues225 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6608092708274679817682419 else (if b < 2 then 5400228745220371894535612 else 8566444440812808445720054)) else (if b < 4 then 5093530181766041459121899 else (if b < 5 then 4902541212082992397092857 else 5907743512751914191910862))) else (if b < 9 then (if b < 7 then 4778694716332221976348590 else (if b < 8 then 5451977251326848624592824 else 5359357324960372344650386)) else (if b < 10 then 6838225057592882336511055 else (if b < 11 then 7188225887723582536625627 else 7675545490285125664332930)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7034166630238087359413946 else (if b < 14 then 5587857420626573994702330 else 3957397846691599292598880)) else (if b < 16 then 4963641181426418145393448 else (if b < 17 then 4635521705009841218498785 else 5468958438122118976161779))) else (if b < 21 then (if b < 19 then 6576255919707226608824885 else (if b < 20 then 4811668260821477102300657 else 4458766098099236527490084)) else (if b < 23 then (if b < 22 then 6818234937280150835563732 else 4432457095899621940257571) else (if b < 24 then 7956298791963644084549673 else 5751955073016096753924269))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4552175384582906137118632 else (if b < 27 then 4574306150789180414900623 else 6235065882681164352391560)) else (if b < 29 then 4631391378096022262761059 else (if b < 30 then 5570997366377411562315554 else 6096072593201130969542084))) else (if b < 34 then (if b < 32 then 5077874116968749715334686 else (if b < 33 then 7889482480844080214607903 else 7134281680968456605106675)) else (if b < 35 then 4587321265120087549222515 else (if b < 36 then 6092074680831509167147614 else 4942387691432621114797295)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5471904147654398152058946 else (if b < 39 then 4869934235195046220887827 else 5340082142902729845324695)) else (if b < 41 then 6151481102143841750752577 else (if b < 42 then 6214355651924904148453350 else 4832520691636017091006383))) else (if b < 46 then (if b < 44 then 5812069712529549818594996 else (if b < 45 then 5030092172254564326989758 else 5494896514665354905936953)) else (if b < 48 then (if b < 47 then 3997244719241382741172881 else 6003696612521591906336926) else (if b < 49 then 6461080806314616991289183 else 5287948937818981376021868))))))

theorem alpha_row_225 : alphaRow 225 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 225 380000000000000000000000000 alphaValues225
  · intro b
    fin_cases b
    · exact alpha_part_225_0
    · exact alpha_part_225_1
    · exact alpha_part_225_2
    · exact alpha_part_225_3
    · exact alpha_part_225_4
    · exact alpha_part_225_5
    · exact alpha_part_225_6
    · exact alpha_part_225_7
    · exact alpha_part_225_8
    · exact alpha_part_225_9
    · exact alpha_part_225_10
    · exact alpha_part_225_11
    · exact alpha_part_225_12
    · exact alpha_part_225_13
    · exact alpha_part_225_14
    · exact alpha_part_225_15
    · exact alpha_part_225_16
    · exact alpha_part_225_17
    · exact alpha_part_225_18
    · exact alpha_part_225_19
    · exact alpha_part_225_20
    · exact alpha_part_225_21
    · exact alpha_part_225_22
    · exact alpha_part_225_23
    · exact alpha_part_225_24
    · exact alpha_part_225_25
    · exact alpha_part_225_26
    · exact alpha_part_225_27
    · exact alpha_part_225_28
    · exact alpha_part_225_29
    · exact alpha_part_225_30
    · exact alpha_part_225_31
    · exact alpha_part_225_32
    · exact alpha_part_225_33
    · exact alpha_part_225_34
    · exact alpha_part_225_35
    · exact alpha_part_225_36
    · exact alpha_part_225_37
    · exact alpha_part_225_38
    · exact alpha_part_225_39
    · exact alpha_part_225_40
    · exact alpha_part_225_41
    · exact alpha_part_225_42
    · exact alpha_part_225_43
    · exact alpha_part_225_44
    · exact alpha_part_225_45
    · exact alpha_part_225_46
    · exact alpha_part_225_47
    · exact alpha_part_225_48
    · exact alpha_part_225_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
