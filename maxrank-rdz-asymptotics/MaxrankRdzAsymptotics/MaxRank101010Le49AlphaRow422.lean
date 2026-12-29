module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized422 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r492 col / rDen col % 65536) + 1198760419281907261189261 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r502 col / rDen col % 65536) + 1430178082903675854604636 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r512 col / rDen col % 65536) + 1111767416225206027541536 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r522 col / rDen col % 65536) + 1229117614099025401788051 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r532 col / rDen col % 65536) + 1194725134250906766550276 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r542 col / rDen col % 65536) + 1114943141527446855941533 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r552 col / rDen col % 65536) + 1274249820841200814018972 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r562 col / rDen col % 65536) + 1207761884272601893394671 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r572 col / rDen col % 65536) + 1217209728892520021622544 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r582 col / rDen col % 65536) + 1247399838072707607209038 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r592 col / rDen col % 65536) + 1057338762819082442263696 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r602 col / rDen col % 65536) + 1222085424184801445583808 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r612 col / rDen col % 65536) + 1383220192599421137518135 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r622 col / rDen col % 65536) + 1232769635033069344891576 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r632 col / rDen col % 65536) + 1351774429924708498976176 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r642 col / rDen col % 65536) + 1269890270899055547893470 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r652 col / rDen col % 65536) + 1194452072637431512258644 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r662 col / rDen col % 65536) + 1116288900432732199951306 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r672 col / rDen col % 65536) + 1172221905647706063337156 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r682 col / rDen col % 65536) + 1007820753655803335103376 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r692 col / rDen col % 65536) + 1214636649793841606382608 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r702 col / rDen col % 65536) + 1015526372600458283678356 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r712 col / rDen col % 65536) + 1178692045058973444079154 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r722 col / rDen col % 65536) + 1062259024950795138898010 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r732 col / rDen col % 65536) + 1276252119101422768578239 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r742 col / rDen col % 65536) + 1228873652621806296521707 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r752 col / rDen col % 65536) + 1206728211077835919583296 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r762 col / rDen col % 65536) + 1422046951227109869007909 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r772 col / rDen col % 65536) + 925490923730111285000416 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r782 col / rDen col % 65536) + 1209345531455001747797706 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r792 col / rDen col % 65536) + 1073902918645647741662510 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r802 col / rDen col % 65536) + 1093960211235219587170524 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r812 col / rDen col % 65536) + 1144095998728655990901806 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r822 col / rDen col % 65536) + 1171620041600680873255936 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r832 col / rDen col % 65536) + 1208847396557790005318368 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r842 col / rDen col % 65536) + 1150577334547621107743722 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r852 col / rDen col % 65536) + 1103727541950996511274384 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r862 col / rDen col % 65536) + 1251727630752530852287600 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r872 col / rDen col % 65536) + 1219232667763360186832323 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r882 col / rDen col % 65536) + 1117687096968298474216480 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r892 col / rDen col % 65536) + 1176594289434267030119242 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r902 col / rDen col % 65536) + 1172294052171356621754354 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r912 col / rDen col % 65536) + 1137215290957057437889408 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r922 col / rDen col % 65536) + 1123546141846257806294801 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r932 col / rDen col % 65536) + 1199022026835196436574832 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r942 col / rDen col % 65536) + 1218085650715948140775168 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r952 col / rDen col % 65536) + 1218666836500483871159438 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r962 col / rDen col % 65536) + 1214833300985214260306952 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r972 col / rDen col % 65536) + 1240395595724748527669056 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177532086688088264669122401 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_422 (col : Nat) : specialized422 col = jrNat 422 col := by
  rfl

