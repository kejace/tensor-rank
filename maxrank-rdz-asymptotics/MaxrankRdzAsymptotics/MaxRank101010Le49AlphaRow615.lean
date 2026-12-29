module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized615 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176587606426104739122477732 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_615 (col : Nat) : specialized615 col = jrNat 615 col := by
  rfl

def alphaSpecial615 (b : Nat) : Nat :=
  sumNat (fun j => (specialized615 (20*b+j) - if 615 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_615 (b : Nat) : alphaPart 615 b = alphaSpecial615 b := by
  unfold alphaPart alphaSpecial615
  simp only [specialized_correct_615]

theorem alpha_part_615_0 : alphaPart 615 0 = 5688653695041013212649493 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_1 : alphaPart 615 1 = 4084111134959516215284200 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_2 : alphaPart 615 2 = 6973086434809278897210571 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_3 : alphaPart 615 3 = 5397353438764939049830698 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_4 : alphaPart 615 4 = 7023859908736589388078649 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_5 : alphaPart 615 5 = 4444721894075212102823955 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_6 : alphaPart 615 6 = 7455095512376899333054561 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_7 : alphaPart 615 7 = 6481461786321853982061842 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_8 : alphaPart 615 8 = 6963994888542038894447663 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_9 : alphaPart 615 9 = 6589361187151904207189212 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_10 : alphaPart 615 10 = 5601026678362670654931186 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_11 : alphaPart 615 11 = 5025881051250124806212173 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_12 : alphaPart 615 12 = 3910564836001447011567091 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_13 : alphaPart 615 13 = 5814930857415962605127749 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_14 : alphaPart 615 14 = 6818078595810462634922024 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_15 : alphaPart 615 15 = 6964379720552421918361700 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_16 : alphaPart 615 16 = 5836699153328803429365709 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_17 : alphaPart 615 17 = 5314244566025212040463702 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_18 : alphaPart 615 18 = 5109207246730838997597855 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_19 : alphaPart 615 19 = 5964902710792144445997152 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_20 : alphaPart 615 20 = 3771993192005930353220477 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_21 : alphaPart 615 21 = 5742929057608005317530775 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_22 : alphaPart 615 22 = 7216179400183252146596162 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_23 : alphaPart 615 23 = 6030643476365609882482683 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_24 : alphaPart 615 24 = 7421988831095713540461145 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_25 : alphaPart 615 25 = 5806570871023263970316132 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_26 : alphaPart 615 26 = 5075268877398067691574317 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_27 : alphaPart 615 27 = 4624662019923485847036403 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_28 : alphaPart 615 28 = 4071956498767878945136892 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_29 : alphaPart 615 29 = 5958357827888425626468162 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_30 : alphaPart 615 30 = 7329629769943774868861853 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_31 : alphaPart 615 31 = 4873840493530589638794419 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_32 : alphaPart 615 32 = 7515295975607237811999655 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_33 : alphaPart 615 33 = 5005467406584010766151626 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_34 : alphaPart 615 34 = 6078315025833324394726095 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_35 : alphaPart 615 35 = 4922068419516288526209556 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_36 : alphaPart 615 36 = 5876964149621355478856286 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_37 : alphaPart 615 37 = 6640277337343911361080780 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_38 : alphaPart 615 38 = 6402673266514091806768769 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_39 : alphaPart 615 39 = 6977827840359288039741084 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_40 : alphaPart 615 40 = 6023795864708351707821412 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_41 : alphaPart 615 41 = 6480129224017986303740586 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_42 : alphaPart 615 42 = 5488951155617655883825844 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_43 : alphaPart 615 43 = 6380784641753574580270163 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_44 : alphaPart 615 44 = 5150643923208578859042393 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_45 : alphaPart 615 45 = 6030692446094044194151768 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_46 : alphaPart 615 46 = 5668141920258795904615129 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_47 : alphaPart 615 47 = 4453653636115137644296968 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_48 : alphaPart 615 48 = 5169403167823378807305361 := by
  rw [alpha_special_eq_615]
  decide +kernel
theorem alpha_part_615_49 : alphaPart 615 49 = 6335161262709136447850524 := by
  rw [alpha_special_eq_615]
  decide +kernel

def alphaValues615 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5688653695041013212649493 else (if b < 2 then 4084111134959516215284200 else 6973086434809278897210571)) else (if b < 4 then 5397353438764939049830698 else (if b < 5 then 7023859908736589388078649 else 4444721894075212102823955))) else (if b < 9 then (if b < 7 then 7455095512376899333054561 else (if b < 8 then 6481461786321853982061842 else 6963994888542038894447663)) else (if b < 10 then 6589361187151904207189212 else (if b < 11 then 5601026678362670654931186 else 5025881051250124806212173)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3910564836001447011567091 else (if b < 14 then 5814930857415962605127749 else 6818078595810462634922024)) else (if b < 16 then 6964379720552421918361700 else (if b < 17 then 5836699153328803429365709 else 5314244566025212040463702))) else (if b < 21 then (if b < 19 then 5109207246730838997597855 else (if b < 20 then 5964902710792144445997152 else 3771993192005930353220477)) else (if b < 23 then (if b < 22 then 5742929057608005317530775 else 7216179400183252146596162) else (if b < 24 then 6030643476365609882482683 else 7421988831095713540461145))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5806570871023263970316132 else (if b < 27 then 5075268877398067691574317 else 4624662019923485847036403)) else (if b < 29 then 4071956498767878945136892 else (if b < 30 then 5958357827888425626468162 else 7329629769943774868861853))) else (if b < 34 then (if b < 32 then 4873840493530589638794419 else (if b < 33 then 7515295975607237811999655 else 5005467406584010766151626)) else (if b < 35 then 6078315025833324394726095 else (if b < 36 then 4922068419516288526209556 else 5876964149621355478856286)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6640277337343911361080780 else (if b < 39 then 6402673266514091806768769 else 6977827840359288039741084)) else (if b < 41 then 6023795864708351707821412 else (if b < 42 then 6480129224017986303740586 else 5488951155617655883825844))) else (if b < 46 then (if b < 44 then 6380784641753574580270163 else (if b < 45 then 5150643923208578859042393 else 6030692446094044194151768)) else (if b < 48 then (if b < 47 then 5668141920258795904615129 else 4453653636115137644296968) else (if b < 49 then 5169403167823378807305361 else 6335161262709136447850524))))))

