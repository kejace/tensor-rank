module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized155 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1226125430477090208379966 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r985 col / rDen col % 65536))) + (1225737964020460257367920 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r995 col / rDen col % 65536))) + (1095438331877532892515146 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1005 col / rDen col % 65536))) + (1184992089923351780507980 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1015 col / rDen col % 65536))) + (1185252438849104475552716 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1025 col / rDen col % 65536))) + (1274363839641130599987476 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1035 col / rDen col % 65536))) + (1280602604883666230437422 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1045 col / rDen col % 65536))) + (1193359817496315297651258 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1055 col / rDen col % 65536))) + (1212748092281046142977723 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1065 col / rDen col % 65536))) + (1214495698169632173589744 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1075 col / rDen col % 65536))) + (1162262898918781129932076 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1085 col / rDen col % 65536))) + (1195672064332400957272576 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1095 col / rDen col % 65536))) + (1196293808891492099145146 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1105 col / rDen col % 65536))) + (1249103671112617989646784 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1115 col / rDen col % 65536))) + (1198283091366953051732800 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1125 col / rDen col % 65536))) + (1190071008478617812592812 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1135 col / rDen col % 65536))) + (1232349228505687445077986 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1145 col / rDen col % 65536))) + (1183328309915973381602824 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1155 col / rDen col % 65536))) + (1241773480619842572686176 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1165 col / rDen col % 65536))) + (1200429635863010170082016 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1175 col / rDen col % 65536))) + (1376464388119723911866826 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1185 col / rDen col % 65536))) + (1225684624857021602418320 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1195 col / rDen col % 65536))) + (1339264759122017755928678 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1205 col / rDen col % 65536))) + (1246922205388607656127968 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1215 col / rDen col % 65536))) + (1201404294925163980168811 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1225 col / rDen col % 65536))) + (1232702505347501036161012 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1235 col / rDen col % 65536))) + (871985697336557203176686 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1245 col / rDen col % 65536))) + (1143872587504048988322076 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1255 col / rDen col % 65536))) + (1130620832093718313569571 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1265 col / rDen col % 65536))) + (1165569861393021129611820 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1275 col / rDen col % 65536))) + (1211516477683612429209496 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1285 col / rDen col % 65536))) + (1254190960953007907945368 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1295 col / rDen col % 65536))) + (1094532507269242836179424 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1305 col / rDen col % 65536))) + (1198178763057551411975444 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1315 col / rDen col % 65536))) + (1347468562740531178173176 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1325 col / rDen col % 65536))) + (1304135889414787968326976 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1335 col / rDen col % 65536))) + (1256001398383536311766592 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1345 col / rDen col % 65536))) + (1123560776271031534304013 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1355 col / rDen col % 65536))) + (1116381704556539537718605 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1365 col / rDen col % 65536))) + (1214101894195081236971264 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1375 col / rDen col % 65536))) + (1343077399757117943222400 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1385 col / rDen col % 65536))) + (1341702958049951624658064 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1395 col / rDen col % 65536))) + (1228023634528002508471382 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1405 col / rDen col % 65536))) + (1276778341777402342943710 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1415 col / rDen col % 65536))) + (1209483769310463190516813 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1425 col / rDen col % 65536))) + (1522500407428699285160809 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1435 col / rDen col % 65536))) + (1201178052371226096628003 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1445 col / rDen col % 65536))) + (1086285989922735689095474 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1455 col / rDen col % 65536))) + (1231758479766105032713346 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179267482866450950314562523 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_155 (col : Nat) : specialized155 col = jrNat 155 col := by
  rfl

def alphaSpecial155 (b : Nat) : Nat :=
  sumNat (fun j => (specialized155 (20*b+j) - if 155 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_155 (b : Nat) : alphaPart 155 b = alphaSpecial155 b := by
  unfold alphaPart alphaSpecial155
  simp only [specialized_correct_155]

theorem alpha_part_155_0 : alphaPart 155 0 = 6392498379027126052538472 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_1 : alphaPart 155 1 = 5513036056330885637932974 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_2 : alphaPart 155 2 = 4991025786435020840997504 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_3 : alphaPart 155 3 = 6049766617829579255984814 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_4 : alphaPart 155 4 = 4877480011711345008179483 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_5 : alphaPart 155 5 = 3544807208838723889033955 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_6 : alphaPart 155 6 = 5530528832990124194606845 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_7 : alphaPart 155 7 = 5434845375800418504024220 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_8 : alphaPart 155 8 = 5608137006221774205157669 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_9 : alphaPart 155 9 = 4891204903525396854151328 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_10 : alphaPart 155 10 = 5477947425365026957343497 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_11 : alphaPart 155 11 = 4222968496042976633271141 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_12 : alphaPart 155 12 = 5488562944600753054266117 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_13 : alphaPart 155 13 = 5503452848283431520433286 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_14 : alphaPart 155 14 = 5119934688788767485053949 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_15 : alphaPart 155 15 = 6587438250469875574675239 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_16 : alphaPart 155 16 = 7334868321339583271347630 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_17 : alphaPart 155 17 = 4972474560167663433191984 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_18 : alphaPart 155 18 = 6132903219228457339468215 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_19 : alphaPart 155 19 = 3854389863981527605605738 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_20 : alphaPart 155 20 = 6995594715619558333967117 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_21 : alphaPart 155 21 = 4552620159590349325213842 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_22 : alphaPart 155 22 = 5290354282353869039974157 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_23 : alphaPart 155 23 = 5004872859472061870462482 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_24 : alphaPart 155 24 = 6847397839445481821238050 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_25 : alphaPart 155 25 = 4358683356363623533472245 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_26 : alphaPart 155 26 = 5480551278611967264956739 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_27 : alphaPart 155 27 = 5944747624088243994774257 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_28 : alphaPart 155 28 = 4972734151898615071806568 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_29 : alphaPart 155 29 = 3577225175730416297088671 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_30 : alphaPart 155 30 = 6028903222390395709644468 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_31 : alphaPart 155 31 = 3945278763972746119757654 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_32 : alphaPart 155 32 = 6067527010226582751751264 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_33 : alphaPart 155 33 = 4969252533377474572391699 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_34 : alphaPart 155 34 = 5128641169534978718120312 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_35 : alphaPart 155 35 = 6327920584229407277545687 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_36 : alphaPart 155 36 = 5554523533977562196294107 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_37 : alphaPart 155 37 = 5461821766910586581024756 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_38 : alphaPart 155 38 = 5531541397854559177957926 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_39 : alphaPart 155 39 = 4185112544765371114418696 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_40 : alphaPart 155 40 = 4654876885118309517978586 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_41 : alphaPart 155 41 = 6124601575712574790691564 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_42 : alphaPart 155 42 = 4355496022654815605432512 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_43 : alphaPart 155 43 = 4694676847109181371330033 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_44 : alphaPart 155 44 = 5739131806541178033154177 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_45 : alphaPart 155 45 = 5561899844956358583467339 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_46 : alphaPart 155 46 = 2911086936554877476712490 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_47 : alphaPart 155 47 = 5578125581912512412826752 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_48 : alphaPart 155 48 = 5062349573942091276442619 := by
  rw [alpha_special_eq_155]
  decide +kernel
theorem alpha_part_155_49 : alphaPart 155 49 = 5414615319656891999077101 := by
  rw [alpha_special_eq_155]
  decide +kernel

def alphaValues155 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6392498379027126052538472 else (if b < 2 then 5513036056330885637932974 else 4991025786435020840997504)) else (if b < 4 then 6049766617829579255984814 else (if b < 5 then 4877480011711345008179483 else 3544807208838723889033955))) else (if b < 9 then (if b < 7 then 5530528832990124194606845 else (if b < 8 then 5434845375800418504024220 else 5608137006221774205157669)) else (if b < 10 then 4891204903525396854151328 else (if b < 11 then 5477947425365026957343497 else 4222968496042976633271141)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5488562944600753054266117 else (if b < 14 then 5503452848283431520433286 else 5119934688788767485053949)) else (if b < 16 then 6587438250469875574675239 else (if b < 17 then 7334868321339583271347630 else 4972474560167663433191984))) else (if b < 21 then (if b < 19 then 6132903219228457339468215 else (if b < 20 then 3854389863981527605605738 else 6995594715619558333967117)) else (if b < 23 then (if b < 22 then 4552620159590349325213842 else 5290354282353869039974157) else (if b < 24 then 5004872859472061870462482 else 6847397839445481821238050))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4358683356363623533472245 else (if b < 27 then 5480551278611967264956739 else 5944747624088243994774257)) else (if b < 29 then 4972734151898615071806568 else (if b < 30 then 3577225175730416297088671 else 6028903222390395709644468))) else (if b < 34 then (if b < 32 then 3945278763972746119757654 else (if b < 33 then 6067527010226582751751264 else 4969252533377474572391699)) else (if b < 35 then 5128641169534978718120312 else (if b < 36 then 6327920584229407277545687 else 5554523533977562196294107)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5461821766910586581024756 else (if b < 39 then 5531541397854559177957926 else 4185112544765371114418696)) else (if b < 41 then 4654876885118309517978586 else (if b < 42 then 6124601575712574790691564 else 4355496022654815605432512))) else (if b < 46 then (if b < 44 then 4694676847109181371330033 else (if b < 45 then 5739131806541178033154177 else 5561899844956358583467339)) else (if b < 48 then (if b < 47 then 2911086936554877476712490 else 5578125581912512412826752) else (if b < 49 then 5062349573942091276442619 else 5414615319656891999077101))))))

