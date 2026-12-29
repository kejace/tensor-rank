module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized685 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179025043487930913967504782 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_685 (col : Nat) : specialized685 col = jrNat 685 col := by
  rfl

def alphaSpecial685 (b : Nat) : Nat :=
  sumNat (fun j => (specialized685 (20*b+j) - if 685 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_685 (b : Nat) : alphaPart 685 b = alphaSpecial685 b := by
  unfold alphaPart alphaSpecial685
  simp only [specialized_correct_685]

theorem alpha_part_685_0 : alphaPart 685 0 = 5894682453535583277391113 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_1 : alphaPart 685 1 = 4113818894685939345359024 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_2 : alphaPart 685 2 = 7227820765366490878392859 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_3 : alphaPart 685 3 = 8130960939053451617816679 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_4 : alphaPart 685 4 = 7317692906021937284655638 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_5 : alphaPart 685 5 = 5340157348786401029170494 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_6 : alphaPart 685 6 = 6274971867534295538464774 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_7 : alphaPart 685 7 = 6522657369119185777215073 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_8 : alphaPart 685 8 = 6358064830164533289100308 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_9 : alphaPart 685 9 = 5917586715260463139056858 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_10 : alphaPart 685 10 = 6390651780182979599659912 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_11 : alphaPart 685 11 = 4539812398362166162381009 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_12 : alphaPart 685 12 = 4955455974101829094810604 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_13 : alphaPart 685 13 = 5077841498623773519521167 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_14 : alphaPart 685 14 = 4427939349643436650914051 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_15 : alphaPart 685 15 = 5020812119226681981454147 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_16 : alphaPart 685 16 = 6571052018776224325312699 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_17 : alphaPart 685 17 = 5802275603162574459638885 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_18 : alphaPart 685 18 = 5897541105198647760264638 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_19 : alphaPart 685 19 = 5675269938703250400726557 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_20 : alphaPart 685 20 = 6012099879466288932837768 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_21 : alphaPart 685 21 = 6194546193246036749791107 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_22 : alphaPart 685 22 = 6158825712919202830299721 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_23 : alphaPart 685 23 = 6279927975720285207847741 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_24 : alphaPart 685 24 = 6083248915178139063594596 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_25 : alphaPart 685 25 = 4947428919888617964120105 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_26 : alphaPart 685 26 = 5691671885569502128268037 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_27 : alphaPart 685 27 = 6473094986223279072829891 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_28 : alphaPart 685 28 = 5728580564358491780247812 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_29 : alphaPart 685 29 = 6844588538677995152122434 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_30 : alphaPart 685 30 = 4245938265700222600015878 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_31 : alphaPart 685 31 = 4819840781274604842786924 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_32 : alphaPart 685 32 = 5271823614298277149011544 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_33 : alphaPart 685 33 = 5732197377433863720359500 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_34 : alphaPart 685 34 = 5449402300358497910737247 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_35 : alphaPart 685 35 = 5184578749986784789854260 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_36 : alphaPart 685 36 = 4762941611844015791917876 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_37 : alphaPart 685 37 = 4798264774306614013959367 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_38 : alphaPart 685 38 = 5103419074134649639612749 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_39 : alphaPart 685 39 = 5670079345765670906785446 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_40 : alphaPart 685 40 = 6559455361478747555614034 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_41 : alphaPart 685 41 = 7632361294759614294683526 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_42 : alphaPart 685 42 = 6432604186420803373165389 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_43 : alphaPart 685 43 = 5700506162080736773758317 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_44 : alphaPart 685 44 = 4059720178818447681704649 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_45 : alphaPart 685 45 = 5967000176087300813469492 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_46 : alphaPart 685 46 = 5374211507445836861793597 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_47 : alphaPart 685 47 = 6124180948838158793899518 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_48 : alphaPart 685 48 = 4180207921064080798113429 := by
  rw [alpha_special_eq_685]
  decide +kernel
theorem alpha_part_685_49 : alphaPart 685 49 = 6212405204251872406016860 := by
  rw [alpha_special_eq_685]
  decide +kernel

def alphaValues685 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5894682453535583277391113 else (if b < 2 then 4113818894685939345359024 else 7227820765366490878392859)) else (if b < 4 then 8130960939053451617816679 else (if b < 5 then 7317692906021937284655638 else 5340157348786401029170494))) else (if b < 9 then (if b < 7 then 6274971867534295538464774 else (if b < 8 then 6522657369119185777215073 else 6358064830164533289100308)) else (if b < 10 then 5917586715260463139056858 else (if b < 11 then 6390651780182979599659912 else 4539812398362166162381009)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4955455974101829094810604 else (if b < 14 then 5077841498623773519521167 else 4427939349643436650914051)) else (if b < 16 then 5020812119226681981454147 else (if b < 17 then 6571052018776224325312699 else 5802275603162574459638885))) else (if b < 21 then (if b < 19 then 5897541105198647760264638 else (if b < 20 then 5675269938703250400726557 else 6012099879466288932837768)) else (if b < 23 then (if b < 22 then 6194546193246036749791107 else 6158825712919202830299721) else (if b < 24 then 6279927975720285207847741 else 6083248915178139063594596))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4947428919888617964120105 else (if b < 27 then 5691671885569502128268037 else 6473094986223279072829891)) else (if b < 29 then 5728580564358491780247812 else (if b < 30 then 6844588538677995152122434 else 4245938265700222600015878))) else (if b < 34 then (if b < 32 then 4819840781274604842786924 else (if b < 33 then 5271823614298277149011544 else 5732197377433863720359500)) else (if b < 35 then 5449402300358497910737247 else (if b < 36 then 5184578749986784789854260 else 4762941611844015791917876)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4798264774306614013959367 else (if b < 39 then 5103419074134649639612749 else 5670079345765670906785446)) else (if b < 41 then 6559455361478747555614034 else (if b < 42 then 7632361294759614294683526 else 6432604186420803373165389))) else (if b < 46 then (if b < 44 then 5700506162080736773758317 else (if b < 45 then 4059720178818447681704649 else 5967000176087300813469492)) else (if b < 48 then (if b < 47 then 5374211507445836861793597 else 6124180948838158793899518) else (if b < 49 then 4180207921064080798113429 else 6212405204251872406016860))))))

