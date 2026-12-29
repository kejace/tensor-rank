module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized282 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178160677164515853056411761 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_282 (col : Nat) : specialized282 col = jrNat 282 col := by
  rfl

def alphaSpecial282 (b : Nat) : Nat :=
  sumNat (fun j => (specialized282 (20*b+j) - if 282 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_282 (b : Nat) : alphaPart 282 b = alphaSpecial282 b := by
  unfold alphaPart alphaSpecial282
  simp only [specialized_correct_282]

theorem alpha_part_282_0 : alphaPart 282 0 = 5997394110921214439463769 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_1 : alphaPart 282 1 = 5107928426223014547074206 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_2 : alphaPart 282 2 = 4935225023639143837897493 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_3 : alphaPart 282 3 = 7552376200274039709823138 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_4 : alphaPart 282 4 = 6120477463558398044706913 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_5 : alphaPart 282 5 = 5660553986938975770975226 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_6 : alphaPart 282 6 = 6548348653103806346132939 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_7 : alphaPart 282 7 = 6980026887545275501030224 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_8 : alphaPart 282 8 = 4422513788000443940815749 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_9 : alphaPart 282 9 = 5324523088393932468834210 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_10 : alphaPart 282 10 = 4748853749082544942336224 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_11 : alphaPart 282 11 = 7363960727656518540720043 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_12 : alphaPart 282 12 = 7124668264629294251733025 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_13 : alphaPart 282 13 = 6413214100718852495047391 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_14 : alphaPart 282 14 = 4285839275802487742881076 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_15 : alphaPart 282 15 = 4821982575606675392188601 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_16 : alphaPart 282 16 = 5649206795678575143620778 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_17 : alphaPart 282 17 = 4519230884390128689465690 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_18 : alphaPart 282 18 = 5158334451712334689718181 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_19 : alphaPart 282 19 = 6474903892900100002425260 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_20 : alphaPart 282 20 = 4783038330486083887616415 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_21 : alphaPart 282 21 = 5850883329669443710379421 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_22 : alphaPart 282 22 = 3796954473699616626095483 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_23 : alphaPart 282 23 = 6407842992439671433014749 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_24 : alphaPart 282 24 = 7202738861678343134908573 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_25 : alphaPart 282 25 = 5306026907341871324907935 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_26 : alphaPart 282 26 = 4768171945526283463937848 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_27 : alphaPart 282 27 = 5637872455947851842717483 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_28 : alphaPart 282 28 = 5507774234986627171424009 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_29 : alphaPart 282 29 = 5168395524660678130277047 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_30 : alphaPart 282 30 = 5142078435595984995085265 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_31 : alphaPart 282 31 = 6688266089818405718529678 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_32 : alphaPart 282 32 = 7938171549505036543957286 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_33 : alphaPart 282 33 = 4479319397200571697006018 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_34 : alphaPart 282 34 = 6907811967134560246767139 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_35 : alphaPart 282 35 = 5997212831354387021418335 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_36 : alphaPart 282 36 = 4596911070942284988788142 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_37 : alphaPart 282 37 = 4029450347992753323737021 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_38 : alphaPart 282 38 = 4635996761343342087610953 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_39 : alphaPart 282 39 = 6610959727781967346186863 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_40 : alphaPart 282 40 = 5375483660724783127214251 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_41 : alphaPart 282 41 = 4527928618563341219847885 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_42 : alphaPart 282 42 = 4570346724289992276372650 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_43 : alphaPart 282 43 = 8016973895783484980067057 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_44 : alphaPart 282 44 = 5265053238907791640217667 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_45 : alphaPart 282 45 = 6040213593698260049286545 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_46 : alphaPart 282 46 = 5599120609988452539337121 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_47 : alphaPart 282 47 = 3811062348556108230757398 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_48 : alphaPart 282 48 = 6619987017471706221581380 := by
  rw [alpha_special_eq_282]
  decide +kernel
theorem alpha_part_282_49 : alphaPart 282 49 = 6314619125393757455443684 := by
  rw [alpha_special_eq_282]
  decide +kernel

def alphaValues282 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5997394110921214439463769 else (if b < 2 then 5107928426223014547074206 else 4935225023639143837897493)) else (if b < 4 then 7552376200274039709823138 else (if b < 5 then 6120477463558398044706913 else 5660553986938975770975226))) else (if b < 9 then (if b < 7 then 6548348653103806346132939 else (if b < 8 then 6980026887545275501030224 else 4422513788000443940815749)) else (if b < 10 then 5324523088393932468834210 else (if b < 11 then 4748853749082544942336224 else 7363960727656518540720043)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7124668264629294251733025 else (if b < 14 then 6413214100718852495047391 else 4285839275802487742881076)) else (if b < 16 then 4821982575606675392188601 else (if b < 17 then 5649206795678575143620778 else 4519230884390128689465690))) else (if b < 21 then (if b < 19 then 5158334451712334689718181 else (if b < 20 then 6474903892900100002425260 else 4783038330486083887616415)) else (if b < 23 then (if b < 22 then 5850883329669443710379421 else 3796954473699616626095483) else (if b < 24 then 6407842992439671433014749 else 7202738861678343134908573))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5306026907341871324907935 else (if b < 27 then 4768171945526283463937848 else 5637872455947851842717483)) else (if b < 29 then 5507774234986627171424009 else (if b < 30 then 5168395524660678130277047 else 5142078435595984995085265))) else (if b < 34 then (if b < 32 then 6688266089818405718529678 else (if b < 33 then 7938171549505036543957286 else 4479319397200571697006018)) else (if b < 35 then 6907811967134560246767139 else (if b < 36 then 5997212831354387021418335 else 4596911070942284988788142)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4029450347992753323737021 else (if b < 39 then 4635996761343342087610953 else 6610959727781967346186863)) else (if b < 41 then 5375483660724783127214251 else (if b < 42 then 4527928618563341219847885 else 4570346724289992276372650))) else (if b < 46 then (if b < 44 then 8016973895783484980067057 else (if b < 45 then 5265053238907791640217667 else 6040213593698260049286545)) else (if b < 48 then (if b < 47 then 5599120609988452539337121 else 3811062348556108230757398) else (if b < 49 then 6619987017471706221581380 else 6314619125393757455443684))))))

