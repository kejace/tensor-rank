module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized785 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r7 col / rDen col % 65536) + 1140067624427448726488596 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r17 col / rDen col % 65536) + 1203945660819879754108304 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r27 col / rDen col % 65536) + 1045443203199207441804440 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r37 col / rDen col % 65536) + 1159645718945436885213832 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r47 col / rDen col % 65536) + 1340454897924980180944503 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r57 col / rDen col % 65536) + 1291230812558796436055796 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r67 col / rDen col % 65536) + 1346713188951189292532182 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r77 col / rDen col % 65536) + 1213634124086350065887004 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r87 col / rDen col % 65536) + 1216296975260090749440528 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r97 col / rDen col % 65536) + 1213676671296998170342930 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r107 col / rDen col % 65536) + 1211263281600133978854337 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r117 col / rDen col % 65536) + 1211331893587597519579776 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r127 col / rDen col % 65536) + 1211459873503207584378246 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r137 col / rDen col % 65536) + 1361974718498776453997120 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r147 col / rDen col % 65536) + 1279029311411700581569816 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r157 col / rDen col % 65536) + 1228978694673183094721804 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r167 col / rDen col % 65536) + 1120986756765842703297206 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r177 col / rDen col % 65536) + 1187918381558683586477680 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r187 col / rDen col % 65536) + 1305953442677078298109174 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r197 col / rDen col % 65536) + 1273095443926417386671596 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r207 col / rDen col % 65536) + 1219220457769353045362478 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r217 col / rDen col % 65536) + 1246151740309723154349344 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r227 col / rDen col % 65536) + 1311645440093459733212336 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r237 col / rDen col % 65536) + 1016752696606606427304904 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r247 col / rDen col % 65536) + 1283716196673285140798141 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r257 col / rDen col % 65536) + 1228384897001171740183384 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r267 col / rDen col % 65536) + 1152565143510126840920937 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r277 col / rDen col % 65536) + 1186387973936897497749626 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r287 col / rDen col % 65536) + 1202795273194189314549061 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r297 col / rDen col % 65536) + 1246374752577189986117632 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r307 col / rDen col % 65536) + 1244128723465686800193376 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r317 col / rDen col % 65536) + 1310260761540905335717315 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r327 col / rDen col % 65536) + 1131221753567393034670752 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r337 col / rDen col % 65536) + 1175882856341146565287234 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r347 col / rDen col % 65536) + 1303147815208481034380576 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r357 col / rDen col % 65536) + 1184288989638312535964384 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r367 col / rDen col % 65536) + 1218789216921446869299916 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r377 col / rDen col % 65536) + 1313353686366998878359028 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r387 col / rDen col % 65536) + 1160402678138319781400808 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r397 col / rDen col % 65536) + 1210766582533839407338784 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r407 col / rDen col % 65536) + 1000475216554582807278592 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r417 col / rDen col % 65536) + 985189445079550971094900 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r427 col / rDen col % 65536) + 1177236807298112685907075 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r437 col / rDen col % 65536) + 1331542676302725345093969 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r447 col / rDen col % 65536) + 1395534242841675864913777 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r457 col / rDen col % 65536) + 1215699907912484075963074 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r467 col / rDen col % 65536) + 1210278487543620987033530 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r477 col / rDen col % 65536) + 1284318493404592637933278 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r487 col / rDen col % 65536) + 1140137340002612507270056 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178575546880111494382200452 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_785 (col : Nat) : specialized785 col = jrNat 785 col := by
  rfl

