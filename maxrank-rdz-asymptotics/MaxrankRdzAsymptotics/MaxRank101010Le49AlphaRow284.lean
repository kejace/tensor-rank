module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized284 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178216567756651926882250964 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_284 (col : Nat) : specialized284 col = jrNat 284 col := by
  rfl

def alphaSpecial284 (b : Nat) : Nat :=
  sumNat (fun j => (specialized284 (20*b+j) - if 284 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_284 (b : Nat) : alphaPart 284 b = alphaSpecial284 b := by
  unfold alphaPart alphaSpecial284
  simp only [specialized_correct_284]

theorem alpha_part_284_0 : alphaPart 284 0 = 5471617967356135289351958 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_1 : alphaPart 284 1 = 5627807893816300358544174 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_2 : alphaPart 284 2 = 5997699861813805284683421 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_3 : alphaPart 284 3 = 4813461630778474442002540 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_4 : alphaPart 284 4 = 4242961877386021549993445 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_5 : alphaPart 284 5 = 5323990464279085626207723 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_6 : alphaPart 284 6 = 4332661030174045081032448 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_7 : alphaPart 284 7 = 4784728664862728900041139 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_8 : alphaPart 284 8 = 4970939060530109910996057 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_9 : alphaPart 284 9 = 4464144446083604137748643 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_10 : alphaPart 284 10 = 6152348423154847734573697 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_11 : alphaPart 284 11 = 5228174048789726447315926 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_12 : alphaPart 284 12 = 5372961595347737368394631 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_13 : alphaPart 284 13 = 5098266843673062734453624 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_14 : alphaPart 284 14 = 5402861531221110095697150 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_15 : alphaPart 284 15 = 5628455500022134210232439 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_16 : alphaPart 284 16 = 3961381351000524109311749 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_17 : alphaPart 284 17 = 6530758719608620560656994 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_18 : alphaPart 284 18 = 5056581340199945350690925 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_19 : alphaPart 284 19 = 5537655922766519833935286 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_20 : alphaPart 284 20 = 7082432793574934365376957 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_21 : alphaPart 284 21 = 6420459059537149828750837 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_22 : alphaPart 284 22 = 4838690322549086721635299 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_23 : alphaPart 284 23 = 4435986027552204375214815 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_24 : alphaPart 284 24 = 4415054070516623906189580 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_25 : alphaPart 284 25 = 5705315056333749832790390 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_26 : alphaPart 284 26 = 4440837038757829465913220 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_27 : alphaPart 284 27 = 3714958380707908480804268 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_28 : alphaPart 284 28 = 4305361935262943821059190 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_29 : alphaPart 284 29 = 7446989654492636173241024 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_30 : alphaPart 284 30 = 4443367306991370246822687 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_31 : alphaPart 284 31 = 6166691589584155391914250 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_32 : alphaPart 284 32 = 5891067372798141069027615 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_33 : alphaPart 284 33 = 5435137456214995951619638 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_34 : alphaPart 284 34 = 5477481718214327016098118 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_35 : alphaPart 284 35 = 4516644539543769724827537 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_36 : alphaPart 284 36 = 5584976280394129908881775 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_37 : alphaPart 284 37 = 4908434827918001644083325 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_38 : alphaPart 284 38 = 3938272830187247711594308 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_39 : alphaPart 284 39 = 3855611804714875725176090 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_40 : alphaPart 284 40 = 5089087425341688227888565 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_41 : alphaPart 284 41 = 7347053200924715811759491 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_42 : alphaPart 284 42 = 5344767474795661669661769 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_43 : alphaPart 284 43 = 3913080198930889955476978 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_44 : alphaPart 284 44 = 6103526912981531071937200 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_45 : alphaPart 284 45 = 5458969307984228317407713 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_46 : alphaPart 284 46 = 5754937050565317841475674 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_47 : alphaPart 284 47 = 5270316840198871986169979 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_48 : alphaPart 284 48 = 3763552779736263497407800 := by
  rw [alpha_special_eq_284]
  decide +kernel
theorem alpha_part_284_49 : alphaPart 284 49 = 5711078827067554163274893 := by
  rw [alpha_special_eq_284]
  decide +kernel

def alphaValues284 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5471617967356135289351958 else (if b < 2 then 5627807893816300358544174 else 5997699861813805284683421)) else (if b < 4 then 4813461630778474442002540 else (if b < 5 then 4242961877386021549993445 else 5323990464279085626207723))) else (if b < 9 then (if b < 7 then 4332661030174045081032448 else (if b < 8 then 4784728664862728900041139 else 4970939060530109910996057)) else (if b < 10 then 4464144446083604137748643 else (if b < 11 then 6152348423154847734573697 else 5228174048789726447315926)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5372961595347737368394631 else (if b < 14 then 5098266843673062734453624 else 5402861531221110095697150)) else (if b < 16 then 5628455500022134210232439 else (if b < 17 then 3961381351000524109311749 else 6530758719608620560656994))) else (if b < 21 then (if b < 19 then 5056581340199945350690925 else (if b < 20 then 5537655922766519833935286 else 7082432793574934365376957)) else (if b < 23 then (if b < 22 then 6420459059537149828750837 else 4838690322549086721635299) else (if b < 24 then 4435986027552204375214815 else 4415054070516623906189580))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5705315056333749832790390 else (if b < 27 then 4440837038757829465913220 else 3714958380707908480804268)) else (if b < 29 then 4305361935262943821059190 else (if b < 30 then 7446989654492636173241024 else 4443367306991370246822687))) else (if b < 34 then (if b < 32 then 6166691589584155391914250 else (if b < 33 then 5891067372798141069027615 else 5435137456214995951619638)) else (if b < 35 then 5477481718214327016098118 else (if b < 36 then 4516644539543769724827537 else 5584976280394129908881775)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4908434827918001644083325 else (if b < 39 then 3938272830187247711594308 else 3855611804714875725176090)) else (if b < 41 then 5089087425341688227888565 else (if b < 42 then 7347053200924715811759491 else 5344767474795661669661769))) else (if b < 46 then (if b < 44 then 3913080198930889955476978 else (if b < 45 then 6103526912981531071937200 else 5458969307984228317407713)) else (if b < 48 then (if b < 47 then 5754937050565317841475674 else 5270316840198871986169979) else (if b < 49 then 3763552779736263497407800 else 5711078827067554163274893))))))

