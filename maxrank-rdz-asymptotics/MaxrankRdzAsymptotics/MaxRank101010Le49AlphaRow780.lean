module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized780 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177036320983521866137314442 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_780 (col : Nat) : specialized780 col = jrNat 780 col := by
  rfl

def alphaSpecial780 (b : Nat) : Nat :=
  sumNat (fun j => (specialized780 (20*b+j) - if 780 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_780 (b : Nat) : alphaPart 780 b = alphaSpecial780 b := by
  unfold alphaPart alphaSpecial780
  simp only [specialized_correct_780]

theorem alpha_part_780_0 : alphaPart 780 0 = 5474586495235932978424412 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_1 : alphaPart 780 1 = 6544502863671168144062967 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_2 : alphaPart 780 2 = 4115294041107433028691902 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_3 : alphaPart 780 3 = 6401727330446752493534681 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_4 : alphaPart 780 4 = 5417806064332375097061189 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_5 : alphaPart 780 5 = 5952604587252674307364056 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_6 : alphaPart 780 6 = 5473009991381142175643140 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_7 : alphaPart 780 7 = 5588759701788632073756649 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_8 : alphaPart 780 8 = 6612196014832605682125643 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_9 : alphaPart 780 9 = 7190851160159886305973287 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_10 : alphaPart 780 10 = 5130809993337693028949866 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_11 : alphaPart 780 11 = 6016657989095677022838705 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_12 : alphaPart 780 12 = 4701142777421888868436282 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_13 : alphaPart 780 13 = 6167595767379467868958091 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_14 : alphaPart 780 14 = 4349433442442395361770657 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_15 : alphaPart 780 15 = 5172715262532794681464696 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_16 : alphaPart 780 16 = 4464819168500082890528390 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_17 : alphaPart 780 17 = 6880255553003509323781570 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_18 : alphaPart 780 18 = 4179284840543368665777339 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_19 : alphaPart 780 19 = 5023209293573135832754754 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_20 : alphaPart 780 20 = 7989486498773816873836218 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_21 : alphaPart 780 21 = 5854989263308663325575360 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_22 : alphaPart 780 22 = 5858801464491553208986122 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_23 : alphaPart 780 23 = 5932895773746946369668889 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_24 : alphaPart 780 24 = 5260608561926956346624978 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_25 : alphaPart 780 25 = 6433771169775676556020320 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_26 : alphaPart 780 26 = 5012635184800651157289453 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_27 : alphaPart 780 27 = 4597101974147432529013646 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_28 : alphaPart 780 28 = 7233323730887782733018142 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_29 : alphaPart 780 29 = 7447620267316448476921477 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_30 : alphaPart 780 30 = 5917781361797496051556774 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_31 : alphaPart 780 31 = 3696157374841815063286034 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_32 : alphaPart 780 32 = 6190940901090266604832405 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_33 : alphaPart 780 33 = 5249003346504021954656094 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_34 : alphaPart 780 34 = 6666063163209082686215035 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_35 : alphaPart 780 35 = 5623111970761617397369386 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_36 : alphaPart 780 36 = 5461843304893300102785299 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_37 : alphaPart 780 37 = 8147694662663199538031310 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_38 : alphaPart 780 38 = 5852091835344225001350255 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_39 : alphaPart 780 39 = 6033980162540230675967191 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_40 : alphaPart 780 40 = 6548564407296044368759718 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_41 : alphaPart 780 41 = 6280811466453294545312792 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_42 : alphaPart 780 42 = 6405296835087579331110748 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_43 : alphaPart 780 43 = 6120321597686769539938501 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_44 : alphaPart 780 44 = 5025163804581481554820141 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_45 : alphaPart 780 45 = 5831468270077720189442878 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_46 : alphaPart 780 46 = 6464188158353870369529805 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_47 : alphaPart 780 47 = 5914802013144361330400656 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_48 : alphaPart 780 48 = 5772036262814628421750001 := by
  rw [alpha_special_eq_780]
  decide +kernel
theorem alpha_part_780_49 : alphaPart 780 49 = 6350016018962404452486926 := by
  rw [alpha_special_eq_780]
  decide +kernel

def alphaValues780 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5474586495235932978424412 else (if b < 2 then 6544502863671168144062967 else 4115294041107433028691902)) else (if b < 4 then 6401727330446752493534681 else (if b < 5 then 5417806064332375097061189 else 5952604587252674307364056))) else (if b < 9 then (if b < 7 then 5473009991381142175643140 else (if b < 8 then 5588759701788632073756649 else 6612196014832605682125643)) else (if b < 10 then 7190851160159886305973287 else (if b < 11 then 5130809993337693028949866 else 6016657989095677022838705)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4701142777421888868436282 else (if b < 14 then 6167595767379467868958091 else 4349433442442395361770657)) else (if b < 16 then 5172715262532794681464696 else (if b < 17 then 4464819168500082890528390 else 6880255553003509323781570))) else (if b < 21 then (if b < 19 then 4179284840543368665777339 else (if b < 20 then 5023209293573135832754754 else 7989486498773816873836218)) else (if b < 23 then (if b < 22 then 5854989263308663325575360 else 5858801464491553208986122) else (if b < 24 then 5932895773746946369668889 else 5260608561926956346624978))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6433771169775676556020320 else (if b < 27 then 5012635184800651157289453 else 4597101974147432529013646)) else (if b < 29 then 7233323730887782733018142 else (if b < 30 then 7447620267316448476921477 else 5917781361797496051556774))) else (if b < 34 then (if b < 32 then 3696157374841815063286034 else (if b < 33 then 6190940901090266604832405 else 5249003346504021954656094)) else (if b < 35 then 6666063163209082686215035 else (if b < 36 then 5623111970761617397369386 else 5461843304893300102785299)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8147694662663199538031310 else (if b < 39 then 5852091835344225001350255 else 6033980162540230675967191)) else (if b < 41 then 6548564407296044368759718 else (if b < 42 then 6280811466453294545312792 else 6405296835087579331110748))) else (if b < 46 then (if b < 44 then 6120321597686769539938501 else (if b < 45 then 5025163804581481554820141 else 5831468270077720189442878)) else (if b < 48 then (if b < 47 then 6464188158353870369529805 else 5914802013144361330400656) else (if b < 49 then 5772036262814628421750001 else 6350016018962404452486926))))))