def alphaSpecial785 (b : Nat) : Nat :=
  sumNat (fun j => (specialized785 (20*b+j) - if 785 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_785 (b : Nat) : alphaPart 785 b = alphaSpecial785 b := by
  unfold alphaPart alphaSpecial785
  simp only [specialized_correct_785]

theorem alpha_part_785_0 : alphaPart 785 0 = 5552838331016212122082035 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_1 : alphaPart 785 1 = 6197772086654966851951346 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_2 : alphaPart 785 2 = 5525866894199889470002332 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_3 : alphaPart 785 3 = 4650359919528453362966634 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_4 : alphaPart 785 4 = 4695918915465626482695480 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_5 : alphaPart 785 5 = 6039982551647613865318196 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_6 : alphaPart 785 6 = 5270494280265374556310523 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_7 : alphaPart 785 7 = 4943577744283131456207088 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_8 : alphaPart 785 8 = 5668247930689910193270171 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_9 : alphaPart 785 9 = 5406236605031519552963117 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_10 : alphaPart 785 10 = 4451123660764468387148260 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_11 : alphaPart 785 11 = 6118089355001487517366448 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_12 : alphaPart 785 12 = 7474987100258636731418354 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_13 : alphaPart 785 13 = 6143380494774701125473999 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_14 : alphaPart 785 14 = 4077460489975700900580713 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_15 : alphaPart 785 15 = 5949300782217837168902251 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_16 : alphaPart 785 16 = 5544090104776831058774088 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_17 : alphaPart 785 17 = 5126437838393253988187076 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_18 : alphaPart 785 18 = 5269885928948767167568656 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_19 : alphaPart 785 19 = 7335358384965804755791517 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_20 : alphaPart 785 20 = 4981355389592055304369715 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_21 : alphaPart 785 21 = 5561592549553145552547091 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_22 : alphaPart 785 22 = 5534163508148595383308003 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_23 : alphaPart 785 23 = 6637303702221192067541018 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_24 : alphaPart 785 24 = 4807634675742515878965961 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_25 : alphaPart 785 25 = 6660776239041279550188610 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_26 : alphaPart 785 26 = 6043115637722743111309887 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_27 : alphaPart 785 27 = 4888636957380921316620789 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_28 : alphaPart 785 28 = 4639943559216300205204083 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_29 : alphaPart 785 29 = 5639460299474938440811987 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_30 : alphaPart 785 30 = 5797873108168728364214593 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_31 : alphaPart 785 31 = 6424710190968681256084315 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_32 : alphaPart 785 32 = 6399081271203672598480922 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_33 : alphaPart 785 33 = 4940638261960407556409362 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_34 : alphaPart 785 34 = 5570791233197063948048558 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_35 : alphaPart 785 35 = 4859045063256660417355711 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_36 : alphaPart 785 36 = 4850117430547374044808550 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_37 : alphaPart 785 37 = 5834097074703345822454567 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_38 : alphaPart 785 38 = 6249337426576654410924126 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_39 : alphaPart 785 39 = 3422547913548232973110451 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_40 : alphaPart 785 40 = 6236319360891364735905985 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_41 : alphaPart 785 41 = 5785218977844436597221302 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_42 : alphaPart 785 42 = 6272956414338336584340522 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_43 : alphaPart 785 43 = 6823813217721857888530280 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_44 : alphaPart 785 44 = 3837957346698016834418094 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_45 : alphaPart 785 45 = 6219761207766396968378068 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_46 : alphaPart 785 46 = 6032779679563554467914818 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_47 : alphaPart 785 47 = 5994513330357811414633290 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_48 : alphaPart 785 48 = 5436345297951975068921335 := by
  rw [alpha_special_eq_785]
  decide +kernel
theorem alpha_part_785_49 : alphaPart 785 49 = 6988378774789090792171653 := by
  rw [alpha_special_eq_785]
  decide +kernel

def alphaValues785 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5552838331016212122082035 else (if b < 2 then 6197772086654966851951346 else 5525866894199889470002332)) else (if b < 4 then 4650359919528453362966634 else (if b < 5 then 4695918915465626482695480 else 6039982551647613865318196))) else (if b < 9 then (if b < 7 then 5270494280265374556310523 else (if b < 8 then 4943577744283131456207088 else 5668247930689910193270171)) else (if b < 10 then 5406236605031519552963117 else (if b < 11 then 4451123660764468387148260 else 6118089355001487517366448)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7474987100258636731418354 else (if b < 14 then 6143380494774701125473999 else 4077460489975700900580713)) else (if b < 16 then 5949300782217837168902251 else (if b < 17 then 5544090104776831058774088 else 5126437838393253988187076))) else (if b < 21 then (if b < 19 then 5269885928948767167568656 else (if b < 20 then 7335358384965804755791517 else 4981355389592055304369715)) else (if b < 23 then (if b < 22 then 5561592549553145552547091 else 5534163508148595383308003) else (if b < 24 then 6637303702221192067541018 else 4807634675742515878965961))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6660776239041279550188610 else (if b < 27 then 6043115637722743111309887 else 4888636957380921316620789)) else (if b < 29 then 4639943559216300205204083 else (if b < 30 then 5639460299474938440811987 else 5797873108168728364214593))) else (if b < 34 then (if b < 32 then 6424710190968681256084315 else (if b < 33 then 6399081271203672598480922 else 4940638261960407556409362)) else (if b < 35 then 5570791233197063948048558 else (if b < 36 then 4859045063256660417355711 else 4850117430547374044808550)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5834097074703345822454567 else (if b < 39 then 6249337426576654410924126 else 3422547913548232973110451)) else (if b < 41 then 6236319360891364735905985 else (if b < 42 then 5785218977844436597221302 else 6272956414338336584340522))) else (if b < 46 then (if b < 44 then 6823813217721857888530280 else (if b < 45 then 3837957346698016834418094 else 6219761207766396968378068)) else (if b < 48 then (if b < 47 then 6032779679563554467914818 else 5994513330357811414633290) else (if b < 49 then 5436345297951975068921335 else 6988378774789090792171653))))))

theorem alpha_row_785 : alphaRow 785 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 785 380000000000000000000000000 alphaValues785
  · intro b
    fin_cases b
    · exact alpha_part_785_0
    · exact alpha_part_785_1
    · exact alpha_part_785_2
    · exact alpha_part_785_3
    · exact alpha_part_785_4
    · exact alpha_part_785_5
    · exact alpha_part_785_6
    · exact alpha_part_785_7
    · exact alpha_part_785_8
    · exact alpha_part_785_9
    · exact alpha_part_785_10
    · exact alpha_part_785_11
    · exact alpha_part_785_12
    · exact alpha_part_785_13
    · exact alpha_part_785_14
    · exact alpha_part_785_15
    · exact alpha_part_785_16
    · exact alpha_part_785_17
    · exact alpha_part_785_18
    · exact alpha_part_785_19
    · exact alpha_part_785_20
    · exact alpha_part_785_21
    · exact alpha_part_785_22
    · exact alpha_part_785_23
    · exact alpha_part_785_24
    · exact alpha_part_785_25
    · exact alpha_part_785_26
    · exact alpha_part_785_27
    · exact alpha_part_785_28
    · exact alpha_part_785_29
    · exact alpha_part_785_30
    · exact alpha_part_785_31
    · exact alpha_part_785_32
    · exact alpha_part_785_33
    · exact alpha_part_785_34
    · exact alpha_part_785_35
    · exact alpha_part_785_36
    · exact alpha_part_785_37
    · exact alpha_part_785_38
    · exact alpha_part_785_39
    · exact alpha_part_785_40
    · exact alpha_part_785_41
    · exact alpha_part_785_42
    · exact alpha_part_785_43
    · exact alpha_part_785_44
    · exact alpha_part_785_45
    · exact alpha_part_785_46
    · exact alpha_part_785_47
    · exact alpha_part_785_48
    · exact alpha_part_785_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
