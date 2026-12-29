module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized115 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178241946510825180321090456 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_115 (col : Nat) : specialized115 col = jrNat 115 col := by
  rfl

def alphaSpecial115 (b : Nat) : Nat :=
  sumNat (fun j => (specialized115 (20*b+j) - if 115 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_115 (b : Nat) : alphaPart 115 b = alphaSpecial115 b := by
  unfold alphaPart alphaSpecial115
  simp only [specialized_correct_115]

theorem alpha_part_115_0 : alphaPart 115 0 = 4652515212549475427766513 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_1 : alphaPart 115 1 = 5736825385916460049954674 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_2 : alphaPart 115 2 = 4844710468923480440255248 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_3 : alphaPart 115 3 = 6190147396832470158998937 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_4 : alphaPart 115 4 = 5459990034376016458114508 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_5 : alphaPart 115 5 = 6533077037842355963818485 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_6 : alphaPart 115 6 = 5652927628258093092705437 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_7 : alphaPart 115 7 = 6641656463756795125072869 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_8 : alphaPart 115 8 = 5324207217109907319496823 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_9 : alphaPart 115 9 = 6016041373992273586743825 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_10 : alphaPart 115 10 = 5280364559940069596867555 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_11 : alphaPart 115 11 = 4634192192788366513745024 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_12 : alphaPart 115 12 = 6807128139468389492518429 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_13 : alphaPart 115 13 = 6281336715267131715777182 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_14 : alphaPart 115 14 = 7340809229153559045902021 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_15 : alphaPart 115 15 = 8235429686082229357283771 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_16 : alphaPart 115 16 = 5616139182338761332703277 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_17 : alphaPart 115 17 = 7655327801955799316643539 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_18 : alphaPart 115 18 = 3743681238793477869930515 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_19 : alphaPart 115 19 = 6926415788696645216717114 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_20 : alphaPart 115 20 = 5424648752838315187137087 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_21 : alphaPart 115 21 = 3872050823535898248818755 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_22 : alphaPart 115 22 = 6014444761394328612454625 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_23 : alphaPart 115 23 = 6324203246541870874332158 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_24 : alphaPart 115 24 = 6603513233755744793726028 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_25 : alphaPart 115 25 = 4338233474817649662439363 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_26 : alphaPart 115 26 = 6027147670621170465837694 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_27 : alphaPart 115 27 = 5863736200169453979016473 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_28 : alphaPart 115 28 = 6445802142009324255671503 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_29 : alphaPart 115 29 = 7014529849062122801010067 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_30 : alphaPart 115 30 = 6520242905192132662272209 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_31 : alphaPart 115 31 = 5612844709992495497638098 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_32 : alphaPart 115 32 = 5810689863589151716549842 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_33 : alphaPart 115 33 = 6197094761773026549920280 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_34 : alphaPart 115 34 = 5721054027359513332004054 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_35 : alphaPart 115 35 = 5338792776741565503029041 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_36 : alphaPart 115 36 = 6737466940679522235148113 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_37 : alphaPart 115 37 = 5645198118880351153358433 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_38 : alphaPart 115 38 = 5638831846874797399211716 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_39 : alphaPart 115 39 = 4575103530309765849455927 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_40 : alphaPart 115 40 = 4609568766743467041418175 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_41 : alphaPart 115 41 = 5191521960035686465293805 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_42 : alphaPart 115 42 = 5167542041281717610064971 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_43 : alphaPart 115 43 = 6368086872056598366054597 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_44 : alphaPart 115 44 = 6921906611666140858226791 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_45 : alphaPart 115 45 = 7758850090686975472910499 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_46 : alphaPart 115 46 = 4759117974532819888318215 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_47 : alphaPart 115 47 = 4637239799410321373835882 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_48 : alphaPart 115 48 = 4364471757786702743599767 := by
  rw [alpha_special_eq_115]
  decide +kernel
theorem alpha_part_115_49 : alphaPart 115 49 = 6273187198694355451917407 := by
  rw [alpha_special_eq_115]
  decide +kernel

def alphaValues115 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4652515212549475427766513 else (if b < 2 then 5736825385916460049954674 else 4844710468923480440255248)) else (if b < 4 then 6190147396832470158998937 else (if b < 5 then 5459990034376016458114508 else 6533077037842355963818485))) else (if b < 9 then (if b < 7 then 5652927628258093092705437 else (if b < 8 then 6641656463756795125072869 else 5324207217109907319496823)) else (if b < 10 then 6016041373992273586743825 else (if b < 11 then 5280364559940069596867555 else 4634192192788366513745024)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6807128139468389492518429 else (if b < 14 then 6281336715267131715777182 else 7340809229153559045902021)) else (if b < 16 then 8235429686082229357283771 else (if b < 17 then 5616139182338761332703277 else 7655327801955799316643539))) else (if b < 21 then (if b < 19 then 3743681238793477869930515 else (if b < 20 then 6926415788696645216717114 else 5424648752838315187137087)) else (if b < 23 then (if b < 22 then 3872050823535898248818755 else 6014444761394328612454625) else (if b < 24 then 6324203246541870874332158 else 6603513233755744793726028))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4338233474817649662439363 else (if b < 27 then 6027147670621170465837694 else 5863736200169453979016473)) else (if b < 29 then 6445802142009324255671503 else (if b < 30 then 7014529849062122801010067 else 6520242905192132662272209))) else (if b < 34 then (if b < 32 then 5612844709992495497638098 else (if b < 33 then 5810689863589151716549842 else 6197094761773026549920280)) else (if b < 35 then 5721054027359513332004054 else (if b < 36 then 5338792776741565503029041 else 6737466940679522235148113)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5645198118880351153358433 else (if b < 39 then 5638831846874797399211716 else 4575103530309765849455927)) else (if b < 41 then 4609568766743467041418175 else (if b < 42 then 5191521960035686465293805 else 5167542041281717610064971))) else (if b < 46 then (if b < 44 then 6368086872056598366054597 else (if b < 45 then 6921906611666140858226791 else 7758850090686975472910499)) else (if b < 48 then (if b < 47 then 4759117974532819888318215 else 4637239799410321373835882) else (if b < 49 then 4364471757786702743599767 else 6273187198694355451917407))))))

