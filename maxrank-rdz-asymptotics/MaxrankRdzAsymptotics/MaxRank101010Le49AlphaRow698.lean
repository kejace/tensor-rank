module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized698 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r499 col / rDen col % 65536) + 1481513395679091381631714 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r509 col / rDen col % 65536) + 1109198275934841049860320 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r519 col / rDen col % 65536) + 1183113926158540764589114 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r529 col / rDen col % 65536) + 1123031300199152638136224 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r539 col / rDen col % 65536) + 1143656203954285636815436 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r549 col / rDen col % 65536) + 1231788660034926653590598 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r559 col / rDen col % 65536) + 1120142359558872127142999 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r569 col / rDen col % 65536) + 1188405104812911460203010 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r579 col / rDen col % 65536) + 1022857654018769056901986 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r589 col / rDen col % 65536) + 1236687140124362829902299 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r599 col / rDen col % 65536) + 1259322266074163846155976 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r609 col / rDen col % 65536) + 1237853926875454596940124 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r619 col / rDen col % 65536) + 1164386199159206642491646 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r629 col / rDen col % 65536) + 1491921837522808293899748 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r639 col / rDen col % 65536) + 1155492885519971267448365 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r649 col / rDen col % 65536) + 1167887301184844267600631 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r659 col / rDen col % 65536) + 1203283640765054370680752 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r669 col / rDen col % 65536) + 1247377747742457172122920 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r679 col / rDen col % 65536) + 1204166359793364735820276 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r689 col / rDen col % 65536) + 1192401716202375356856256 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r699 col / rDen col % 65536) + 1162564037028713472340639 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r709 col / rDen col % 65536) + 1211473604794206200787900 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r719 col / rDen col % 65536) + 1207808980761214299191952 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r729 col / rDen col % 65536) + 1255228075603353850935145 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r739 col / rDen col % 65536) + 1211366304938641374405628 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r749 col / rDen col % 65536) + 1396163840301560651932726 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r759 col / rDen col % 65536) + 1202227744650362405029369 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r769 col / rDen col % 65536) + 1216261418094788545449076 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r779 col / rDen col % 65536) + 1238061949720118504948839 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r789 col / rDen col % 65536) + 1232593692012953576355117 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r799 col / rDen col % 65536) + 1191140504691149324246436 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r809 col / rDen col % 65536) + 1239373750811407203614917 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r819 col / rDen col % 65536) + 1216303920551274677765680 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r829 col / rDen col % 65536) + 1097418398821207829348126 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r839 col / rDen col % 65536) + 1168365945344404137556081 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r849 col / rDen col % 65536) + 1256690446413658527299776 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r859 col / rDen col % 65536) + 1353727725269172715253728 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r869 col / rDen col % 65536) + 1183087734820766632973956 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r879 col / rDen col % 65536) + 1195059664283629870606864 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r889 col / rDen col % 65536) + 1185080424728607987016162 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r899 col / rDen col % 65536) + 1231339580756754801396628 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r909 col / rDen col % 65536) + 1206854773702686831370585 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r919 col / rDen col % 65536) + 1211104747100319402752788 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r929 col / rDen col % 65536) + 1256211732007788859922056 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r939 col / rDen col % 65536) + 1314502701054513475554612 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r949 col / rDen col % 65536) + 1230304492664836481762321 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r959 col / rDen col % 65536) + 1215753903998270832467736 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r969 col / rDen col % 65536) + 894395143021049752742847 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r979 col / rDen col % 65536) + 1224215075387684666168672 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176640762779916594141477752 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_698 (col : Nat) : specialized698 col = jrNat 698 col := by
  rfl

