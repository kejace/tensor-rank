module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized226 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179199973451070867794575023 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_226 (col : Nat) : specialized226 col = jrNat 226 col := by
  rfl

def alphaSpecial226 (b : Nat) : Nat :=
  sumNat (fun j => (specialized226 (20*b+j) - if 226 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_226 (b : Nat) : alphaPart 226 b = alphaSpecial226 b := by
  unfold alphaPart alphaSpecial226
  simp only [specialized_correct_226]

theorem alpha_part_226_0 : alphaPart 226 0 = 5179478735480295305044178 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_1 : alphaPart 226 1 = 5237504305360503032345314 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_2 : alphaPart 226 2 = 6016293012043254785112362 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_3 : alphaPart 226 3 = 5392356739002737155257610 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_4 : alphaPart 226 4 = 6490696316742039095109143 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_5 : alphaPart 226 5 = 5482391593843022050150724 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_6 : alphaPart 226 6 = 6055435578012368808399797 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_7 : alphaPart 226 7 = 5603696734241255618748686 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_8 : alphaPart 226 8 = 5590251004939097888969806 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_9 : alphaPart 226 9 = 5325327103556146336503594 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_10 : alphaPart 226 10 = 6746884219728787955552029 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_11 : alphaPart 226 11 = 5449594440103253059642852 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_12 : alphaPart 226 12 = 4357918306957831831569642 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_13 : alphaPart 226 13 = 4723751124013004233214390 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_14 : alphaPart 226 14 = 7181790034884704433538273 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_15 : alphaPart 226 15 = 4401354363578022979147638 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_16 : alphaPart 226 16 = 5091296999210530817666494 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_17 : alphaPart 226 17 = 5105750333472721968104072 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_18 : alphaPart 226 18 = 3676448948235961800304045 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_19 : alphaPart 226 19 = 6172412480134454794786123 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_20 : alphaPart 226 20 = 5526006012261529233817236 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_21 : alphaPart 226 21 = 4681956031386263363781197 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_22 : alphaPart 226 22 = 5682411859532472292219200 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_23 : alphaPart 226 23 = 5172330233086129803297095 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_24 : alphaPart 226 24 = 5036076203756053520522654 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_25 : alphaPart 226 25 = 6541395338879627132917373 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_26 : alphaPart 226 26 = 4127579492172837719727992 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_27 : alphaPart 226 27 = 4921421383287520713463857 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_28 : alphaPart 226 28 = 5736598950072788647891333 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_29 : alphaPart 226 29 = 5274403761178016144859271 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_30 : alphaPart 226 30 = 4454218542892594832909355 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_31 : alphaPart 226 31 = 6785927019694014753274255 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_32 : alphaPart 226 32 = 5331321095698577358254321 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_33 : alphaPart 226 33 = 5587093513179356280073646 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_34 : alphaPart 226 34 = 5148498998714381484350230 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_35 : alphaPart 226 35 = 3509042141102620695330127 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_36 : alphaPart 226 36 = 5451697816005868229248068 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_37 : alphaPart 226 37 = 3691727705665771089118102 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_38 : alphaPart 226 38 = 7075375899391814524343549 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_39 : alphaPart 226 39 = 6121239941701597606905438 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_40 : alphaPart 226 40 = 4168067447888273642866336 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_41 : alphaPart 226 41 = 7395049195906767161590927 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_42 : alphaPart 226 42 = 5349008544281950474690639 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_43 : alphaPart 226 43 = 5089541329722343833324686 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_44 : alphaPart 226 44 = 5960309069837295065840412 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_45 : alphaPart 226 45 = 4353728660297744181419815 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_46 : alphaPart 226 46 = 7084400632950231835673525 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_47 : alphaPart 226 47 = 5010218267865589088939823 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_48 : alphaPart 226 48 = 4011482176515844936907619 := by
  rw [alpha_special_eq_226]
  decide +kernel
theorem alpha_part_226_49 : alphaPart 226 49 = 4038921669953502435080521 := by
  rw [alpha_special_eq_226]
  decide +kernel

def alphaValues226 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5179478735480295305044178 else (if b < 2 then 5237504305360503032345314 else 6016293012043254785112362)) else (if b < 4 then 5392356739002737155257610 else (if b < 5 then 6490696316742039095109143 else 5482391593843022050150724))) else (if b < 9 then (if b < 7 then 6055435578012368808399797 else (if b < 8 then 5603696734241255618748686 else 5590251004939097888969806)) else (if b < 10 then 5325327103556146336503594 else (if b < 11 then 6746884219728787955552029 else 5449594440103253059642852)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4357918306957831831569642 else (if b < 14 then 4723751124013004233214390 else 7181790034884704433538273)) else (if b < 16 then 4401354363578022979147638 else (if b < 17 then 5091296999210530817666494 else 5105750333472721968104072))) else (if b < 21 then (if b < 19 then 3676448948235961800304045 else (if b < 20 then 6172412480134454794786123 else 5526006012261529233817236)) else (if b < 23 then (if b < 22 then 4681956031386263363781197 else 5682411859532472292219200) else (if b < 24 then 5172330233086129803297095 else 5036076203756053520522654))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6541395338879627132917373 else (if b < 27 then 4127579492172837719727992 else 4921421383287520713463857)) else (if b < 29 then 5736598950072788647891333 else (if b < 30 then 5274403761178016144859271 else 4454218542892594832909355))) else (if b < 34 then (if b < 32 then 6785927019694014753274255 else (if b < 33 then 5331321095698577358254321 else 5587093513179356280073646)) else (if b < 35 then 5148498998714381484350230 else (if b < 36 then 3509042141102620695330127 else 5451697816005868229248068)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3691727705665771089118102 else (if b < 39 then 7075375899391814524343549 else 6121239941701597606905438)) else (if b < 41 then 4168067447888273642866336 else (if b < 42 then 7395049195906767161590927 else 5349008544281950474690639))) else (if b < 46 then (if b < 44 then 5089541329722343833324686 else (if b < 45 then 5960309069837295065840412 else 4353728660297744181419815)) else (if b < 48 then (if b < 47 then 7084400632950231835673525 else 5010218267865589088939823) else (if b < 49 then 4011482176515844936907619 else 4038921669953502435080521))))))

