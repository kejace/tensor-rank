module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized668 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 174505017542054534851251013 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_668 (col : Nat) : specialized668 col = jrNat 668 col := by
  rfl

def alphaSpecial668 (b : Nat) : Nat :=
  sumNat (fun j => (specialized668 (20*b+j) - if 668 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_668 (b : Nat) : alphaPart 668 b = alphaSpecial668 b := by
  unfold alphaPart alphaSpecial668
  simp only [specialized_correct_668]

theorem alpha_part_668_0 : alphaPart 668 0 = 4744871149258752125102682 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_1 : alphaPart 668 1 = 5953636044155099771533783 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_2 : alphaPart 668 2 = 4229954811242130499608319 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_3 : alphaPart 668 3 = 4461928816413150017314640 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_4 : alphaPart 668 4 = 6841322878487507691783205 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_5 : alphaPart 668 5 = 6333390018536522830497438 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_6 : alphaPart 668 6 = 6159495114255883895411034 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_7 : alphaPart 668 7 = 6504721238940683744800621 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_8 : alphaPart 668 8 = 5848148702072641717383109 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_9 : alphaPart 668 9 = 5318772158466961574055277 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_10 : alphaPart 668 10 = 3757736085691925546306171 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_11 : alphaPart 668 11 = 6620363468947166154092656 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_12 : alphaPart 668 12 = 5489673148120498921355632 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_13 : alphaPart 668 13 = 5178682348117350258602794 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_14 : alphaPart 668 14 = 5417762262209685156189111 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_15 : alphaPart 668 15 = 6984112299226529285481217 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_16 : alphaPart 668 16 = 3612416055890498661357802 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_17 : alphaPart 668 17 = 4233768380861271214466080 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_18 : alphaPart 668 18 = 6854511369605465318296081 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_19 : alphaPart 668 19 = 5777024590056717383168867 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_20 : alphaPart 668 20 = 4687673016929275308182313 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_21 : alphaPart 668 21 = 4809852503405747593451144 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_22 : alphaPart 668 22 = 6238933424381691567139697 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_23 : alphaPart 668 23 = 6430580160007260911271502 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_24 : alphaPart 668 24 = 4907209403575001452279666 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_25 : alphaPart 668 25 = 4068929249009506356318689 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_26 : alphaPart 668 26 = 5427821478386734985149668 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_27 : alphaPart 668 27 = 4209144573308001017257966 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_28 : alphaPart 668 28 = 4351831875439172229735800 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_29 : alphaPart 668 29 = 5968712638029128516260247 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_30 : alphaPart 668 30 = 5789791354735108354443588 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_31 : alphaPart 668 31 = 4925792557033762350771828 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_32 : alphaPart 668 32 = 7675119915813593437037813 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_33 : alphaPart 668 33 = 7149531047873879071420503 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_34 : alphaPart 668 34 = 6760892603851157212907788 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_35 : alphaPart 668 35 = 4604682098520816683132891 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_36 : alphaPart 668 36 = 7202468944707974745100919 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_37 : alphaPart 668 37 = 3929920237233640541597835 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_38 : alphaPart 668 38 = 3813815663932324567691417 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_39 : alphaPart 668 39 = 5507178323294146969817941 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_40 : alphaPart 668 40 = 4866032976779043490169664 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_41 : alphaPart 668 41 = 4057381412204126345651979 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_42 : alphaPart 668 42 = 4279981502818772333521552 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_43 : alphaPart 668 43 = 7243856844213248659721582 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_44 : alphaPart 668 44 = 6913877234542006609015043 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_45 : alphaPart 668 45 = 6422846703274940624898368 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_46 : alphaPart 668 46 = 6231623726604109230149966 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_47 : alphaPart 668 47 = 5372259428920295481279254 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_48 : alphaPart 668 48 = 4980277667838440890763894 := by
  rw [alpha_special_eq_668]
  decide +kernel
theorem alpha_part_668_49 : alphaPart 668 49 = 5450505483650472500905757 := by
  rw [alpha_special_eq_668]
  decide +kernel

def alphaValues668 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4744871149258752125102682 else (if b < 2 then 5953636044155099771533783 else 4229954811242130499608319)) else (if b < 4 then 4461928816413150017314640 else (if b < 5 then 6841322878487507691783205 else 6333390018536522830497438))) else (if b < 9 then (if b < 7 then 6159495114255883895411034 else (if b < 8 then 6504721238940683744800621 else 5848148702072641717383109)) else (if b < 10 then 5318772158466961574055277 else (if b < 11 then 3757736085691925546306171 else 6620363468947166154092656)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5489673148120498921355632 else (if b < 14 then 5178682348117350258602794 else 5417762262209685156189111)) else (if b < 16 then 6984112299226529285481217 else (if b < 17 then 3612416055890498661357802 else 4233768380861271214466080))) else (if b < 21 then (if b < 19 then 6854511369605465318296081 else (if b < 20 then 5777024590056717383168867 else 4687673016929275308182313)) else (if b < 23 then (if b < 22 then 4809852503405747593451144 else 6238933424381691567139697) else (if b < 24 then 6430580160007260911271502 else 4907209403575001452279666))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4068929249009506356318689 else (if b < 27 then 5427821478386734985149668 else 4209144573308001017257966)) else (if b < 29 then 4351831875439172229735800 else (if b < 30 then 5968712638029128516260247 else 5789791354735108354443588))) else (if b < 34 then (if b < 32 then 4925792557033762350771828 else (if b < 33 then 7675119915813593437037813 else 7149531047873879071420503)) else (if b < 35 then 6760892603851157212907788 else (if b < 36 then 4604682098520816683132891 else 7202468944707974745100919)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3929920237233640541597835 else (if b < 39 then 3813815663932324567691417 else 5507178323294146969817941)) else (if b < 41 then 4866032976779043490169664 else (if b < 42 then 4057381412204126345651979 else 4279981502818772333521552))) else (if b < 46 then (if b < 44 then 7243856844213248659721582 else (if b < 45 then 6913877234542006609015043 else 6422846703274940624898368)) else (if b < 48 then (if b < 47 then 6231623726604109230149966 else 5372259428920295481279254) else (if b < 49 then 4980277667838440890763894 else 5450505483650472500905757))))))