theorem alpha_row_284 : alphaRow 284 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 284 380000000000000000000000000 alphaValues284
  · intro b
    fin_cases b
    · exact alpha_part_284_0
    · exact alpha_part_284_1
    · exact alpha_part_284_2
    · exact alpha_part_284_3
    · exact alpha_part_284_4
    · exact alpha_part_284_5
    · exact alpha_part_284_6
    · exact alpha_part_284_7
    · exact alpha_part_284_8
    · exact alpha_part_284_9
    · exact alpha_part_284_10
    · exact alpha_part_284_11
    · exact alpha_part_284_12
    · exact alpha_part_284_13
    · exact alpha_part_284_14
    · exact alpha_part_284_15
    · exact alpha_part_284_16
    · exact alpha_part_284_17
    · exact alpha_part_284_18
    · exact alpha_part_284_19
    · exact alpha_part_284_20
    · exact alpha_part_284_21
    · exact alpha_part_284_22
    · exact alpha_part_284_23
    · exact alpha_part_284_24
    · exact alpha_part_284_25
    · exact alpha_part_284_26
    · exact alpha_part_284_27
    · exact alpha_part_284_28
    · exact alpha_part_284_29
    · exact alpha_part_284_30
    · exact alpha_part_284_31
    · exact alpha_part_284_32
    · exact alpha_part_284_33
    · exact alpha_part_284_34
    · exact alpha_part_284_35
    · exact alpha_part_284_36
    · exact alpha_part_284_37
    · exact alpha_part_284_38
    · exact alpha_part_284_39
    · exact alpha_part_284_40
    · exact alpha_part_284_41
    · exact alpha_part_284_42
    · exact alpha_part_284_43
    · exact alpha_part_284_44
    · exact alpha_part_284_45
    · exact alpha_part_284_46
    · exact alpha_part_284_47
    · exact alpha_part_284_48
    · exact alpha_part_284_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
