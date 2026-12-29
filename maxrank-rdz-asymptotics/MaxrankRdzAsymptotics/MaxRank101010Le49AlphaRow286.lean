module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized286 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178931892554708469002610731 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_286 (col : Nat) : specialized286 col = jrNat 286 col := by
  rfl

def alphaSpecial286 (b : Nat) : Nat :=
  sumNat (fun j => (specialized286 (20*b+j) - if 286 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_286 (b : Nat) : alphaPart 286 b = alphaSpecial286 b := by
  unfold alphaPart alphaSpecial286
  simp only [specialized_correct_286]

theorem alpha_part_286_0 : alphaPart 286 0 = 6284910942657487806564580 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_1 : alphaPart 286 1 = 6557871378067193802867294 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_2 : alphaPart 286 2 = 8201984923631071891453937 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_3 : alphaPart 286 3 = 5103088751809676235023834 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_4 : alphaPart 286 4 = 7145648177786758354885730 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_5 : alphaPart 286 5 = 5493901122119741425438881 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_6 : alphaPart 286 6 = 4944817331860522677428627 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_7 : alphaPart 286 7 = 5352320936598173048380409 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_8 : alphaPart 286 8 = 6337996039673814921601509 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_9 : alphaPart 286 9 = 6536225486068519519207861 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_10 : alphaPart 286 10 = 7359381428204499487262744 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_11 : alphaPart 286 11 = 4147775918205299568231195 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_12 : alphaPart 286 12 = 4985964951183509203968430 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_13 : alphaPart 286 13 = 6889458939824038729905511 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_14 : alphaPart 286 14 = 6689059415142472081202318 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_15 : alphaPart 286 15 = 5330605294499706203432397 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_16 : alphaPart 286 16 = 5764691286780972891227704 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_17 : alphaPart 286 17 = 5030687312131944297996114 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_18 : alphaPart 286 18 = 6720600133400001589414740 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_19 : alphaPart 286 19 = 7309740442552580476614351 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_20 : alphaPart 286 20 = 6883460648646045686828663 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_21 : alphaPart 286 21 = 7444202470900415258585630 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_22 : alphaPart 286 22 = 6681246835018175722185730 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_23 : alphaPart 286 23 = 6756003339523180799950102 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_24 : alphaPart 286 24 = 5984599079300456805018152 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_25 : alphaPart 286 25 = 5847145911868961778905628 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_26 : alphaPart 286 26 = 5715648435204517557174834 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_27 : alphaPart 286 27 = 6839209832533188107863205 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_28 : alphaPart 286 28 = 5955549493874695415125136 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_29 : alphaPart 286 29 = 6496968602991601456000762 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_30 : alphaPart 286 30 = 8670825915286981517484166 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_31 : alphaPart 286 31 = 7397202180845139663636790 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_32 : alphaPart 286 32 = 6542737054468769570455666 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_33 : alphaPart 286 33 = 4977020836429562985399635 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_34 : alphaPart 286 34 = 8302295699693968308747958 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_35 : alphaPart 286 35 = 5456209961699038677137069 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_36 : alphaPart 286 36 = 5500472686255923121168749 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_37 : alphaPart 286 37 = 5822286909130111351086266 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_38 : alphaPart 286 38 = 7106049391139645200518776 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_39 : alphaPart 286 39 = 7503167554465114181874289 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_40 : alphaPart 286 40 = 5946386410184685369773350 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_41 : alphaPart 286 41 = 6881378562466858058065300 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_42 : alphaPart 286 42 = 7303081304947751095750313 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_43 : alphaPart 286 43 = 6616646800942611377912861 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_44 : alphaPart 286 44 = 9109307969849616403780618 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_45 : alphaPart 286 45 = 5633746549374680809221249 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_46 : alphaPart 286 46 = 6904488245065747736734218 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_47 : alphaPart 286 47 = 8355946382508692495752069 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_48 : alphaPart 286 48 = 6235459381252046179342438 := by
  rw [alpha_special_eq_286]
  decide +kernel
theorem alpha_part_286_49 : alphaPart 286 49 = 6210097770166376813775696 := by
  rw [alpha_special_eq_286]
  decide +kernel

def alphaValues286 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6284910942657487806564580 else (if b < 2 then 6557871378067193802867294 else 8201984923631071891453937)) else (if b < 4 then 5103088751809676235023834 else (if b < 5 then 7145648177786758354885730 else 5493901122119741425438881))) else (if b < 9 then (if b < 7 then 4944817331860522677428627 else (if b < 8 then 5352320936598173048380409 else 6337996039673814921601509)) else (if b < 10 then 6536225486068519519207861 else (if b < 11 then 7359381428204499487262744 else 4147775918205299568231195)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4985964951183509203968430 else (if b < 14 then 6889458939824038729905511 else 6689059415142472081202318)) else (if b < 16 then 5330605294499706203432397 else (if b < 17 then 5764691286780972891227704 else 5030687312131944297996114))) else (if b < 21 then (if b < 19 then 6720600133400001589414740 else (if b < 20 then 7309740442552580476614351 else 6883460648646045686828663)) else (if b < 23 then (if b < 22 then 7444202470900415258585630 else 6681246835018175722185730) else (if b < 24 then 6756003339523180799950102 else 5984599079300456805018152))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5847145911868961778905628 else (if b < 27 then 5715648435204517557174834 else 6839209832533188107863205)) else (if b < 29 then 5955549493874695415125136 else (if b < 30 then 6496968602991601456000762 else 8670825915286981517484166))) else (if b < 34 then (if b < 32 then 7397202180845139663636790 else (if b < 33 then 6542737054468769570455666 else 4977020836429562985399635)) else (if b < 35 then 8302295699693968308747958 else (if b < 36 then 5456209961699038677137069 else 5500472686255923121168749)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5822286909130111351086266 else (if b < 39 then 7106049391139645200518776 else 7503167554465114181874289)) else (if b < 41 then 5946386410184685369773350 else (if b < 42 then 6881378562466858058065300 else 7303081304947751095750313))) else (if b < 46 then (if b < 44 then 6616646800942611377912861 else (if b < 45 then 9109307969849616403780618 else 5633746549374680809221249)) else (if b < 48 then (if b < 47 then 6904488245065747736734218 else 8355946382508692495752069) else (if b < 49 then 6235459381252046179342438 else 6210097770166376813775696))))))

