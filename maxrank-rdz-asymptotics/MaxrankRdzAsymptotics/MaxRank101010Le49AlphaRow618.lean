module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized618 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176525871301734541377466010 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_618 (col : Nat) : specialized618 col = jrNat 618 col := by
  rfl

def alphaSpecial618 (b : Nat) : Nat :=
  sumNat (fun j => (specialized618 (20*b+j) - if 618 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_618 (b : Nat) : alphaPart 618 b = alphaSpecial618 b := by
  unfold alphaPart alphaSpecial618
  simp only [specialized_correct_618]

theorem alpha_part_618_0 : alphaPart 618 0 = 3778768749990347923829945 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_1 : alphaPart 618 1 = 6028634411932508678538953 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_2 : alphaPart 618 2 = 4910661066010943015021328 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_3 : alphaPart 618 3 = 5080324642007888826574578 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_4 : alphaPart 618 4 = 6793238219396051366120770 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_5 : alphaPart 618 5 = 5390479892521994339131209 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_6 : alphaPart 618 6 = 5280853797332534386695015 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_7 : alphaPart 618 7 = 5687237378836193154101209 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_8 : alphaPart 618 8 = 5339104225403406550169256 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_9 : alphaPart 618 9 = 6022384857540703229642548 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_10 : alphaPart 618 10 = 6028369760192757948737394 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_11 : alphaPart 618 11 = 6534590981994611134560917 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_12 : alphaPart 618 12 = 7219806637644226665898194 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_13 : alphaPart 618 13 = 5481177901854244620891426 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_14 : alphaPart 618 14 = 6861654834496352827985382 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_15 : alphaPart 618 15 = 5840835905784247692332068 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_16 : alphaPart 618 16 = 4305322792974111262761904 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_17 : alphaPart 618 17 = 5891142975496802792292344 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_18 : alphaPart 618 18 = 6411841659180072471946102 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_19 : alphaPart 618 19 = 6616534903686093820425305 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_20 : alphaPart 618 20 = 5113973287330998833564482 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_21 : alphaPart 618 21 = 5163182732322817029491985 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_22 : alphaPart 618 22 = 4732685933848442163302687 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_23 : alphaPart 618 23 = 4476751108134585987729293 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_24 : alphaPart 618 24 = 6401131369390849893699582 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_25 : alphaPart 618 25 = 4698892808784482709830576 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_26 : alphaPart 618 26 = 5080552546994842352708093 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_27 : alphaPart 618 27 = 4812879297516312162408671 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_28 : alphaPart 618 28 = 5904490184033853361340837 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_29 : alphaPart 618 29 = 5761989596487617694346916 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_30 : alphaPart 618 30 = 6221237588672106053462512 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_31 : alphaPart 618 31 = 6107282443115661425595107 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_32 : alphaPart 618 32 = 5842342600286215805999499 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_33 : alphaPart 618 33 = 3893782978449540969095214 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_34 : alphaPart 618 34 = 5766682138319514103420781 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_35 : alphaPart 618 35 = 6672700803872423357359629 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_36 : alphaPart 618 36 = 7450614840992192097777414 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_37 : alphaPart 618 37 = 5190204484313586660084678 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_38 : alphaPart 618 38 = 3954892008458446164089590 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_39 : alphaPart 618 39 = 5631088832323055317330091 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_40 : alphaPart 618 40 = 7512387920032474879263234 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_41 : alphaPart 618 41 = 6287061001941292393131747 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_42 : alphaPart 618 42 = 6777248119551445393423858 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_43 : alphaPart 618 43 = 5881950210929644293920306 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_44 : alphaPart 618 44 = 5894420102532781359763201 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_45 : alphaPart 618 45 = 5449530364154107893946645 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_46 : alphaPart 618 46 = 5341376682358244269147736 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_47 : alphaPart 618 47 = 7392016848863494035026688 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_48 : alphaPart 618 48 = 6446337318400574209166858 := by
  rw [alpha_special_eq_618]
  decide +kernel
theorem alpha_part_618_49 : alphaPart 618 49 = 3941324240314034625626020 := by
  rw [alpha_special_eq_618]
  decide +kernel

def alphaValues618 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3778768749990347923829945 else (if b < 2 then 6028634411932508678538953 else 4910661066010943015021328)) else (if b < 4 then 5080324642007888826574578 else (if b < 5 then 6793238219396051366120770 else 5390479892521994339131209))) else (if b < 9 then (if b < 7 then 5280853797332534386695015 else (if b < 8 then 5687237378836193154101209 else 5339104225403406550169256)) else (if b < 10 then 6022384857540703229642548 else (if b < 11 then 6028369760192757948737394 else 6534590981994611134560917)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7219806637644226665898194 else (if b < 14 then 5481177901854244620891426 else 6861654834496352827985382)) else (if b < 16 then 5840835905784247692332068 else (if b < 17 then 4305322792974111262761904 else 5891142975496802792292344))) else (if b < 21 then (if b < 19 then 6411841659180072471946102 else (if b < 20 then 6616534903686093820425305 else 5113973287330998833564482)) else (if b < 23 then (if b < 22 then 5163182732322817029491985 else 4732685933848442163302687) else (if b < 24 then 4476751108134585987729293 else 6401131369390849893699582))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4698892808784482709830576 else (if b < 27 then 5080552546994842352708093 else 4812879297516312162408671)) else (if b < 29 then 5904490184033853361340837 else (if b < 30 then 5761989596487617694346916 else 6221237588672106053462512))) else (if b < 34 then (if b < 32 then 6107282443115661425595107 else (if b < 33 then 5842342600286215805999499 else 3893782978449540969095214)) else (if b < 35 then 5766682138319514103420781 else (if b < 36 then 6672700803872423357359629 else 7450614840992192097777414)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5190204484313586660084678 else (if b < 39 then 3954892008458446164089590 else 5631088832323055317330091)) else (if b < 41 then 7512387920032474879263234 else (if b < 42 then 6287061001941292393131747 else 6777248119551445393423858))) else (if b < 46 then (if b < 44 then 5881950210929644293920306 else (if b < 45 then 5894420102532781359763201 else 5449530364154107893946645)) else (if b < 48 then (if b < 47 then 5341376682358244269147736 else 7392016848863494035026688) else (if b < 49 then 6446337318400574209166858 else 3941324240314034625626020))))))