def alphaSpecial698 (b : Nat) : Nat :=
  sumNat (fun j => (specialized698 (20*b+j) - if 698 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_698 (b : Nat) : alphaPart 698 b = alphaSpecial698 b := by
  unfold alphaPart alphaSpecial698
  simp only [specialized_correct_698]

theorem alpha_part_698_0 : alphaPart 698 0 = 4658587198970550947572340 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_1 : alphaPart 698 1 = 4769649128426177458366903 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_2 : alphaPart 698 2 = 4438534811256256124814938 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_3 : alphaPart 698 3 = 6767659056238811246425013 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_4 : alphaPart 698 4 = 5088059027127104564991965 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_5 : alphaPart 698 5 = 4256089366879675092718595 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_6 : alphaPart 698 6 = 5963841433980376780588357 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_7 : alphaPart 698 7 = 6573918124746188931533982 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_8 : alphaPart 698 8 = 4765425552089433497058371 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_9 : alphaPart 698 9 = 4305754966144730365407704 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_10 : alphaPart 698 10 = 4162470692985360923423024 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_11 : alphaPart 698 11 = 5550725529376437563412923 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_12 : alphaPart 698 12 = 5865243628215632017054125 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_13 : alphaPart 698 13 = 4973561647361440578091885 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_14 : alphaPart 698 14 = 3653247186147306692757767 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_15 : alphaPart 698 15 = 4208035710786082281822235 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_16 : alphaPart 698 16 = 5593772685671502495616227 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_17 : alphaPart 698 17 = 4901574997067210951132116 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_18 : alphaPart 698 18 = 5705180347440228667249577 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_19 : alphaPart 698 19 = 4989490445707596284057151 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_20 : alphaPart 698 20 = 4594227569604764867112655 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_21 : alphaPart 698 21 = 8319035775779693042788167 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_22 : alphaPart 698 22 = 6484108933871112161164873 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_23 : alphaPart 698 23 = 5562743728494157405939514 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_24 : alphaPart 698 24 = 4649674943699734395835171 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_25 : alphaPart 698 25 = 3615975289203473340473328 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_26 : alphaPart 698 26 = 6071772696083559775323951 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_27 : alphaPart 698 27 = 4651215838161705776894441 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_28 : alphaPart 698 28 = 6821571166833693051102248 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_29 : alphaPart 698 29 = 5210758574968716175386714 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_30 : alphaPart 698 30 = 4913999129906042406541091 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_31 : alphaPart 698 31 = 5274741374140865753543025 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_32 : alphaPart 698 32 = 5152967927829125598341576 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_33 : alphaPart 698 33 = 5110850562255925261304024 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_34 : alphaPart 698 34 = 6621453633599245098094292 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_35 : alphaPart 698 35 = 4873973484901648561617521 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_36 : alphaPart 698 36 = 5137721161348169460753799 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_37 : alphaPart 698 37 = 6420782515177603956792589 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_38 : alphaPart 698 38 = 5379816783469210590058427 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_39 : alphaPart 698 39 = 5800890867217135677326414 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_40 : alphaPart 698 40 = 6295750119436235748261290 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_41 : alphaPart 698 41 = 4397011817453118687542383 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_42 : alphaPart 698 42 = 5332314567436902630884052 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_43 : alphaPart 698 43 = 6658176061913588470250633 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_44 : alphaPart 698 44 = 5210572325061612944402519 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_45 : alphaPart 698 45 = 4896886866687106104843845 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_46 : alphaPart 698 46 = 5223824105727039122322734 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_47 : alphaPart 698 47 = 5687424533430456229382580 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_48 : alphaPart 698 48 = 4611897358571993826315371 := by
  rw [alpha_special_eq_698]
  decide +kernel
theorem alpha_part_698_49 : alphaPart 698 49 = 4073210577725947653547216 := by
  rw [alpha_special_eq_698]
  decide +kernel

def alphaValues698 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4658587198970550947572340 else (if b < 2 then 4769649128426177458366903 else 4438534811256256124814938)) else (if b < 4 then 6767659056238811246425013 else (if b < 5 then 5088059027127104564991965 else 4256089366879675092718595))) else (if b < 9 then (if b < 7 then 5963841433980376780588357 else (if b < 8 then 6573918124746188931533982 else 4765425552089433497058371)) else (if b < 10 then 4305754966144730365407704 else (if b < 11 then 4162470692985360923423024 else 5550725529376437563412923)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5865243628215632017054125 else (if b < 14 then 4973561647361440578091885 else 3653247186147306692757767)) else (if b < 16 then 4208035710786082281822235 else (if b < 17 then 5593772685671502495616227 else 4901574997067210951132116))) else (if b < 21 then (if b < 19 then 5705180347440228667249577 else (if b < 20 then 4989490445707596284057151 else 4594227569604764867112655)) else (if b < 23 then (if b < 22 then 8319035775779693042788167 else 6484108933871112161164873) else (if b < 24 then 5562743728494157405939514 else 4649674943699734395835171))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3615975289203473340473328 else (if b < 27 then 6071772696083559775323951 else 4651215838161705776894441)) else (if b < 29 then 6821571166833693051102248 else (if b < 30 then 5210758574968716175386714 else 4913999129906042406541091))) else (if b < 34 then (if b < 32 then 5274741374140865753543025 else (if b < 33 then 5152967927829125598341576 else 5110850562255925261304024)) else (if b < 35 then 6621453633599245098094292 else (if b < 36 then 4873973484901648561617521 else 5137721161348169460753799)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6420782515177603956792589 else (if b < 39 then 5379816783469210590058427 else 5800890867217135677326414)) else (if b < 41 then 6295750119436235748261290 else (if b < 42 then 4397011817453118687542383 else 5332314567436902630884052))) else (if b < 46 then (if b < 44 then 6658176061913588470250633 else (if b < 45 then 5210572325061612944402519 else 4896886866687106104843845)) else (if b < 48 then (if b < 47 then 5223824105727039122322734 else 5687424533430456229382580) else (if b < 49 then 4611897358571993826315371 else 4073210577725947653547216))))))