theorem alpha_row_668 : alphaRow 668 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 668 380000000000000000000000000 alphaValues668
  · intro b
    fin_cases b
    · exact alpha_part_668_0
    · exact alpha_part_668_1
    · exact alpha_part_668_2
    · exact alpha_part_668_3
    · exact alpha_part_668_4
    · exact alpha_part_668_5
    · exact alpha_part_668_6
    · exact alpha_part_668_7
    · exact alpha_part_668_8
    · exact alpha_part_668_9
    · exact alpha_part_668_10
    · exact alpha_part_668_11
    · exact alpha_part_668_12
    · exact alpha_part_668_13
    · exact alpha_part_668_14
    · exact alpha_part_668_15
    · exact alpha_part_668_16
    · exact alpha_part_668_17
    · exact alpha_part_668_18
    · exact alpha_part_668_19
    · exact alpha_part_668_20
    · exact alpha_part_668_21
    · exact alpha_part_668_22
    · exact alpha_part_668_23
    · exact alpha_part_668_24
    · exact alpha_part_668_25
    · exact alpha_part_668_26
    · exact alpha_part_668_27
    · exact alpha_part_668_28
    · exact alpha_part_668_29
    · exact alpha_part_668_30
    · exact alpha_part_668_31
    · exact alpha_part_668_32
    · exact alpha_part_668_33
    · exact alpha_part_668_34
    · exact alpha_part_668_35
    · exact alpha_part_668_36
    · exact alpha_part_668_37
    · exact alpha_part_668_38
    · exact alpha_part_668_39
    · exact alpha_part_668_40
    · exact alpha_part_668_41
    · exact alpha_part_668_42
    · exact alpha_part_668_43
    · exact alpha_part_668_44
    · exact alpha_part_668_45
    · exact alpha_part_668_46
    · exact alpha_part_668_47
    · exact alpha_part_668_48
    · exact alpha_part_668_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
