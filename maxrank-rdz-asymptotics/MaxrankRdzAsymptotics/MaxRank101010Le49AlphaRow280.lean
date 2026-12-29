module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized280 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 180223251754647059258405464 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_280 (col : Nat) : specialized280 col = jrNat 280 col := by
  rfl

def alphaSpecial280 (b : Nat) : Nat :=
  sumNat (fun j => (specialized280 (20*b+j) - if 280 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_280 (b : Nat) : alphaPart 280 b = alphaSpecial280 b := by
  unfold alphaPart alphaSpecial280
  simp only [specialized_correct_280]

theorem alpha_part_280_0 : alphaPart 280 0 = 8249564688699750407023516 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_1 : alphaPart 280 1 = 6589674418379439245641540 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_2 : alphaPart 280 2 = 6986769892711392326174963 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_3 : alphaPart 280 3 = 7541858536151955936456897 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_4 : alphaPart 280 4 = 5900362348443487646115098 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_5 : alphaPart 280 5 = 7866592885164327177929539 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_6 : alphaPart 280 6 = 7452722289825954421193991 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_7 : alphaPart 280 7 = 6071040648134720269302728 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_8 : alphaPart 280 8 = 7964891268781164783959464 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_9 : alphaPart 280 9 = 8359515249244595468451798 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_10 : alphaPart 280 10 = 6758313954665004323199121 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_11 : alphaPart 280 11 = 5965170344914561344967700 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_12 : alphaPart 280 12 = 7149665821549724834520799 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_13 : alphaPart 280 13 = 6442384739539349517424778 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_14 : alphaPart 280 14 = 5730746077329684285891156 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_15 : alphaPart 280 15 = 7498161852401800912349995 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_16 : alphaPart 280 16 = 6156325455707432717906662 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_17 : alphaPart 280 17 = 5236768848677001092368100 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_18 : alphaPart 280 18 = 7336059924910457307340532 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_19 : alphaPart 280 19 = 7023445307910028687000768 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_20 : alphaPart 280 20 = 6967512830797244053034219 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_21 : alphaPart 280 21 = 6576376171811264400022908 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_22 : alphaPart 280 22 = 7578925607391770294902940 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_23 : alphaPart 280 23 = 7396282613976882128509406 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_24 : alphaPart 280 24 = 7312703017647910928019905 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_25 : alphaPart 280 25 = 5115468973943127725575798 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_26 : alphaPart 280 26 = 7214184773605295825770691 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_27 : alphaPart 280 27 = 6157418262723907726049142 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_28 : alphaPart 280 28 = 5892820062989796054538667 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_29 : alphaPart 280 29 = 6181809437598458270575407 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_30 : alphaPart 280 30 = 5795415152917306259789683 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_31 : alphaPart 280 31 = 6484713640421917655473598 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_32 : alphaPart 280 32 = 5945849120436915871258089 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_33 : alphaPart 280 33 = 8146907134939721344409234 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_34 : alphaPart 280 34 = 7272082656014137621566688 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_35 : alphaPart 280 35 = 6531118805313846015126086 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_36 : alphaPart 280 36 = 7236375025577190694669740 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_37 : alphaPart 280 37 = 5563518243678547989629795 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_38 : alphaPart 280 38 = 7302189441399969749710979 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_39 : alphaPart 280 39 = 6025813622097621735814194 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_40 : alphaPart 280 40 = 5674236279267116126170446 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_41 : alphaPart 280 41 = 7090047909347378702715141 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_42 : alphaPart 280 42 = 5199516550889799674620027 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_43 : alphaPart 280 43 = 8679780036753595879414360 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_44 : alphaPart 280 44 = 7428455461595662354075894 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_45 : alphaPart 280 45 = 6033625678635763453264033 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_46 : alphaPart 280 46 = 6933748017593359124337398 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_47 : alphaPart 280 47 = 7642187872181354297363141 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_48 : alphaPart 280 48 = 8049853080194349878767242 := by
  rw [alpha_special_eq_280]
  decide +kernel
theorem alpha_part_280_49 : alphaPart 280 49 = 6987796677256583315955543 := by
  rw [alpha_special_eq_280]
  decide +kernel

def alphaValues280 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8249564688699750407023516 else (if b < 2 then 6589674418379439245641540 else 6986769892711392326174963)) else (if b < 4 then 7541858536151955936456897 else (if b < 5 then 5900362348443487646115098 else 7866592885164327177929539))) else (if b < 9 then (if b < 7 then 7452722289825954421193991 else (if b < 8 then 6071040648134720269302728 else 7964891268781164783959464)) else (if b < 10 then 8359515249244595468451798 else (if b < 11 then 6758313954665004323199121 else 5965170344914561344967700)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7149665821549724834520799 else (if b < 14 then 6442384739539349517424778 else 5730746077329684285891156)) else (if b < 16 then 7498161852401800912349995 else (if b < 17 then 6156325455707432717906662 else 5236768848677001092368100))) else (if b < 21 then (if b < 19 then 7336059924910457307340532 else (if b < 20 then 7023445307910028687000768 else 6967512830797244053034219)) else (if b < 23 then (if b < 22 then 6576376171811264400022908 else 7578925607391770294902940) else (if b < 24 then 7396282613976882128509406 else 7312703017647910928019905))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5115468973943127725575798 else (if b < 27 then 7214184773605295825770691 else 6157418262723907726049142)) else (if b < 29 then 5892820062989796054538667 else (if b < 30 then 6181809437598458270575407 else 5795415152917306259789683))) else (if b < 34 then (if b < 32 then 6484713640421917655473598 else (if b < 33 then 5945849120436915871258089 else 8146907134939721344409234)) else (if b < 35 then 7272082656014137621566688 else (if b < 36 then 6531118805313846015126086 else 7236375025577190694669740)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5563518243678547989629795 else (if b < 39 then 7302189441399969749710979 else 6025813622097621735814194)) else (if b < 41 then 5674236279267116126170446 else (if b < 42 then 7090047909347378702715141 else 5199516550889799674620027))) else (if b < 46 then (if b < 44 then 8679780036753595879414360 else (if b < 45 then 7428455461595662354075894 else 6033625678635763453264033)) else (if b < 48 then (if b < 47 then 6933748017593359124337398 else 7642187872181354297363141) else (if b < 49 then 8049853080194349878767242 else 6987796677256583315955543))))))