theorem alpha_row_155 : alphaRow 155 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 155 380000000000000000000000000 alphaValues155
  · intro b
    fin_cases b
    · exact alpha_part_155_0
    · exact alpha_part_155_1
    · exact alpha_part_155_2
    · exact alpha_part_155_3
    · exact alpha_part_155_4
    · exact alpha_part_155_5
    · exact alpha_part_155_6
    · exact alpha_part_155_7
    · exact alpha_part_155_8
    · exact alpha_part_155_9
    · exact alpha_part_155_10
    · exact alpha_part_155_11
    · exact alpha_part_155_12
    · exact alpha_part_155_13
    · exact alpha_part_155_14
    · exact alpha_part_155_15
    · exact alpha_part_155_16
    · exact alpha_part_155_17
    · exact alpha_part_155_18
    · exact alpha_part_155_19
    · exact alpha_part_155_20
    · exact alpha_part_155_21
    · exact alpha_part_155_22
    · exact alpha_part_155_23
    · exact alpha_part_155_24
    · exact alpha_part_155_25
    · exact alpha_part_155_26
    · exact alpha_part_155_27
    · exact alpha_part_155_28
    · exact alpha_part_155_29
    · exact alpha_part_155_30
    · exact alpha_part_155_31
    · exact alpha_part_155_32
    · exact alpha_part_155_33
    · exact alpha_part_155_34
    · exact alpha_part_155_35
    · exact alpha_part_155_36
    · exact alpha_part_155_37
    · exact alpha_part_155_38
    · exact alpha_part_155_39
    · exact alpha_part_155_40
    · exact alpha_part_155_41
    · exact alpha_part_155_42
    · exact alpha_part_155_43
    · exact alpha_part_155_44
    · exact alpha_part_155_45
    · exact alpha_part_155_46
    · exact alpha_part_155_47
    · exact alpha_part_155_48
    · exact alpha_part_155_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