theorem alpha_row_282 : alphaRow 282 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 282 380000000000000000000000000 alphaValues282
  · intro b
    fin_cases b
    · exact alpha_part_282_0
    · exact alpha_part_282_1
    · exact alpha_part_282_2
    · exact alpha_part_282_3
    · exact alpha_part_282_4
    · exact alpha_part_282_5
    · exact alpha_part_282_6
    · exact alpha_part_282_7
    · exact alpha_part_282_8
    · exact alpha_part_282_9
    · exact alpha_part_282_10
    · exact alpha_part_282_11
    · exact alpha_part_282_12
    · exact alpha_part_282_13
    · exact alpha_part_282_14
    · exact alpha_part_282_15
    · exact alpha_part_282_16
    · exact alpha_part_282_17
    · exact alpha_part_282_18
    · exact alpha_part_282_19
    · exact alpha_part_282_20
    · exact alpha_part_282_21
    · exact alpha_part_282_22
    · exact alpha_part_282_23
    · exact alpha_part_282_24
    · exact alpha_part_282_25
    · exact alpha_part_282_26
    · exact alpha_part_282_27
    · exact alpha_part_282_28
    · exact alpha_part_282_29
    · exact alpha_part_282_30
    · exact alpha_part_282_31
    · exact alpha_part_282_32
    · exact alpha_part_282_33
    · exact alpha_part_282_34
    · exact alpha_part_282_35
    · exact alpha_part_282_36
    · exact alpha_part_282_37
    · exact alpha_part_282_38
    · exact alpha_part_282_39
    · exact alpha_part_282_40
    · exact alpha_part_282_41
    · exact alpha_part_282_42
    · exact alpha_part_282_43
    · exact alpha_part_282_44
    · exact alpha_part_282_45
    · exact alpha_part_282_46
    · exact alpha_part_282_47
    · exact alpha_part_282_48
    · exact alpha_part_282_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