theorem alpha_row_286 : alphaRow 286 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 286 380000000000000000000000000 alphaValues286
  · intro b
    fin_cases b
    · exact alpha_part_286_0
    · exact alpha_part_286_1
    · exact alpha_part_286_2
    · exact alpha_part_286_3
    · exact alpha_part_286_4
    · exact alpha_part_286_5
    · exact alpha_part_286_6
    · exact alpha_part_286_7
    · exact alpha_part_286_8
    · exact alpha_part_286_9
    · exact alpha_part_286_10
    · exact alpha_part_286_11
    · exact alpha_part_286_12
    · exact alpha_part_286_13
    · exact alpha_part_286_14
    · exact alpha_part_286_15
    · exact alpha_part_286_16
    · exact alpha_part_286_17
    · exact alpha_part_286_18
    · exact alpha_part_286_19
    · exact alpha_part_286_20
    · exact alpha_part_286_21
    · exact alpha_part_286_22
    · exact alpha_part_286_23
    · exact alpha_part_286_24
    · exact alpha_part_286_25
    · exact alpha_part_286_26
    · exact alpha_part_286_27
    · exact alpha_part_286_28
    · exact alpha_part_286_29
    · exact alpha_part_286_30
    · exact alpha_part_286_31
    · exact alpha_part_286_32
    · exact alpha_part_286_33
    · exact alpha_part_286_34
    · exact alpha_part_286_35
    · exact alpha_part_286_36
    · exact alpha_part_286_37
    · exact alpha_part_286_38
    · exact alpha_part_286_39
    · exact alpha_part_286_40
    · exact alpha_part_286_41
    · exact alpha_part_286_42
    · exact alpha_part_286_43
    · exact alpha_part_286_44
    · exact alpha_part_286_45
    · exact alpha_part_286_46
    · exact alpha_part_286_47
    · exact alpha_part_286_48
    · exact alpha_part_286_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
