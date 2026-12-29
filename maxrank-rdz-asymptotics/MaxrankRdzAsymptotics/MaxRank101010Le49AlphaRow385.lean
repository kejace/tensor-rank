module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized385 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r3 col / rDen col % 65536) + 1254711190634683869029936 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r13 col / rDen col % 65536) + 1212407716139569138941840 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r23 col / rDen col % 65536) + 1287795454470958242160660 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r33 col / rDen col % 65536) + 1243719725782952178692194 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r43 col / rDen col % 65536) + 1193568206404064308105239 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r53 col / rDen col % 65536) + 1304545846795956648334476 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r63 col / rDen col % 65536) + 1330802360483402603961088 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r73 col / rDen col % 65536) + 1227707671519125685913334 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r83 col / rDen col % 65536) + 1203325957995940894777541 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r93 col / rDen col % 65536) + 963228960279976648746838 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r103 col / rDen col % 65536) + 1181002093822508405226052 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r113 col / rDen col % 65536) + 1178503369159400750307776 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r123 col / rDen col % 65536) + 1151426889599586838369851 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r133 col / rDen col % 65536) + 1359271206459912373049664 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r143 col / rDen col % 65536) + 1196700952892516938062328 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r153 col / rDen col % 65536) + 1329503893286269477692118 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r163 col / rDen col % 65536) + 1349062620379217204100376 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r173 col / rDen col % 65536) + 1281994208085535452822196 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r183 col / rDen col % 65536) + 1169716553497010808573298 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r193 col / rDen col % 65536) + 1210523801377297889903046 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r203 col / rDen col % 65536) + 984013832756587759125418 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r213 col / rDen col % 65536) + 1168036239277723886394712 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r223 col / rDen col % 65536) + 1204656379200143425609428 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r233 col / rDen col % 65536) + 1215368359714636762732120 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r243 col / rDen col % 65536) + 1170705922724945589371161 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r253 col / rDen col % 65536) + 1252751558233721832378760 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r263 col / rDen col % 65536) + 836378033325527014081855 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r273 col / rDen col % 65536) + 1228815655344294839373126 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r283 col / rDen col % 65536) + 1163455681078387607795491 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r293 col / rDen col % 65536) + 1023287505626894762152328 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r303 col / rDen col % 65536) + 1213815808419108244521556 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r313 col / rDen col % 65536) + 1278503778675420765257908 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r323 col / rDen col % 65536) + 1201947471771647694686656 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r333 col / rDen col % 65536) + 1229528017821578281402658 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r343 col / rDen col % 65536) + 1391455199986907998590326 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r353 col / rDen col % 65536) + 1229468828813855148540308 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r363 col / rDen col % 65536) + 1199817244438900622293432 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r373 col / rDen col % 65536) + 1147001757906237840143291 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r383 col / rDen col % 65536) + 1267167730737190221089819 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r393 col / rDen col % 65536) + 1205631410191389159284000 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r403 col / rDen col % 65536) + 1089332758876495154553376 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r413 col / rDen col % 65536) + 1172873602881477266457052 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r423 col / rDen col % 65536) + 1188356288151476614728731 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r433 col / rDen col % 65536) + 1137953487018054651687284 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r443 col / rDen col % 65536) + 1169580589052511294443389 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r453 col / rDen col % 65536) + 1308750255651453151462195 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r463 col / rDen col % 65536) + 1218044753819202027734489 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r473 col / rDen col % 65536) + 1292841440813095124644624 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r483 col / rDen col % 65536) + 1094732537440641386935836 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178924660855254123359732621 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_385 (col : Nat) : specialized385 col = jrNat 385 col := by
  rfl

