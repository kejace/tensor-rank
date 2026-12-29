module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized485 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r4 col / rDen col % 65536) + 1170873957400475781090126 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r14 col / rDen col % 65536) + 1194585290362536783870520 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r24 col / rDen col % 65536) + 1303190796025771743891472 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r34 col / rDen col % 65536) + 1268990215772446542433426 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r44 col / rDen col % 65536) + 1160159454025661557231979 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r54 col / rDen col % 65536) + 1145579550550003717670764 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r64 col / rDen col % 65536) + 1131977946958401457385608 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r74 col / rDen col % 65536) + 1209480918103745968916518 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r84 col / rDen col % 65536) + 1211222764364294915474705 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r94 col / rDen col % 65536) + 1010442179313984706435390 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r104 col / rDen col % 65536) + 1240403005701136092132232 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r114 col / rDen col % 65536) + 1216330378798496148293376 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r124 col / rDen col % 65536) + 1042423345721061526890431 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r134 col / rDen col % 65536) + 1422794899329589666368832 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r144 col / rDen col % 65536) + 1185681175264493542736176 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r154 col / rDen col % 65536) + 1257875771197362107860332 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r164 col / rDen col % 65536) + 1180869228380818490209016 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r174 col / rDen col % 65536) + 1365028440363220504646056 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r184 col / rDen col % 65536) + 1226946986775394554041896 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r194 col / rDen col % 65536) + 1293317269662206679481676 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r204 col / rDen col % 65536) + 1188983689759460085402528 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r214 col / rDen col % 65536) + 1077807289658542733157968 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r224 col / rDen col % 65536) + 1225448030441850219940308 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r234 col / rDen col % 65536) + 1268859219915270088158472 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r244 col / rDen col % 65536) + 1236538382019845992056011 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r254 col / rDen col % 65536) + 1218816384552521280469969 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r264 col / rDen col % 65536) + 1328607225117235578347536 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r274 col / rDen col % 65536) + 1135278151182629675285526 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r284 col / rDen col % 65536) + 1281369604142515841403376 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r294 col / rDen col % 65536) + 1205036492822849827259604 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r304 col / rDen col % 65536) + 1257357391535081907829096 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r314 col / rDen col % 65536) + 1117955171219790008937748 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r324 col / rDen col % 65536) + 1173564698241752006745536 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r334 col / rDen col % 65536) + 1240478833856843195466496 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r344 col / rDen col % 65536) + 1188492101591839599587776 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r354 col / rDen col % 65536) + 1171669327767216904401932 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r364 col / rDen col % 65536) + 1238781689010854263961932 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r374 col / rDen col % 65536) + 1245164144377856514375877 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r384 col / rDen col % 65536) + 1068982416408406594676129 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r394 col / rDen col % 65536) + 1223247692948890184360704 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r404 col / rDen col % 65536) + 1312462373659774407591232 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r414 col / rDen col % 65536) + 1269799134120815890934932 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r424 col / rDen col % 65536) + 1134321023073707942667290 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r434 col / rDen col % 65536) + 1139613373355322621565091 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r444 col / rDen col % 65536) + 1147725315376752136252357 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r454 col / rDen col % 65536) + 903736881519744731982877 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r464 col / rDen col % 65536) + 1214697361036711912260354 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r474 col / rDen col % 65536) + 1350926235945274322061232 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r484 col / rDen col % 65536) + 1153540017335323206439456 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179720805019960832076743746 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_485 (col : Nat) : specialized485 col = jrNat 485 col := by
  rfl