theorem alpha_row_698 : alphaRow 698 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 698 380000000000000000000000000 alphaValues698
  · intro b
    fin_cases b
    · exact alpha_part_698_0
    · exact alpha_part_698_1
    · exact alpha_part_698_2
    · exact alpha_part_698_3
    · exact alpha_part_698_4
    · exact alpha_part_698_5
    · exact alpha_part_698_6
    · exact alpha_part_698_7
    · exact alpha_part_698_8
    · exact alpha_part_698_9
    · exact alpha_part_698_10
    · exact alpha_part_698_11
    · exact alpha_part_698_12
    · exact alpha_part_698_13
    · exact alpha_part_698_14
    · exact alpha_part_698_15
    · exact alpha_part_698_16
    · exact alpha_part_698_17
    · exact alpha_part_698_18
    · exact alpha_part_698_19
    · exact alpha_part_698_20
    · exact alpha_part_698_21
    · exact alpha_part_698_22
    · exact alpha_part_698_23
    · exact alpha_part_698_24
    · exact alpha_part_698_25
    · exact alpha_part_698_26
    · exact alpha_part_698_27
    · exact alpha_part_698_28
    · exact alpha_part_698_29
    · exact alpha_part_698_30
    · exact alpha_part_698_31
    · exact alpha_part_698_32
    · exact alpha_part_698_33
    · exact alpha_part_698_34
    · exact alpha_part_698_35
    · exact alpha_part_698_36
    · exact alpha_part_698_37
    · exact alpha_part_698_38
    · exact alpha_part_698_39
    · exact alpha_part_698_40
    · exact alpha_part_698_41
    · exact alpha_part_698_42
    · exact alpha_part_698_43
    · exact alpha_part_698_44
    · exact alpha_part_698_45
    · exact alpha_part_698_46
    · exact alpha_part_698_47
    · exact alpha_part_698_48
    · exact alpha_part_698_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
