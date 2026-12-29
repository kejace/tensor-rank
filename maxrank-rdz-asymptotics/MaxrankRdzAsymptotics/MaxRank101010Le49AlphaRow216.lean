module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized216 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1216435108431161853885976 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r986 col / rDen col % 65536))) + (1199840360696705564068765 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r996 col / rDen col % 65536))) + (1231284649838184580009969 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1006 col / rDen col % 65536))) + (1196435163275900980527858 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1016 col / rDen col % 65536))) + (1125902880023855619686066 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1026 col / rDen col % 65536))) + (1141019259954419640320389 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1036 col / rDen col % 65536))) + (1210548284478354330929664 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1046 col / rDen col % 65536))) + (1369677840383836551341704 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1056 col / rDen col % 65536))) + (1171620610787511430070257 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1066 col / rDen col % 65536))) + (840689317347740787285643 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1076 col / rDen col % 65536))) + (1231888300741860228247894 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1086 col / rDen col % 65536))) + (1302391517191840175604452 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1096 col / rDen col % 65536))) + (1233152758615817464484743 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1106 col / rDen col % 65536))) + (1206687458648698748714116 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1116 col / rDen col % 65536))) + (1432061599690445732615083 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1126 col / rDen col % 65536))) + (1169384363282131588213414 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1136 col / rDen col % 65536))) + (1290443793697640920648870 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1146 col / rDen col % 65536))) + (1234264633802608650094673 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1156 col / rDen col % 65536))) + (1203364260749072628373111 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1166 col / rDen col % 65536))) + (1228319721332047817842614 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1176 col / rDen col % 65536))) + (1182560265168183076699867 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1186 col / rDen col % 65536))) + (1208008141687108798377303 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1196 col / rDen col % 65536))) + (1085560800364209054086446 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1206 col / rDen col % 65536))) + (1319967153591846127099096 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1216 col / rDen col % 65536))) + (1202407590284287961190538 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1226 col / rDen col % 65536))) + (1168711447212477918002189 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1236 col / rDen col % 65536))) + (1241902166384467787627515 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1246 col / rDen col % 65536))) + (1244329432844941594097908 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1256 col / rDen col % 65536))) + (1274915721443003085930823 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1266 col / rDen col % 65536))) + (1202196088091717877450536 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1276 col / rDen col % 65536))) + (1220175891526519831517716 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1286 col / rDen col % 65536))) + (1173855483246538324641820 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1296 col / rDen col % 65536))) + (1374542522044222815565345 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1306 col / rDen col % 65536))) + (1241770136353229051818451 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1316 col / rDen col % 65536))) + (1104973162356992613002144 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1326 col / rDen col % 65536))) + (1200337221678877567641388 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1336 col / rDen col % 65536))) + (1080878944056964017774518 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1346 col / rDen col % 65536))) + (1199053188913635772880832 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1356 col / rDen col % 65536))) + (1252148960771114340904067 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1366 col / rDen col % 65536))) + (1184279719344336284012534 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1376 col / rDen col % 65536))) + (1221788302965761410514086 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1386 col / rDen col % 65536))) + (1061943898912589610862438 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1396 col / rDen col % 65536))) + (1196368823728589214685298 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1406 col / rDen col % 65536))) + (1119554683538070073246676 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1416 col / rDen col % 65536))) + (1162726332296193668793892 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1426 col / rDen col % 65536))) + (1109524185793381247798430 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1436 col / rDen col % 65536))) + (824797525754520466437405 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1446 col / rDen col % 65536))) + (1223232072033074084212579 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1456 col / rDen col % 65536))) + (1201519847310441791411797 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176288450817222351357714674 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_216 (col : Nat) : specialized216 col = jrNat 216 col := by
  rfl

def alphaSpecial216 (b : Nat) : Nat :=
  sumNat (fun j => (specialized216 (20*b+j) - if 216 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_216 (b : Nat) : alphaPart 216 b = alphaSpecial216 b := by
  unfold alphaPart alphaSpecial216
  simp only [specialized_correct_216]

theorem alpha_part_216_0 : alphaPart 216 0 = 5898019145333832562000457 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_1 : alphaPart 216 1 = 5110182150984843352314486 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_2 : alphaPart 216 2 = 8123864860143350026005101 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_3 : alphaPart 216 3 = 5730103702363733363479100 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_4 : alphaPart 216 4 = 6383249707600420444987539 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_5 : alphaPart 216 5 = 6240189218127920619727413 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_6 : alphaPart 216 6 = 6197868438565737067019605 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_7 : alphaPart 216 7 = 5273017159649454354939757 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_8 : alphaPart 216 8 = 7641489740676467702941170 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_9 : alphaPart 216 9 = 6749451902075669264205317 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_10 : alphaPart 216 10 = 7328741488273695892433577 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_11 : alphaPart 216 11 = 6862474146077615752599082 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_12 : alphaPart 216 12 = 8149288913866018786499258 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_13 : alphaPart 216 13 = 8406442461706598113121005 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_14 : alphaPart 216 14 = 5665219808458779864324334 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_15 : alphaPart 216 15 = 6101927415879420951211032 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_16 : alphaPart 216 16 = 7775896185455847960959701 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_17 : alphaPart 216 17 = 6051202163391152888191725 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_18 : alphaPart 216 18 = 6853112286177881953976190 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_19 : alphaPart 216 19 = 7508549450110959950841984 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_20 : alphaPart 216 20 = 5123092716014116407015095 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_21 : alphaPart 216 21 = 8104080526540390548589223 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_22 : alphaPart 216 22 = 5998089477897012953210440 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_23 : alphaPart 216 23 = 5041997013069225088759447 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_24 : alphaPart 216 24 = 5998414279887769288195635 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_25 : alphaPart 216 25 = 5282893017695979788747793 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_26 : alphaPart 216 26 = 7308356301225545374334668 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_27 : alphaPart 216 27 = 6364515285874697408372965 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_28 : alphaPart 216 28 = 6958810437275391769931442 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_29 : alphaPart 216 29 = 4738825379998944518359476 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_30 : alphaPart 216 30 = 6318746334808132767960652 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_31 : alphaPart 216 31 = 4467519799792263420663559 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_32 : alphaPart 216 32 = 6231497270439320230084848 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_33 : alphaPart 216 33 = 6644374217147487962672231 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_34 : alphaPart 216 34 = 5678348869510222672386853 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_35 : alphaPart 216 35 = 6367612039140867316807108 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_36 : alphaPart 216 36 = 5411690146743769215011790 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_37 : alphaPart 216 37 = 5413132664073704813557718 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_38 : alphaPart 216 38 = 5881705490769651388171475 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_39 : alphaPart 216 39 = 6905925859736086282129985 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_40 : alphaPart 216 40 = 4459234361031044897637067 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_41 : alphaPart 216 41 = 5381773800578570489080074 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_42 : alphaPart 216 42 = 7165660840777545026925115 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_43 : alphaPart 216 43 = 8287022618357503460977616 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_44 : alphaPart 216 44 = 6999400074766267005201202 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_45 : alphaPart 216 45 = 7455126966330616350725632 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_46 : alphaPart 216 46 = 4041867574275426646661250 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_47 : alphaPart 216 47 = 5929660448396490138371436 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_48 : alphaPart 216 48 = 5722888242809502553313552 := by
  rw [alpha_special_eq_216]
  decide +kernel
theorem alpha_part_216_49 : alphaPart 216 49 = 6337820058144672365910564 := by
  rw [alpha_special_eq_216]
  decide +kernel

def alphaValues216 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5898019145333832562000457 else (if b < 2 then 5110182150984843352314486 else 8123864860143350026005101)) else (if b < 4 then 5730103702363733363479100 else (if b < 5 then 6383249707600420444987539 else 6240189218127920619727413))) else (if b < 9 then (if b < 7 then 6197868438565737067019605 else (if b < 8 then 5273017159649454354939757 else 7641489740676467702941170)) else (if b < 10 then 6749451902075669264205317 else (if b < 11 then 7328741488273695892433577 else 6862474146077615752599082)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8149288913866018786499258 else (if b < 14 then 8406442461706598113121005 else 5665219808458779864324334)) else (if b < 16 then 6101927415879420951211032 else (if b < 17 then 7775896185455847960959701 else 6051202163391152888191725))) else (if b < 21 then (if b < 19 then 6853112286177881953976190 else (if b < 20 then 7508549450110959950841984 else 5123092716014116407015095)) else (if b < 23 then (if b < 22 then 8104080526540390548589223 else 5998089477897012953210440) else (if b < 24 then 5041997013069225088759447 else 5998414279887769288195635))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5282893017695979788747793 else (if b < 27 then 7308356301225545374334668 else 6364515285874697408372965)) else (if b < 29 then 6958810437275391769931442 else (if b < 30 then 4738825379998944518359476 else 6318746334808132767960652))) else (if b < 34 then (if b < 32 then 4467519799792263420663559 else (if b < 33 then 6231497270439320230084848 else 6644374217147487962672231)) else (if b < 35 then 5678348869510222672386853 else (if b < 36 then 6367612039140867316807108 else 5411690146743769215011790)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5413132664073704813557718 else (if b < 39 then 5881705490769651388171475 else 6905925859736086282129985)) else (if b < 41 then 4459234361031044897637067 else (if b < 42 then 5381773800578570489080074 else 7165660840777545026925115))) else (if b < 46 then (if b < 44 then 8287022618357503460977616 else (if b < 45 then 6999400074766267005201202 else 7455126966330616350725632)) else (if b < 48 then (if b < 47 then 4041867574275426646661250 else 5929660448396490138371436) else (if b < 49 then 5722888242809502553313552 else 6337820058144672365910564))))))