theorem alpha_row_280 : alphaRow 280 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 280 380000000000000000000000000 alphaValues280
  · intro b
    fin_cases b
    · exact alpha_part_280_0
    · exact alpha_part_280_1
    · exact alpha_part_280_2
    · exact alpha_part_280_3
    · exact alpha_part_280_4
    · exact alpha_part_280_5
    · exact alpha_part_280_6
    · exact alpha_part_280_7
    · exact alpha_part_280_8
    · exact alpha_part_280_9
    · exact alpha_part_280_10
    · exact alpha_part_280_11
    · exact alpha_part_280_12
    · exact alpha_part_280_13
    · exact alpha_part_280_14
    · exact alpha_part_280_15
    · exact alpha_part_280_16
    · exact alpha_part_280_17
    · exact alpha_part_280_18
    · exact alpha_part_280_19
    · exact alpha_part_280_20
    · exact alpha_part_280_21
    · exact alpha_part_280_22
    · exact alpha_part_280_23
    · exact alpha_part_280_24
    · exact alpha_part_280_25
    · exact alpha_part_280_26
    · exact alpha_part_280_27
    · exact alpha_part_280_28
    · exact alpha_part_280_29
    · exact alpha_part_280_30
    · exact alpha_part_280_31
    · exact alpha_part_280_32
    · exact alpha_part_280_33
    · exact alpha_part_280_34
    · exact alpha_part_280_35
    · exact alpha_part_280_36
    · exact alpha_part_280_37
    · exact alpha_part_280_38
    · exact alpha_part_280_39
    · exact alpha_part_280_40
    · exact alpha_part_280_41
    · exact alpha_part_280_42
    · exact alpha_part_280_43
    · exact alpha_part_280_44
    · exact alpha_part_280_45
    · exact alpha_part_280_46
    · exact alpha_part_280_47
    · exact alpha_part_280_48
    · exact alpha_part_280_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
