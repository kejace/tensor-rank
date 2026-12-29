module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized165 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 180021183412275398019906202 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_165 (col : Nat) : specialized165 col = jrNat 165 col := by
  rfl

def alphaSpecial165 (b : Nat) : Nat :=
  sumNat (fun j => (specialized165 (20*b+j) - if 165 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_165 (b : Nat) : alphaPart 165 b = alphaSpecial165 b := by
  unfold alphaPart alphaSpecial165
  simp only [specialized_correct_165]

theorem alpha_part_165_0 : alphaPart 165 0 = 5003541401305543871109375 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_1 : alphaPart 165 1 = 6951983311422790740249761 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_2 : alphaPart 165 2 = 6355752755023893881762861 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_3 : alphaPart 165 3 = 6083325644368251653363512 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_4 : alphaPart 165 4 = 4195304043726078033704937 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_5 : alphaPart 165 5 = 3677441543568581374344873 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_6 : alphaPart 165 6 = 4759574881995181454611739 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_7 : alphaPart 165 7 = 6306594253821062568471293 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_8 : alphaPart 165 8 = 6398750389138870572585681 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_9 : alphaPart 165 9 = 6115032388263491786968796 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_10 : alphaPart 165 10 = 6857342821429676031609359 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_11 : alphaPart 165 11 = 5497060054537190529293546 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_12 : alphaPart 165 12 = 5370201759417346821033691 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_13 : alphaPart 165 13 = 4885162015357448787171523 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_14 : alphaPart 165 14 = 4697648303722918817199088 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_15 : alphaPart 165 15 = 5050477803140465839579792 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_16 : alphaPart 165 16 = 6194729811940569478706837 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_17 : alphaPart 165 17 = 6725860569145032819436292 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_18 : alphaPart 165 18 = 7023343737818479764661559 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_19 : alphaPart 165 19 = 6483096294043559627626004 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_20 : alphaPart 165 20 = 4628412960098580314626324 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_21 : alphaPart 165 21 = 6036593907795561639220537 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_22 : alphaPart 165 22 = 5156621011367011749801582 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_23 : alphaPart 165 23 = 5298616853227041449741217 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_24 : alphaPart 165 24 = 5230873500919478987978774 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_25 : alphaPart 165 25 = 6265216723160199216107443 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_26 : alphaPart 165 26 = 4846199601658878205850913 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_27 : alphaPart 165 27 = 5950016864139225927121885 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_28 : alphaPart 165 28 = 5071782896572534713233046 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_29 : alphaPart 165 29 = 5814502424736398151146815 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_30 : alphaPart 165 30 = 4761706015317312712228913 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_31 : alphaPart 165 31 = 6578264433705391410995144 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_32 : alphaPart 165 32 = 6015664938582182518884260 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_33 : alphaPart 165 33 = 4296227751772815365606187 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_34 : alphaPart 165 34 = 6764441726079345280278822 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_35 : alphaPart 165 35 = 5812916123451479549783220 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_36 : alphaPart 165 36 = 5397051888202476982438512 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_37 : alphaPart 165 37 = 5049428561878609267885457 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_38 : alphaPart 165 38 = 6293115177409822738197373 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_39 : alphaPart 165 39 = 4963604960039535446553710 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_40 : alphaPart 165 40 = 5983695064772549075801684 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_41 : alphaPart 165 41 = 5928949935950415820911031 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_42 : alphaPart 165 42 = 5422430885776339286932162 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_43 : alphaPart 165 43 = 5007599678899741049231032 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_44 : alphaPart 165 44 = 5186200637453064459486686 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_45 : alphaPart 165 45 = 4759101051186188125632950 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_46 : alphaPart 165 46 = 5353176797495235845842993 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_47 : alphaPart 165 47 = 5854221755078808032354821 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_48 : alphaPart 165 48 = 4670505784894163822311361 := by
  rw [alpha_special_eq_165]
  decide +kernel
theorem alpha_part_165_49 : alphaPart 165 49 = 6641543716142257239559373 := by
  rw [alpha_special_eq_165]
  decide +kernel

def alphaValues165 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5003541401305543871109375 else (if b < 2 then 6951983311422790740249761 else 6355752755023893881762861)) else (if b < 4 then 6083325644368251653363512 else (if b < 5 then 4195304043726078033704937 else 3677441543568581374344873))) else (if b < 9 then (if b < 7 then 4759574881995181454611739 else (if b < 8 then 6306594253821062568471293 else 6398750389138870572585681)) else (if b < 10 then 6115032388263491786968796 else (if b < 11 then 6857342821429676031609359 else 5497060054537190529293546)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5370201759417346821033691 else (if b < 14 then 4885162015357448787171523 else 4697648303722918817199088)) else (if b < 16 then 5050477803140465839579792 else (if b < 17 then 6194729811940569478706837 else 6725860569145032819436292))) else (if b < 21 then (if b < 19 then 7023343737818479764661559 else (if b < 20 then 6483096294043559627626004 else 4628412960098580314626324)) else (if b < 23 then (if b < 22 then 6036593907795561639220537 else 5156621011367011749801582) else (if b < 24 then 5298616853227041449741217 else 5230873500919478987978774))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6265216723160199216107443 else (if b < 27 then 4846199601658878205850913 else 5950016864139225927121885)) else (if b < 29 then 5071782896572534713233046 else (if b < 30 then 5814502424736398151146815 else 4761706015317312712228913))) else (if b < 34 then (if b < 32 then 6578264433705391410995144 else (if b < 33 then 6015664938582182518884260 else 4296227751772815365606187)) else (if b < 35 then 6764441726079345280278822 else (if b < 36 then 5812916123451479549783220 else 5397051888202476982438512)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5049428561878609267885457 else (if b < 39 then 6293115177409822738197373 else 4963604960039535446553710)) else (if b < 41 then 5983695064772549075801684 else (if b < 42 then 5928949935950415820911031 else 5422430885776339286932162))) else (if b < 46 then (if b < 44 then 5007599678899741049231032 else (if b < 45 then 5186200637453064459486686 else 4759101051186188125632950)) else (if b < 48 then (if b < 47 then 5353176797495235845842993 else 5854221755078808032354821) else (if b < 49 then 4670505784894163822311361 else 6641543716142257239559373))))))