theorem alpha_row_115 : alphaRow 115 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 115 380000000000000000000000000 alphaValues115
  · intro b
    fin_cases b
    · exact alpha_part_115_0
    · exact alpha_part_115_1
    · exact alpha_part_115_2
    · exact alpha_part_115_3
    · exact alpha_part_115_4
    · exact alpha_part_115_5
    · exact alpha_part_115_6
    · exact alpha_part_115_7
    · exact alpha_part_115_8
    · exact alpha_part_115_9
    · exact alpha_part_115_10
    · exact alpha_part_115_11
    · exact alpha_part_115_12
    · exact alpha_part_115_13
    · exact alpha_part_115_14
    · exact alpha_part_115_15
    · exact alpha_part_115_16
    · exact alpha_part_115_17
    · exact alpha_part_115_18
    · exact alpha_part_115_19
    · exact alpha_part_115_20
    · exact alpha_part_115_21
    · exact alpha_part_115_22
    · exact alpha_part_115_23
    · exact alpha_part_115_24
    · exact alpha_part_115_25
    · exact alpha_part_115_26
    · exact alpha_part_115_27
    · exact alpha_part_115_28
    · exact alpha_part_115_29
    · exact alpha_part_115_30
    · exact alpha_part_115_31
    · exact alpha_part_115_32
    · exact alpha_part_115_33
    · exact alpha_part_115_34
    · exact alpha_part_115_35
    · exact alpha_part_115_36
    · exact alpha_part_115_37
    · exact alpha_part_115_38
    · exact alpha_part_115_39
    · exact alpha_part_115_40
    · exact alpha_part_115_41
    · exact alpha_part_115_42
    · exact alpha_part_115_43
    · exact alpha_part_115_44
    · exact alpha_part_115_45
    · exact alpha_part_115_46
    · exact alpha_part_115_47
    · exact alpha_part_115_48
    · exact alpha_part_115_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