def alphaSpecial422 (b : Nat) : Nat :=
  sumNat (fun j => (specialized422 (20*b+j) - if 422 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_422 (b : Nat) : alphaPart 422 b = alphaSpecial422 b := by
  unfold alphaPart alphaSpecial422
  simp only [specialized_correct_422]

theorem alpha_part_422_0 : alphaPart 422 0 = 5797828724296980802866582 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_1 : alphaPart 422 1 = 5004300651646952651336936 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_2 : alphaPart 422 2 = 6335195263487107847342279 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_3 : alphaPart 422 3 = 5186005087105804498386622 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_4 : alphaPart 422 4 = 4889096751086874891746468 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_5 : alphaPart 422 5 = 4487669168458424880708766 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_6 : alphaPart 422 6 = 5600620313543924898780761 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_7 : alphaPart 422 7 = 5716281360136794666450764 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_8 : alphaPart 422 8 = 6050646396148870503787423 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_9 : alphaPart 422 9 = 4744130908536955330811819 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_10 : alphaPart 422 10 = 4727274687340275114771461 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_11 : alphaPart 422 11 = 5703245103697328076142920 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_12 : alphaPart 422 12 = 5831815917922708164329916 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_13 : alphaPart 422 13 = 4586203360170005219779240 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_14 : alphaPart 422 14 = 6370446972501253118861257 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_15 : alphaPart 422 15 = 5764423135508571632040758 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_16 : alphaPart 422 16 = 5173034262742059809024811 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_17 : alphaPart 422 17 = 3446093892348569875638986 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_18 : alphaPart 422 18 = 4003538537353040425321889 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_19 : alphaPart 422 19 = 4966201346964809587167907 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_20 : alphaPart 422 20 = 4348155625112908995446497 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_21 : alphaPart 422 21 = 5769171362169707256828820 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_22 : alphaPart 422 22 = 6200977291836125783382686 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_23 : alphaPart 422 23 = 5041286991568203065946852 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_24 : alphaPart 422 24 = 6264671445676937017262601 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_25 : alphaPart 422 25 = 4043762400636754776030236 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_26 : alphaPart 422 26 = 5831148914869775289283592 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_27 : alphaPart 422 27 = 6006465267472806084790760 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_28 : alphaPart 422 28 = 5111202561507993022412215 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_29 : alphaPart 422 29 = 7151202007365739010836212 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_30 : alphaPart 422 30 = 5104837913423071699432121 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_31 : alphaPart 422 31 = 4922842842257270029332952 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_32 : alphaPart 422 32 = 5881291323263882039232463 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_33 : alphaPart 422 33 = 6007604191843103135206086 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_34 : alphaPart 422 34 = 3377433136125317318891782 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_35 : alphaPart 422 35 = 7583312801865996633031134 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_36 : alphaPart 422 36 = 6228477577690839013873739 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_37 : alphaPart 422 37 = 4392639149649152150438632 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_38 : alphaPart 422 38 = 6461857158159638753673773 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_39 : alphaPart 422 39 = 5210383025599847607333409 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_40 : alphaPart 422 40 = 4155483440479755565508543 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_41 : alphaPart 422 41 = 4257891874716769775563025 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_42 : alphaPart 422 42 = 6410093044821194370160668 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_43 : alphaPart 422 43 = 6833567241487088072913667 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_44 : alphaPart 422 44 = 5607107457797650948240081 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_45 : alphaPart 422 45 = 3981613531513018746703087 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_46 : alphaPart 422 46 = 4802171201985282791998147 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_47 : alphaPart 422 47 = 5352656603912973263149030 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_48 : alphaPart 422 48 = 4715005159208135327761983 := by
  rw [alpha_special_eq_422]
  decide +kernel
theorem alpha_part_422_49 : alphaPart 422 49 = 4224081586538829798686998 := by
  rw [alpha_special_eq_422]
  decide +kernel

def alphaValues422 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5797828724296980802866582 else (if b < 2 then 5004300651646952651336936 else 6335195263487107847342279)) else (if b < 4 then 5186005087105804498386622 else (if b < 5 then 4889096751086874891746468 else 4487669168458424880708766))) else (if b < 9 then (if b < 7 then 5600620313543924898780761 else (if b < 8 then 5716281360136794666450764 else 6050646396148870503787423)) else (if b < 10 then 4744130908536955330811819 else (if b < 11 then 4727274687340275114771461 else 5703245103697328076142920)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5831815917922708164329916 else (if b < 14 then 4586203360170005219779240 else 6370446972501253118861257)) else (if b < 16 then 5764423135508571632040758 else (if b < 17 then 5173034262742059809024811 else 3446093892348569875638986))) else (if b < 21 then (if b < 19 then 4003538537353040425321889 else (if b < 20 then 4966201346964809587167907 else 4348155625112908995446497)) else (if b < 23 then (if b < 22 then 5769171362169707256828820 else 6200977291836125783382686) else (if b < 24 then 5041286991568203065946852 else 6264671445676937017262601))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4043762400636754776030236 else (if b < 27 then 5831148914869775289283592 else 6006465267472806084790760)) else (if b < 29 then 5111202561507993022412215 else (if b < 30 then 7151202007365739010836212 else 5104837913423071699432121))) else (if b < 34 then (if b < 32 then 4922842842257270029332952 else (if b < 33 then 5881291323263882039232463 else 6007604191843103135206086)) else (if b < 35 then 3377433136125317318891782 else (if b < 36 then 7583312801865996633031134 else 6228477577690839013873739)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4392639149649152150438632 else (if b < 39 then 6461857158159638753673773 else 5210383025599847607333409)) else (if b < 41 then 4155483440479755565508543 else (if b < 42 then 4257891874716769775563025 else 6410093044821194370160668))) else (if b < 46 then (if b < 44 then 6833567241487088072913667 else (if b < 45 then 5607107457797650948240081 else 3981613531513018746703087)) else (if b < 48 then (if b < 47 then 4802171201985282791998147 else 5352656603912973263149030) else (if b < 49 then 4715005159208135327761983 else 4224081586538829798686998))))))