theorem alpha_row_615 : alphaRow 615 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 615 380000000000000000000000000 alphaValues615
  · intro b
    fin_cases b
    · exact alpha_part_615_0
    · exact alpha_part_615_1
    · exact alpha_part_615_2
    · exact alpha_part_615_3
    · exact alpha_part_615_4
    · exact alpha_part_615_5
    · exact alpha_part_615_6
    · exact alpha_part_615_7
    · exact alpha_part_615_8
    · exact alpha_part_615_9
    · exact alpha_part_615_10
    · exact alpha_part_615_11
    · exact alpha_part_615_12
    · exact alpha_part_615_13
    · exact alpha_part_615_14
    · exact alpha_part_615_15
    · exact alpha_part_615_16
    · exact alpha_part_615_17
    · exact alpha_part_615_18
    · exact alpha_part_615_19
    · exact alpha_part_615_20
    · exact alpha_part_615_21
    · exact alpha_part_615_22
    · exact alpha_part_615_23
    · exact alpha_part_615_24
    · exact alpha_part_615_25
    · exact alpha_part_615_26
    · exact alpha_part_615_27
    · exact alpha_part_615_28
    · exact alpha_part_615_29
    · exact alpha_part_615_30
    · exact alpha_part_615_31
    · exact alpha_part_615_32
    · exact alpha_part_615_33
    · exact alpha_part_615_34
    · exact alpha_part_615_35
    · exact alpha_part_615_36
    · exact alpha_part_615_37
    · exact alpha_part_615_38
    · exact alpha_part_615_39
    · exact alpha_part_615_40
    · exact alpha_part_615_41
    · exact alpha_part_615_42
    · exact alpha_part_615_43
    · exact alpha_part_615_44
    · exact alpha_part_615_45
    · exact alpha_part_615_46
    · exact alpha_part_615_47
    · exact alpha_part_615_48
    · exact alpha_part_615_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