def alphaSpecial385 (b : Nat) : Nat :=
  sumNat (fun j => (specialized385 (20*b+j) - if 385 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_385 (b : Nat) : alphaPart 385 b = alphaSpecial385 b := by
  unfold alphaPart alphaSpecial385
  simp only [specialized_correct_385]

theorem alpha_part_385_0 : alphaPart 385 0 = 6670117820591605169655239 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_1 : alphaPart 385 1 = 6141929769614885686039638 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_2 : alphaPart 385 2 = 5947143705934434531484690 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_3 : alphaPart 385 3 = 5928842996622887296734950 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_4 : alphaPart 385 4 = 5740798807208262146283810 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_5 : alphaPart 385 5 = 6359542706588431060312615 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_6 : alphaPart 385 6 = 3869880222897996486410874 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_7 : alphaPart 385 7 = 5685856925094420693997960 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_8 : alphaPart 385 8 = 7913180836548016136515828 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_9 : alphaPart 385 9 = 7256622051589669980742074 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_10 : alphaPart 385 10 = 7602327172711155508404686 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_11 : alphaPart 385 11 = 5420565991485900151314500 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_12 : alphaPart 385 12 = 5626871791274988060310628 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_13 : alphaPart 385 13 = 5154887227615024839098071 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_14 : alphaPart 385 14 = 6065554211695293157709057 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_15 : alphaPart 385 15 = 5595586694547569789012663 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_16 : alphaPart 385 16 = 5417646340548591790412965 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_17 : alphaPart 385 17 = 5735129102310571210629191 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_18 : alphaPart 385 18 = 5530503492007819438711400 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_19 : alphaPart 385 19 = 7502169357544743057146104 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_20 : alphaPart 385 20 = 6690199115042789644607432 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_21 : alphaPart 385 21 = 6366015708540132551710624 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_22 : alphaPart 385 22 = 5922159952449748572177381 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_23 : alphaPart 385 23 = 6445169401385101757329673 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_24 : alphaPart 385 24 = 4292141246995370276612848 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_25 : alphaPart 385 25 = 4489523377314219608885745 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_26 : alphaPart 385 26 = 5502393168979998935278893 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_27 : alphaPart 385 27 = 5464689201729713169234554 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_28 : alphaPart 385 28 = 5234560486379944744662136 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_29 : alphaPart 385 29 = 5896464409546525767751531 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_30 : alphaPart 385 30 = 4897872832222389569628686 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_31 : alphaPart 385 31 = 5912397989583860202408561 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_32 : alphaPart 385 32 = 6952307197062134827932615 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_33 : alphaPart 385 33 = 5922299305519129657087057 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_34 : alphaPart 385 34 = 4620498143093029347217255 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_35 : alphaPart 385 35 = 6652779795867336065830472 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_36 : alphaPart 385 36 = 6174916428716776592282612 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_37 : alphaPart 385 37 = 5941183273597612356218331 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_38 : alphaPart 385 38 = 6613071971222720099243759 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_39 : alphaPart 385 39 = 5279490318708816786723304 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_40 : alphaPart 385 40 = 6151503592171608140251189 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_41 : alphaPart 385 41 = 6936388270456836993258680 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_42 : alphaPart 385 42 = 4234667849000140575661965 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_43 : alphaPart 385 43 = 6059359538750246619091839 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_44 : alphaPart 385 44 = 6904089780224894273038954 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_45 : alphaPart 385 45 = 4166386778864391159976385 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_46 : alphaPart 385 46 = 5425714338125592139274109 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_47 : alphaPart 385 47 = 6614156405263331860100951 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_48 : alphaPart 385 48 = 6593774378215629795208805 := by
  rw [alpha_special_eq_385]
  decide +kernel
theorem alpha_part_385_49 : alphaPart 385 49 = 5613907878638870516723414 := by
  rw [alpha_special_eq_385]
  decide +kernel

def alphaValues385 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6670117820591605169655239 else (if b < 2 then 6141929769614885686039638 else 5947143705934434531484690)) else (if b < 4 then 5928842996622887296734950 else (if b < 5 then 5740798807208262146283810 else 6359542706588431060312615))) else (if b < 9 then (if b < 7 then 3869880222897996486410874 else (if b < 8 then 5685856925094420693997960 else 7913180836548016136515828)) else (if b < 10 then 7256622051589669980742074 else (if b < 11 then 7602327172711155508404686 else 5420565991485900151314500)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5626871791274988060310628 else (if b < 14 then 5154887227615024839098071 else 6065554211695293157709057)) else (if b < 16 then 5595586694547569789012663 else (if b < 17 then 5417646340548591790412965 else 5735129102310571210629191))) else (if b < 21 then (if b < 19 then 5530503492007819438711400 else (if b < 20 then 7502169357544743057146104 else 6690199115042789644607432)) else (if b < 23 then (if b < 22 then 6366015708540132551710624 else 5922159952449748572177381) else (if b < 24 then 6445169401385101757329673 else 4292141246995370276612848))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4489523377314219608885745 else (if b < 27 then 5502393168979998935278893 else 5464689201729713169234554)) else (if b < 29 then 5234560486379944744662136 else (if b < 30 then 5896464409546525767751531 else 4897872832222389569628686))) else (if b < 34 then (if b < 32 then 5912397989583860202408561 else (if b < 33 then 6952307197062134827932615 else 5922299305519129657087057)) else (if b < 35 then 4620498143093029347217255 else (if b < 36 then 6652779795867336065830472 else 6174916428716776592282612)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5941183273597612356218331 else (if b < 39 then 6613071971222720099243759 else 5279490318708816786723304)) else (if b < 41 then 6151503592171608140251189 else (if b < 42 then 6936388270456836993258680 else 4234667849000140575661965))) else (if b < 46 then (if b < 44 then 6059359538750246619091839 else (if b < 45 then 6904089780224894273038954 else 4166386778864391159976385)) else (if b < 48 then (if b < 47 then 5425714338125592139274109 else 6614156405263331860100951) else (if b < 49 then 6593774378215629795208805 else 5613907878638870516723414))))))