theorem alpha_row_165 : alphaRow 165 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 165 380000000000000000000000000 alphaValues165
  · intro b
    fin_cases b
    · exact alpha_part_165_0
    · exact alpha_part_165_1
    · exact alpha_part_165_2
    · exact alpha_part_165_3
    · exact alpha_part_165_4
    · exact alpha_part_165_5
    · exact alpha_part_165_6
    · exact alpha_part_165_7
    · exact alpha_part_165_8
    · exact alpha_part_165_9
    · exact alpha_part_165_10
    · exact alpha_part_165_11
    · exact alpha_part_165_12
    · exact alpha_part_165_13
    · exact alpha_part_165_14
    · exact alpha_part_165_15
    · exact alpha_part_165_16
    · exact alpha_part_165_17
    · exact alpha_part_165_18
    · exact alpha_part_165_19
    · exact alpha_part_165_20
    · exact alpha_part_165_21
    · exact alpha_part_165_22
    · exact alpha_part_165_23
    · exact alpha_part_165_24
    · exact alpha_part_165_25
    · exact alpha_part_165_26
    · exact alpha_part_165_27
    · exact alpha_part_165_28
    · exact alpha_part_165_29
    · exact alpha_part_165_30
    · exact alpha_part_165_31
    · exact alpha_part_165_32
    · exact alpha_part_165_33
    · exact alpha_part_165_34
    · exact alpha_part_165_35
    · exact alpha_part_165_36
    · exact alpha_part_165_37
    · exact alpha_part_165_38
    · exact alpha_part_165_39
    · exact alpha_part_165_40
    · exact alpha_part_165_41
    · exact alpha_part_165_42
    · exact alpha_part_165_43
    · exact alpha_part_165_44
    · exact alpha_part_165_45
    · exact alpha_part_165_46
    · exact alpha_part_165_47
    · exact alpha_part_165_48
    · exact alpha_part_165_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
