module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized285 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 181271757050355454701041853 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_285 (col : Nat) : specialized285 col = jrNat 285 col := by
  rfl

def alphaSpecial285 (b : Nat) : Nat :=
  sumNat (fun j => (specialized285 (20*b+j) - if 285 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_285 (b : Nat) : alphaPart 285 b = alphaSpecial285 b := by
  unfold alphaPart alphaSpecial285
  simp only [specialized_correct_285]

theorem alpha_part_285_0 : alphaPart 285 0 = 5182538676561940078148696 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_1 : alphaPart 285 1 = 5966573007694092778503281 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_2 : alphaPart 285 2 = 8832769252769153534627765 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_3 : alphaPart 285 3 = 5879613093372202833326369 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_4 : alphaPart 285 4 = 6250836125068611013159447 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_5 : alphaPart 285 5 = 5948966668038488427980465 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_6 : alphaPart 285 6 = 5979480047456632655935460 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_7 : alphaPart 285 7 = 6465345611329852404147168 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_8 : alphaPart 285 8 = 5475449086683700594838400 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_9 : alphaPart 285 9 = 6505571582311931864933638 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_10 : alphaPart 285 10 = 8394022581196363781237400 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_11 : alphaPart 285 11 = 5726250523603211104757496 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_12 : alphaPart 285 12 = 6501360548490506765808294 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_13 : alphaPart 285 13 = 6556643880539277903757806 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_14 : alphaPart 285 14 = 5517147957937757749869623 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_15 : alphaPart 285 15 = 5696529884493142576482209 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_16 : alphaPart 285 16 = 5496517051945837799225917 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_17 : alphaPart 285 17 = 6678491157231684514471135 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_18 : alphaPart 285 18 = 8944651259296077915733694 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_19 : alphaPart 285 19 = 6162015413415785779532218 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_20 : alphaPart 285 20 = 6723679322358022678363093 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_21 : alphaPart 285 21 = 5058264099853791596843864 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_22 : alphaPart 285 22 = 8846979423252631596222479 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_23 : alphaPart 285 23 = 6737966230008486324949958 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_24 : alphaPart 285 24 = 6109487922805634115234484 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_25 : alphaPart 285 25 = 6596516807736516702227509 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_26 : alphaPart 285 26 = 7198446033307162747178691 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_27 : alphaPart 285 27 = 5537470329223414877169721 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_28 : alphaPart 285 28 = 6582394379869281267293661 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_29 : alphaPart 285 29 = 5763495885828026876602649 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_30 : alphaPart 285 30 = 6806997637161214522761286 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_31 : alphaPart 285 31 = 4464367182064692444028074 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_32 : alphaPart 285 32 = 7977805495388416973043859 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_33 : alphaPart 285 33 = 6365928033704021938067628 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_34 : alphaPart 285 34 = 5994588444987241374963392 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_35 : alphaPart 285 35 = 4698506477253346450122578 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_36 : alphaPart 285 36 = 7535700206000159104483174 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_37 : alphaPart 285 37 = 6788651273672205530131032 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_38 : alphaPart 285 38 = 6383924199692018600395458 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_39 : alphaPart 285 39 = 6619375440911233033412407 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_40 : alphaPart 285 40 = 7276241228766473658458821 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_41 : alphaPart 285 41 = 4361462186933625660947232 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_42 : alphaPart 285 42 = 7271718211255711699684602 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_43 : alphaPart 285 43 = 4195823804405126177284988 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_44 : alphaPart 285 44 = 5846202496390867863345329 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_45 : alphaPart 285 45 = 4837358936220553864436562 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_46 : alphaPart 285 46 = 6377445680914150504989941 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_47 : alphaPart 285 47 = 7593646945586566878737094 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_48 : alphaPart 285 48 = 5876904354597414182337072 := by
  rw [alpha_special_eq_285]
  decide +kernel
theorem alpha_part_285_49 : alphaPart 285 49 = 7074549075769595120405961 := by
  rw [alpha_special_eq_285]
  decide +kernel

def alphaValues285 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5182538676561940078148696 else (if b < 2 then 5966573007694092778503281 else 8832769252769153534627765)) else (if b < 4 then 5879613093372202833326369 else (if b < 5 then 6250836125068611013159447 else 5948966668038488427980465))) else (if b < 9 then (if b < 7 then 5979480047456632655935460 else (if b < 8 then 6465345611329852404147168 else 5475449086683700594838400)) else (if b < 10 then 6505571582311931864933638 else (if b < 11 then 8394022581196363781237400 else 5726250523603211104757496)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6501360548490506765808294 else (if b < 14 then 6556643880539277903757806 else 5517147957937757749869623)) else (if b < 16 then 5696529884493142576482209 else (if b < 17 then 5496517051945837799225917 else 6678491157231684514471135))) else (if b < 21 then (if b < 19 then 8944651259296077915733694 else (if b < 20 then 6162015413415785779532218 else 6723679322358022678363093)) else (if b < 23 then (if b < 22 then 5058264099853791596843864 else 8846979423252631596222479) else (if b < 24 then 6737966230008486324949958 else 6109487922805634115234484))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6596516807736516702227509 else (if b < 27 then 7198446033307162747178691 else 5537470329223414877169721)) else (if b < 29 then 6582394379869281267293661 else (if b < 30 then 5763495885828026876602649 else 6806997637161214522761286))) else (if b < 34 then (if b < 32 then 4464367182064692444028074 else (if b < 33 then 7977805495388416973043859 else 6365928033704021938067628)) else (if b < 35 then 5994588444987241374963392 else (if b < 36 then 4698506477253346450122578 else 7535700206000159104483174)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6788651273672205530131032 else (if b < 39 then 6383924199692018600395458 else 6619375440911233033412407)) else (if b < 41 then 7276241228766473658458821 else (if b < 42 then 4361462186933625660947232 else 7271718211255711699684602))) else (if b < 46 then (if b < 44 then 4195823804405126177284988 else (if b < 45 then 5846202496390867863345329 else 4837358936220553864436562)) else (if b < 48 then (if b < 47 then 6377445680914150504989941 else 7593646945586566878737094) else (if b < 49 then 5876904354597414182337072 else 7074549075769595120405961))))))