def alphaSpecial485 (b : Nat) : Nat :=
  sumNat (fun j => (specialized485 (20*b+j) - if 485 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_485 (b : Nat) : alphaPart 485 b = alphaSpecial485 b := by
  unfold alphaPart alphaSpecial485
  simp only [specialized_correct_485]

theorem alpha_part_485_0 : alphaPart 485 0 = 5616273703785543656008744 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_1 : alphaPart 485 1 = 5839501801407502931027697 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_2 : alphaPart 485 2 = 4843427044376677149441809 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_3 : alphaPart 485 3 = 6319411071406351766049078 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_4 : alphaPart 485 4 = 4329051244944494382059600 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_5 : alphaPart 485 5 = 6355794122233837374590887 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_6 : alphaPart 485 6 = 5428129171469304537921441 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_7 : alphaPart 485 7 = 4476727862813465314209158 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_8 : alphaPart 485 8 = 4801367666873570730939031 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_9 : alphaPart 485 9 = 5163061121142686419987914 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_10 : alphaPart 485 10 = 3665792973577481140415422 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_11 : alphaPart 485 11 = 3817953248578951112120753 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_12 : alphaPart 485 12 = 3923910734570948969426421 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_13 : alphaPart 485 13 = 5732601978092788279515713 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_14 : alphaPart 485 14 = 3411908730476614729876903 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_15 : alphaPart 485 15 = 4767153257687142598878532 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_16 : alphaPart 485 16 = 5741561321503522515861448 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_17 : alphaPart 485 17 = 5894876788482070877435502 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_18 : alphaPart 485 18 = 4716878922440217739711940 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_19 : alphaPart 485 19 = 4110655399296349853554922 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_20 : alphaPart 485 20 = 4826212438679831491927299 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_21 : alphaPart 485 21 = 5739372446406255683494879 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_22 : alphaPart 485 22 = 4969820461951210174585050 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_23 : alphaPart 485 23 = 6782500019710147051019688 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_24 : alphaPart 485 24 = 5504665366711751956468362 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_25 : alphaPart 485 25 = 4655677302408832785708644 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_26 : alphaPart 485 26 = 4738464266056990627355601 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_27 : alphaPart 485 27 = 6610034724870095756494096 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_28 : alphaPart 485 28 = 4807299651720510038297350 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_29 : alphaPart 485 29 = 4251290412637125430587230 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_30 : alphaPart 485 30 = 6520938821216253205335529 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_31 : alphaPart 485 31 = 6335501565557860017177695 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_32 : alphaPart 485 32 = 4524279694831669108138003 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_33 : alphaPart 485 33 = 5680830046937747541494685 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_34 : alphaPart 485 34 = 5549220196165275175746240 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_35 : alphaPart 485 35 = 5585889518616023350686524 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_36 : alphaPart 485 36 = 3681718139607614077324462 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_37 : alphaPart 485 37 = 4871904322768136549563684 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_38 : alphaPart 485 38 = 4206914782819255491173105 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_39 : alphaPart 485 39 = 5022986795277404506986510 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_40 : alphaPart 485 40 = 5619172280267617608305804 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_41 : alphaPart 485 41 = 5194462110063011749565561 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_42 : alphaPart 485 42 = 3018499282084053013035891 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_43 : alphaPart 485 43 = 5276684378458803060277520 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_44 : alphaPart 485 44 = 6501656656405385551718227 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_45 : alphaPart 485 45 = 4887180842444759491773943 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_46 : alphaPart 485 46 = 5056702451799010760375525 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_47 : alphaPart 485 47 = 4853173009133803298339550 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_48 : alphaPart 485 48 = 5770275566978005177606768 := by
  rw [alpha_special_eq_485]
  decide +kernel
theorem alpha_part_485_49 : alphaPart 485 49 = 4736330633587558064620040 := by
  rw [alpha_special_eq_485]
  decide +kernel

def alphaValues485 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5616273703785543656008744 else (if b < 2 then 5839501801407502931027697 else 4843427044376677149441809)) else (if b < 4 then 6319411071406351766049078 else (if b < 5 then 4329051244944494382059600 else 6355794122233837374590887))) else (if b < 9 then (if b < 7 then 5428129171469304537921441 else (if b < 8 then 4476727862813465314209158 else 4801367666873570730939031)) else (if b < 10 then 5163061121142686419987914 else (if b < 11 then 3665792973577481140415422 else 3817953248578951112120753)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3923910734570948969426421 else (if b < 14 then 5732601978092788279515713 else 3411908730476614729876903)) else (if b < 16 then 4767153257687142598878532 else (if b < 17 then 5741561321503522515861448 else 5894876788482070877435502))) else (if b < 21 then (if b < 19 then 4716878922440217739711940 else (if b < 20 then 4110655399296349853554922 else 4826212438679831491927299)) else (if b < 23 then (if b < 22 then 5739372446406255683494879 else 4969820461951210174585050) else (if b < 24 then 6782500019710147051019688 else 5504665366711751956468362))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4655677302408832785708644 else (if b < 27 then 4738464266056990627355601 else 6610034724870095756494096)) else (if b < 29 then 4807299651720510038297350 else (if b < 30 then 4251290412637125430587230 else 6520938821216253205335529))) else (if b < 34 then (if b < 32 then 6335501565557860017177695 else (if b < 33 then 4524279694831669108138003 else 5680830046937747541494685)) else (if b < 35 then 5549220196165275175746240 else (if b < 36 then 5585889518616023350686524 else 3681718139607614077324462)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4871904322768136549563684 else (if b < 39 then 4206914782819255491173105 else 5022986795277404506986510)) else (if b < 41 then 5619172280267617608305804 else (if b < 42 then 5194462110063011749565561 else 3018499282084053013035891))) else (if b < 46 then (if b < 44 then 5276684378458803060277520 else (if b < 45 then 6501656656405385551718227 else 4887180842444759491773943)) else (if b < 48 then (if b < 47 then 5056702451799010760375525 else 4853173009133803298339550) else (if b < 49 then 5770275566978005177606768 else 4736330633587558064620040))))))

theorem alpha_row_485 : alphaRow 485 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 485 380000000000000000000000000 alphaValues485
  · intro b
    fin_cases b
    · exact alpha_part_485_0
    · exact alpha_part_485_1
    · exact alpha_part_485_2
    · exact alpha_part_485_3
    · exact alpha_part_485_4
    · exact alpha_part_485_5
    · exact alpha_part_485_6
    · exact alpha_part_485_7
    · exact alpha_part_485_8
    · exact alpha_part_485_9
    · exact alpha_part_485_10
    · exact alpha_part_485_11
    · exact alpha_part_485_12
    · exact alpha_part_485_13
    · exact alpha_part_485_14
    · exact alpha_part_485_15
    · exact alpha_part_485_16
    · exact alpha_part_485_17
    · exact alpha_part_485_18
    · exact alpha_part_485_19
    · exact alpha_part_485_20
    · exact alpha_part_485_21
    · exact alpha_part_485_22
    · exact alpha_part_485_23
    · exact alpha_part_485_24
    · exact alpha_part_485_25
    · exact alpha_part_485_26
    · exact alpha_part_485_27
    · exact alpha_part_485_28
    · exact alpha_part_485_29
    · exact alpha_part_485_30
    · exact alpha_part_485_31
    · exact alpha_part_485_32
    · exact alpha_part_485_33
    · exact alpha_part_485_34
    · exact alpha_part_485_35
    · exact alpha_part_485_36
    · exact alpha_part_485_37
    · exact alpha_part_485_38
    · exact alpha_part_485_39
    · exact alpha_part_485_40
    · exact alpha_part_485_41
    · exact alpha_part_485_42
    · exact alpha_part_485_43
    · exact alpha_part_485_44
    · exact alpha_part_485_45
    · exact alpha_part_485_46
    · exact alpha_part_485_47
    · exact alpha_part_485_48
    · exact alpha_part_485_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