theorem alpha_row_780 : alphaRow 780 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 780 380000000000000000000000000 alphaValues780
  · intro b
    fin_cases b
    · exact alpha_part_780_0
    · exact alpha_part_780_1
    · exact alpha_part_780_2
    · exact alpha_part_780_3
    · exact alpha_part_780_4
    · exact alpha_part_780_5
    · exact alpha_part_780_6
    · exact alpha_part_780_7
    · exact alpha_part_780_8
    · exact alpha_part_780_9
    · exact alpha_part_780_10
    · exact alpha_part_780_11
    · exact alpha_part_780_12
    · exact alpha_part_780_13
    · exact alpha_part_780_14
    · exact alpha_part_780_15
    · exact alpha_part_780_16
    · exact alpha_part_780_17
    · exact alpha_part_780_18
    · exact alpha_part_780_19
    · exact alpha_part_780_20
    · exact alpha_part_780_21
    · exact alpha_part_780_22
    · exact alpha_part_780_23
    · exact alpha_part_780_24
    · exact alpha_part_780_25
    · exact alpha_part_780_26
    · exact alpha_part_780_27
    · exact alpha_part_780_28
    · exact alpha_part_780_29
    · exact alpha_part_780_30
    · exact alpha_part_780_31
    · exact alpha_part_780_32
    · exact alpha_part_780_33
    · exact alpha_part_780_34
    · exact alpha_part_780_35
    · exact alpha_part_780_36
    · exact alpha_part_780_37
    · exact alpha_part_780_38
    · exact alpha_part_780_39
    · exact alpha_part_780_40
    · exact alpha_part_780_41
    · exact alpha_part_780_42
    · exact alpha_part_780_43
    · exact alpha_part_780_44
    · exact alpha_part_780_45
    · exact alpha_part_780_46
    · exact alpha_part_780_47
    · exact alpha_part_780_48
    · exact alpha_part_780_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