theorem alpha_row_216 : alphaRow 216 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 216 380000000000000000000000000 alphaValues216
  · intro b
    fin_cases b
    · exact alpha_part_216_0
    · exact alpha_part_216_1
    · exact alpha_part_216_2
    · exact alpha_part_216_3
    · exact alpha_part_216_4
    · exact alpha_part_216_5
    · exact alpha_part_216_6
    · exact alpha_part_216_7
    · exact alpha_part_216_8
    · exact alpha_part_216_9
    · exact alpha_part_216_10
    · exact alpha_part_216_11
    · exact alpha_part_216_12
    · exact alpha_part_216_13
    · exact alpha_part_216_14
    · exact alpha_part_216_15
    · exact alpha_part_216_16
    · exact alpha_part_216_17
    · exact alpha_part_216_18
    · exact alpha_part_216_19
    · exact alpha_part_216_20
    · exact alpha_part_216_21
    · exact alpha_part_216_22
    · exact alpha_part_216_23
    · exact alpha_part_216_24
    · exact alpha_part_216_25
    · exact alpha_part_216_26
    · exact alpha_part_216_27
    · exact alpha_part_216_28
    · exact alpha_part_216_29
    · exact alpha_part_216_30
    · exact alpha_part_216_31
    · exact alpha_part_216_32
    · exact alpha_part_216_33
    · exact alpha_part_216_34
    · exact alpha_part_216_35
    · exact alpha_part_216_36
    · exact alpha_part_216_37
    · exact alpha_part_216_38
    · exact alpha_part_216_39
    · exact alpha_part_216_40
    · exact alpha_part_216_41
    · exact alpha_part_216_42
    · exact alpha_part_216_43
    · exact alpha_part_216_44
    · exact alpha_part_216_45
    · exact alpha_part_216_46
    · exact alpha_part_216_47
    · exact alpha_part_216_48
    · exact alpha_part_216_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
