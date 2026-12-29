module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized203 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r490 col / rDen col % 65536) + 1359814358661054288270411 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r500 col / rDen col % 65536) + 1288231209795933153796420 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r510 col / rDen col % 65536) + 1180240662646596608212939 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r520 col / rDen col % 65536) + 1156718676616028519405401 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r530 col / rDen col % 65536) + 1296559278208212795572236 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r540 col / rDen col % 65536) + 1136796149857142320666752 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r550 col / rDen col % 65536) + 1211183900741194921015042 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r560 col / rDen col % 65536) + 1116267753355887898200820 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r570 col / rDen col % 65536) + 1020620218965777776164240 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r580 col / rDen col % 65536) + 1217411950185531630579375 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r590 col / rDen col % 65536) + 1165592236345805167400711 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r600 col / rDen col % 65536) + 1219814788759093977665568 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r610 col / rDen col % 65536) + 1232198966259959229027304 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r620 col / rDen col % 65536) + 1104517716056656668543086 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r630 col / rDen col % 65536) + 1216939083094360392659176 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r640 col / rDen col % 65536) + 1276009818842407108974640 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r650 col / rDen col % 65536) + 1161929877989394819482400 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r660 col / rDen col % 65536) + 1164638256208881308226208 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r670 col / rDen col % 65536) + 1299764084584397468141504 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r680 col / rDen col % 65536) + 1215887910457429878341104 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r690 col / rDen col % 65536) + 1215337073456888082318820 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r700 col / rDen col % 65536) + 861682784477901149026520 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r710 col / rDen col % 65536) + 1246896132092140345586390 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r720 col / rDen col % 65536) + 1177968920755699899826918 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r730 col / rDen col % 65536) + 1241566608193828110933546 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r740 col / rDen col % 65536) + 1259383563396697343422724 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r750 col / rDen col % 65536) + 981965462265063397680230 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r760 col / rDen col % 65536) + 1212316782717559377283065 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r770 col / rDen col % 65536) + 1174504736797756571637762 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r780 col / rDen col % 65536) + 1210223454932190049776920 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r790 col / rDen col % 65536) + 1223052869134401255211675 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r800 col / rDen col % 65536) + 1159782782010898154473102 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r810 col / rDen col % 65536) + 1232930384701930398823820 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r820 col / rDen col % 65536) + 1165204462570295686332040 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r830 col / rDen col % 65536) + 1079823801225385814130688 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r840 col / rDen col % 65536) + 1176966755685462782961560 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r850 col / rDen col % 65536) + 1189571055651178473005320 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r860 col / rDen col % 65536) + 1123924808627752174691880 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r870 col / rDen col % 65536) + 1113545804678705483093863 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r880 col / rDen col % 65536) + 1130341478835730895014216 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r890 col / rDen col % 65536) + 1208370677495395133753936 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r900 col / rDen col % 65536) + 1315147039727987468408800 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r910 col / rDen col % 65536) + 782296192401957960733954 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r920 col / rDen col % 65536) + 1144422349086873008225615 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r930 col / rDen col % 65536) + 1246371350280883999467850 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r940 col / rDen col % 65536) + 1048191603191733007315386 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r950 col / rDen col % 65536) + 1216610484273447199707138 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r960 col / rDen col % 65536) + 1389925180380765860012632 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r970 col / rDen col % 65536) + 1254686382904048919766736 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175608287988456019401067175 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_203 (col : Nat) : specialized203 col = jrNat 203 col := by
  rfl