theorem alpha_row_385 : alphaRow 385 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 385 380000000000000000000000000 alphaValues385
  · intro b
    fin_cases b
    · exact alpha_part_385_0
    · exact alpha_part_385_1
    · exact alpha_part_385_2
    · exact alpha_part_385_3
    · exact alpha_part_385_4
    · exact alpha_part_385_5
    · exact alpha_part_385_6
    · exact alpha_part_385_7
    · exact alpha_part_385_8
    · exact alpha_part_385_9
    · exact alpha_part_385_10
    · exact alpha_part_385_11
    · exact alpha_part_385_12
    · exact alpha_part_385_13
    · exact alpha_part_385_14
    · exact alpha_part_385_15
    · exact alpha_part_385_16
    · exact alpha_part_385_17
    · exact alpha_part_385_18
    · exact alpha_part_385_19
    · exact alpha_part_385_20
    · exact alpha_part_385_21
    · exact alpha_part_385_22
    · exact alpha_part_385_23
    · exact alpha_part_385_24
    · exact alpha_part_385_25
    · exact alpha_part_385_26
    · exact alpha_part_385_27
    · exact alpha_part_385_28
    · exact alpha_part_385_29
    · exact alpha_part_385_30
    · exact alpha_part_385_31
    · exact alpha_part_385_32
    · exact alpha_part_385_33
    · exact alpha_part_385_34
    · exact alpha_part_385_35
    · exact alpha_part_385_36
    · exact alpha_part_385_37
    · exact alpha_part_385_38
    · exact alpha_part_385_39
    · exact alpha_part_385_40
    · exact alpha_part_385_41
    · exact alpha_part_385_42
    · exact alpha_part_385_43
    · exact alpha_part_385_44
    · exact alpha_part_385_45
    · exact alpha_part_385_46
    · exact alpha_part_385_47
    · exact alpha_part_385_48
    · exact alpha_part_385_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