theorem alpha_row_226 : alphaRow 226 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 226 380000000000000000000000000 alphaValues226
  · intro b
    fin_cases b
    · exact alpha_part_226_0
    · exact alpha_part_226_1
    · exact alpha_part_226_2
    · exact alpha_part_226_3
    · exact alpha_part_226_4
    · exact alpha_part_226_5
    · exact alpha_part_226_6
    · exact alpha_part_226_7
    · exact alpha_part_226_8
    · exact alpha_part_226_9
    · exact alpha_part_226_10
    · exact alpha_part_226_11
    · exact alpha_part_226_12
    · exact alpha_part_226_13
    · exact alpha_part_226_14
    · exact alpha_part_226_15
    · exact alpha_part_226_16
    · exact alpha_part_226_17
    · exact alpha_part_226_18
    · exact alpha_part_226_19
    · exact alpha_part_226_20
    · exact alpha_part_226_21
    · exact alpha_part_226_22
    · exact alpha_part_226_23
    · exact alpha_part_226_24
    · exact alpha_part_226_25
    · exact alpha_part_226_26
    · exact alpha_part_226_27
    · exact alpha_part_226_28
    · exact alpha_part_226_29
    · exact alpha_part_226_30
    · exact alpha_part_226_31
    · exact alpha_part_226_32
    · exact alpha_part_226_33
    · exact alpha_part_226_34
    · exact alpha_part_226_35
    · exact alpha_part_226_36
    · exact alpha_part_226_37
    · exact alpha_part_226_38
    · exact alpha_part_226_39
    · exact alpha_part_226_40
    · exact alpha_part_226_41
    · exact alpha_part_226_42
    · exact alpha_part_226_43
    · exact alpha_part_226_44
    · exact alpha_part_226_45
    · exact alpha_part_226_46
    · exact alpha_part_226_47
    · exact alpha_part_226_48
    · exact alpha_part_226_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