theorem alpha_row_422 : alphaRow 422 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 422 380000000000000000000000000 alphaValues422
  · intro b
    fin_cases b
    · exact alpha_part_422_0
    · exact alpha_part_422_1
    · exact alpha_part_422_2
    · exact alpha_part_422_3
    · exact alpha_part_422_4
    · exact alpha_part_422_5
    · exact alpha_part_422_6
    · exact alpha_part_422_7
    · exact alpha_part_422_8
    · exact alpha_part_422_9
    · exact alpha_part_422_10
    · exact alpha_part_422_11
    · exact alpha_part_422_12
    · exact alpha_part_422_13
    · exact alpha_part_422_14
    · exact alpha_part_422_15
    · exact alpha_part_422_16
    · exact alpha_part_422_17
    · exact alpha_part_422_18
    · exact alpha_part_422_19
    · exact alpha_part_422_20
    · exact alpha_part_422_21
    · exact alpha_part_422_22
    · exact alpha_part_422_23
    · exact alpha_part_422_24
    · exact alpha_part_422_25
    · exact alpha_part_422_26
    · exact alpha_part_422_27
    · exact alpha_part_422_28
    · exact alpha_part_422_29
    · exact alpha_part_422_30
    · exact alpha_part_422_31
    · exact alpha_part_422_32
    · exact alpha_part_422_33
    · exact alpha_part_422_34
    · exact alpha_part_422_35
    · exact alpha_part_422_36
    · exact alpha_part_422_37
    · exact alpha_part_422_38
    · exact alpha_part_422_39
    · exact alpha_part_422_40
    · exact alpha_part_422_41
    · exact alpha_part_422_42
    · exact alpha_part_422_43
    · exact alpha_part_422_44
    · exact alpha_part_422_45
    · exact alpha_part_422_46
    · exact alpha_part_422_47
    · exact alpha_part_422_48
    · exact alpha_part_422_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