theorem alpha_row_618 : alphaRow 618 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 618 380000000000000000000000000 alphaValues618
  · intro b
    fin_cases b
    · exact alpha_part_618_0
    · exact alpha_part_618_1
    · exact alpha_part_618_2
    · exact alpha_part_618_3
    · exact alpha_part_618_4
    · exact alpha_part_618_5
    · exact alpha_part_618_6
    · exact alpha_part_618_7
    · exact alpha_part_618_8
    · exact alpha_part_618_9
    · exact alpha_part_618_10
    · exact alpha_part_618_11
    · exact alpha_part_618_12
    · exact alpha_part_618_13
    · exact alpha_part_618_14
    · exact alpha_part_618_15
    · exact alpha_part_618_16
    · exact alpha_part_618_17
    · exact alpha_part_618_18
    · exact alpha_part_618_19
    · exact alpha_part_618_20
    · exact alpha_part_618_21
    · exact alpha_part_618_22
    · exact alpha_part_618_23
    · exact alpha_part_618_24
    · exact alpha_part_618_25
    · exact alpha_part_618_26
    · exact alpha_part_618_27
    · exact alpha_part_618_28
    · exact alpha_part_618_29
    · exact alpha_part_618_30
    · exact alpha_part_618_31
    · exact alpha_part_618_32
    · exact alpha_part_618_33
    · exact alpha_part_618_34
    · exact alpha_part_618_35
    · exact alpha_part_618_36
    · exact alpha_part_618_37
    · exact alpha_part_618_38
    · exact alpha_part_618_39
    · exact alpha_part_618_40
    · exact alpha_part_618_41
    · exact alpha_part_618_42
    · exact alpha_part_618_43
    · exact alpha_part_618_44
    · exact alpha_part_618_45
    · exact alpha_part_618_46
    · exact alpha_part_618_47
    · exact alpha_part_618_48
    · exact alpha_part_618_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