def alphaSpecial203 (b : Nat) : Nat :=
  sumNat (fun j => (specialized203 (20*b+j) - if 203 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_203 (b : Nat) : alphaPart 203 b = alphaSpecial203 b := by
  unfold alphaPart alphaSpecial203
  simp only [specialized_correct_203]

theorem alpha_part_203_0 : alphaPart 203 0 = 5816047387718916238255613 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_1 : alphaPart 203 1 = 3676850880235111158507409 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_2 : alphaPart 203 2 = 5854433257651057097411060 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_3 : alphaPart 203 3 = 4958554109665079019730673 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_4 : alphaPart 203 4 = 5774121077338015033311792 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_5 : alphaPart 203 5 = 5474495477716925132540366 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_6 : alphaPart 203 6 = 6176164895226409913384140 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_7 : alphaPart 203 7 = 5486532798255111294671136 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_8 : alphaPart 203 8 = 5509214070084453814088837 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_9 : alphaPart 203 9 = 5036948139091000287922208 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_10 : alphaPart 203 10 = 6194670585280509657377798 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_11 : alphaPart 203 11 = 5322356222753296911476189 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_12 : alphaPart 203 12 = 7193348653900479591519441 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_13 : alphaPart 203 13 = 6007971033359573293042840 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_14 : alphaPart 203 14 = 7481583716738567813256282 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_15 : alphaPart 203 15 = 6456211219480743166576241 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_16 : alphaPart 203 16 = 5877775058116348445349099 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_17 : alphaPart 203 17 = 5676391016877046944850767 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_18 : alphaPart 203 18 = 6268791657617935581667089 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_19 : alphaPart 203 19 = 7075035046464277931672119 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_20 : alphaPart 203 20 = 6224725256783091169263647 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_21 : alphaPart 203 21 = 5197661595148861237435961 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_22 : alphaPart 203 22 = 6933954077680815554911401 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_23 : alphaPart 203 23 = 6425487434722259158014021 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_24 : alphaPart 203 24 = 5761593652321242537042902 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_25 : alphaPart 203 25 = 5203820432748747425483532 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_26 : alphaPart 203 26 = 5389167126262961520920392 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_27 : alphaPart 203 27 = 6046222163562087518648106 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_28 : alphaPart 203 28 = 5936626775913172184723956 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_29 : alphaPart 203 29 = 6725018454940938357733440 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_30 : alphaPart 203 30 = 5951279451765750325600620 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_31 : alphaPart 203 31 = 6432293528845628688377911 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_32 : alphaPart 203 32 = 6462104969336133314709278 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_33 : alphaPart 203 33 = 5261243923166228619698556 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_34 : alphaPart 203 34 = 5099693636451248183973603 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_35 : alphaPart 203 35 = 4379626772206720080026440 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_36 : alphaPart 203 36 = 4819251897430696643563332 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_37 : alphaPart 203 37 = 5395487293573360906184389 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_38 : alphaPart 203 38 = 5831616081254631586919014 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_39 : alphaPart 203 39 = 5458065516633393250747917 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_40 : alphaPart 203 40 = 5801986484289364434192503 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_41 : alphaPart 203 41 = 6187480319561836040676597 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_42 : alphaPart 203 42 = 4914254144669699258190116 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_43 : alphaPart 203 43 = 5745785850691178597033761 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_44 : alphaPart 203 44 = 6546376175762921241796359 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_45 : alphaPart 203 45 = 7669649389976094425316089 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_46 : alphaPart 203 46 = 5235955907979714860290638 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_47 : alphaPart 203 47 = 3711498885751498412851779 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_48 : alphaPart 203 48 = 6551510355703635668991420 := by
  rw [alpha_special_eq_203]
  decide +kernel
theorem alpha_part_203_49 : alphaPart 203 49 = 6130519863355843494038229 := by
  rw [alpha_special_eq_203]
  decide +kernel

def alphaValues203 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5816047387718916238255613 else (if b < 2 then 3676850880235111158507409 else 5854433257651057097411060)) else (if b < 4 then 4958554109665079019730673 else (if b < 5 then 5774121077338015033311792 else 5474495477716925132540366))) else (if b < 9 then (if b < 7 then 6176164895226409913384140 else (if b < 8 then 5486532798255111294671136 else 5509214070084453814088837)) else (if b < 10 then 5036948139091000287922208 else (if b < 11 then 6194670585280509657377798 else 5322356222753296911476189)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7193348653900479591519441 else (if b < 14 then 6007971033359573293042840 else 7481583716738567813256282)) else (if b < 16 then 6456211219480743166576241 else (if b < 17 then 5877775058116348445349099 else 5676391016877046944850767))) else (if b < 21 then (if b < 19 then 6268791657617935581667089 else (if b < 20 then 7075035046464277931672119 else 6224725256783091169263647)) else (if b < 23 then (if b < 22 then 5197661595148861237435961 else 6933954077680815554911401) else (if b < 24 then 6425487434722259158014021 else 5761593652321242537042902))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5203820432748747425483532 else (if b < 27 then 5389167126262961520920392 else 6046222163562087518648106)) else (if b < 29 then 5936626775913172184723956 else (if b < 30 then 6725018454940938357733440 else 5951279451765750325600620))) else (if b < 34 then (if b < 32 then 6432293528845628688377911 else (if b < 33 then 6462104969336133314709278 else 5261243923166228619698556)) else (if b < 35 then 5099693636451248183973603 else (if b < 36 then 4379626772206720080026440 else 4819251897430696643563332)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5395487293573360906184389 else (if b < 39 then 5831616081254631586919014 else 5458065516633393250747917)) else (if b < 41 then 5801986484289364434192503 else (if b < 42 then 6187480319561836040676597 else 4914254144669699258190116))) else (if b < 46 then (if b < 44 then 5745785850691178597033761 else (if b < 45 then 6546376175762921241796359 else 7669649389976094425316089)) else (if b < 48 then (if b < 47 then 5235955907979714860290638 else 3711498885751498412851779) else (if b < 49 then 6551510355703635668991420 else 6130519863355843494038229))))))

theorem alpha_row_203 : alphaRow 203 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 203 380000000000000000000000000 alphaValues203
  · intro b
    fin_cases b
    · exact alpha_part_203_0
    · exact alpha_part_203_1
    · exact alpha_part_203_2
    · exact alpha_part_203_3
    · exact alpha_part_203_4
    · exact alpha_part_203_5
    · exact alpha_part_203_6
    · exact alpha_part_203_7
    · exact alpha_part_203_8
    · exact alpha_part_203_9
    · exact alpha_part_203_10
    · exact alpha_part_203_11
    · exact alpha_part_203_12
    · exact alpha_part_203_13
    · exact alpha_part_203_14
    · exact alpha_part_203_15
    · exact alpha_part_203_16
    · exact alpha_part_203_17
    · exact alpha_part_203_18
    · exact alpha_part_203_19
    · exact alpha_part_203_20
    · exact alpha_part_203_21
    · exact alpha_part_203_22
    · exact alpha_part_203_23
    · exact alpha_part_203_24
    · exact alpha_part_203_25
    · exact alpha_part_203_26
    · exact alpha_part_203_27
    · exact alpha_part_203_28
    · exact alpha_part_203_29
    · exact alpha_part_203_30
    · exact alpha_part_203_31
    · exact alpha_part_203_32
    · exact alpha_part_203_33
    · exact alpha_part_203_34
    · exact alpha_part_203_35
    · exact alpha_part_203_36
    · exact alpha_part_203_37
    · exact alpha_part_203_38
    · exact alpha_part_203_39
    · exact alpha_part_203_40
    · exact alpha_part_203_41
    · exact alpha_part_203_42
    · exact alpha_part_203_43
    · exact alpha_part_203_44
    · exact alpha_part_203_45
    · exact alpha_part_203_46
    · exact alpha_part_203_47
    · exact alpha_part_203_48
    · exact alpha_part_203_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