theorem alpha_row_285 : alphaRow 285 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 285 380000000000000000000000000 alphaValues285
  · intro b
    fin_cases b
    · exact alpha_part_285_0
    · exact alpha_part_285_1
    · exact alpha_part_285_2
    · exact alpha_part_285_3
    · exact alpha_part_285_4
    · exact alpha_part_285_5
    · exact alpha_part_285_6
    · exact alpha_part_285_7
    · exact alpha_part_285_8
    · exact alpha_part_285_9
    · exact alpha_part_285_10
    · exact alpha_part_285_11
    · exact alpha_part_285_12
    · exact alpha_part_285_13
    · exact alpha_part_285_14
    · exact alpha_part_285_15
    · exact alpha_part_285_16
    · exact alpha_part_285_17
    · exact alpha_part_285_18
    · exact alpha_part_285_19
    · exact alpha_part_285_20
    · exact alpha_part_285_21
    · exact alpha_part_285_22
    · exact alpha_part_285_23
    · exact alpha_part_285_24
    · exact alpha_part_285_25
    · exact alpha_part_285_26
    · exact alpha_part_285_27
    · exact alpha_part_285_28
    · exact alpha_part_285_29
    · exact alpha_part_285_30
    · exact alpha_part_285_31
    · exact alpha_part_285_32
    · exact alpha_part_285_33
    · exact alpha_part_285_34
    · exact alpha_part_285_35
    · exact alpha_part_285_36
    · exact alpha_part_285_37
    · exact alpha_part_285_38
    · exact alpha_part_285_39
    · exact alpha_part_285_40
    · exact alpha_part_285_41
    · exact alpha_part_285_42
    · exact alpha_part_285_43
    · exact alpha_part_285_44
    · exact alpha_part_285_45
    · exact alpha_part_285_46
    · exact alpha_part_285_47
    · exact alpha_part_285_48
    · exact alpha_part_285_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