theorem alpha_row_685 : alphaRow 685 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 685 380000000000000000000000000 alphaValues685
  · intro b
    fin_cases b
    · exact alpha_part_685_0
    · exact alpha_part_685_1
    · exact alpha_part_685_2
    · exact alpha_part_685_3
    · exact alpha_part_685_4
    · exact alpha_part_685_5
    · exact alpha_part_685_6
    · exact alpha_part_685_7
    · exact alpha_part_685_8
    · exact alpha_part_685_9
    · exact alpha_part_685_10
    · exact alpha_part_685_11
    · exact alpha_part_685_12
    · exact alpha_part_685_13
    · exact alpha_part_685_14
    · exact alpha_part_685_15
    · exact alpha_part_685_16
    · exact alpha_part_685_17
    · exact alpha_part_685_18
    · exact alpha_part_685_19
    · exact alpha_part_685_20
    · exact alpha_part_685_21
    · exact alpha_part_685_22
    · exact alpha_part_685_23
    · exact alpha_part_685_24
    · exact alpha_part_685_25
    · exact alpha_part_685_26
    · exact alpha_part_685_27
    · exact alpha_part_685_28
    · exact alpha_part_685_29
    · exact alpha_part_685_30
    · exact alpha_part_685_31
    · exact alpha_part_685_32
    · exact alpha_part_685_33
    · exact alpha_part_685_34
    · exact alpha_part_685_35
    · exact alpha_part_685_36
    · exact alpha_part_685_37
    · exact alpha_part_685_38
    · exact alpha_part_685_39
    · exact alpha_part_685_40
    · exact alpha_part_685_41
    · exact alpha_part_685_42
    · exact alpha_part_685_43
    · exact alpha_part_685_44
    · exact alpha_part_685_45
    · exact alpha_part_685_46
    · exact alpha_part_685_47
    · exact alpha_part_685_48
    · exact alpha_part_685_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
