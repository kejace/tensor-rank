module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized118 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178369251474350704482756827 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_118 (col : Nat) : specialized118 col = jrNat 118 col := by
  rfl

def alphaSpecial118 (b : Nat) : Nat :=
  sumNat (fun j => (specialized118 (20*b+j) - if 118 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_118 (b : Nat) : alphaPart 118 b = alphaSpecial118 b := by
  unfold alphaPart alphaSpecial118
  simp only [specialized_correct_118]

theorem alpha_part_118_0 : alphaPart 118 0 = 3965842346879422388837788 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_1 : alphaPart 118 1 = 6324836806536684861156380 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_2 : alphaPart 118 2 = 4063787488332785420903686 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_3 : alphaPart 118 3 = 5581676953687064609748789 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_4 : alphaPart 118 4 = 4692770119843400731304824 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_5 : alphaPart 118 5 = 4042830673394545010532197 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_6 : alphaPart 118 6 = 6446069913728785013470147 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_7 : alphaPart 118 7 = 5839038017979618129535629 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_8 : alphaPart 118 8 = 5658633286921198484310302 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_9 : alphaPart 118 9 = 7078759599985199374635821 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_10 : alphaPart 118 10 = 5777579049196921605207673 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_11 : alphaPart 118 11 = 4945231921555371012797281 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_12 : alphaPart 118 12 = 3952593779177248175422006 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_13 : alphaPart 118 13 = 5697637763517720474825620 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_14 : alphaPart 118 14 = 4744961610265018040807541 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_15 : alphaPart 118 15 = 6800388947472601536400503 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_16 : alphaPart 118 16 = 4505460728955726629859685 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_17 : alphaPart 118 17 = 6187325740821590639088483 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_18 : alphaPart 118 18 = 6492133225070245240048194 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_19 : alphaPart 118 19 = 6654233368461253001065798 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_20 : alphaPart 118 20 = 4931692180786142005675597 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_21 : alphaPart 118 21 = 5515021258169170290139529 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_22 : alphaPart 118 22 = 4547066100256625057123497 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_23 : alphaPart 118 23 = 4429327479674399964055132 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_24 : alphaPart 118 24 = 7306804746457063980629508 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_25 : alphaPart 118 25 = 4877636345445124738408986 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_26 : alphaPart 118 26 = 5115711727073686099282709 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_27 : alphaPart 118 27 = 6129541957738235439782184 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_28 : alphaPart 118 28 = 6052335283523576768778901 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_29 : alphaPart 118 29 = 6055081025100430149369567 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_30 : alphaPart 118 30 = 6654711225299279371328754 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_31 : alphaPart 118 31 = 6460117602886321937574914 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_32 : alphaPart 118 32 = 7099129677730682634939386 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_33 : alphaPart 118 33 = 5252864722828211941520700 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_34 : alphaPart 118 34 = 4960432281174755685156065 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_35 : alphaPart 118 35 = 5898567187373817947122988 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_36 : alphaPart 118 36 = 5012106276338285980819273 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_37 : alphaPart 118 37 = 5241224556080689129851761 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_38 : alphaPart 118 38 = 5860972192688298264631882 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_39 : alphaPart 118 39 = 4898086764288132096749288 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_40 : alphaPart 118 40 = 4980333415396959363281374 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_41 : alphaPart 118 41 = 4675768438311216165010513 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_42 : alphaPart 118 42 = 5585872055846228911104115 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_43 : alphaPart 118 43 = 5164450322227751153139277 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_44 : alphaPart 118 44 = 6847438057061363855595575 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_45 : alphaPart 118 45 = 5201820366094556236487297 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_46 : alphaPart 118 46 = 5354185396156697228755847 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_47 : alphaPart 118 47 = 4160543248109475189617615 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_48 : alphaPart 118 48 = 5221401624897193918335781 := by
  rw [alpha_special_eq_118]
  decide +kernel
theorem alpha_part_118_49 : alphaPart 118 49 = 5285086212979169298090297 := by
  rw [alpha_special_eq_118]
  decide +kernel

def alphaValues118 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3965842346879422388837788 else (if b < 2 then 6324836806536684861156380 else 4063787488332785420903686)) else (if b < 4 then 5581676953687064609748789 else (if b < 5 then 4692770119843400731304824 else 4042830673394545010532197))) else (if b < 9 then (if b < 7 then 6446069913728785013470147 else (if b < 8 then 5839038017979618129535629 else 5658633286921198484310302)) else (if b < 10 then 7078759599985199374635821 else (if b < 11 then 5777579049196921605207673 else 4945231921555371012797281)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3952593779177248175422006 else (if b < 14 then 5697637763517720474825620 else 4744961610265018040807541)) else (if b < 16 then 6800388947472601536400503 else (if b < 17 then 4505460728955726629859685 else 6187325740821590639088483))) else (if b < 21 then (if b < 19 then 6492133225070245240048194 else (if b < 20 then 6654233368461253001065798 else 4931692180786142005675597)) else (if b < 23 then (if b < 22 then 5515021258169170290139529 else 4547066100256625057123497) else (if b < 24 then 4429327479674399964055132 else 7306804746457063980629508))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4877636345445124738408986 else (if b < 27 then 5115711727073686099282709 else 6129541957738235439782184)) else (if b < 29 then 6052335283523576768778901 else (if b < 30 then 6055081025100430149369567 else 6654711225299279371328754))) else (if b < 34 then (if b < 32 then 6460117602886321937574914 else (if b < 33 then 7099129677730682634939386 else 5252864722828211941520700)) else (if b < 35 then 4960432281174755685156065 else (if b < 36 then 5898567187373817947122988 else 5012106276338285980819273)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5241224556080689129851761 else (if b < 39 then 5860972192688298264631882 else 4898086764288132096749288)) else (if b < 41 then 4980333415396959363281374 else (if b < 42 then 4675768438311216165010513 else 5585872055846228911104115))) else (if b < 46 then (if b < 44 then 5164450322227751153139277 else (if b < 45 then 6847438057061363855595575 else 5201820366094556236487297)) else (if b < 48 then (if b < 47 then 5354185396156697228755847 else 4160543248109475189617615) else (if b < 49 then 5221401624897193918335781 else 5285086212979169298090297))))))

theorem alpha_row_118 : alphaRow 118 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 118 380000000000000000000000000 alphaValues118
  · intro b
    fin_cases b
    · exact alpha_part_118_0
    · exact alpha_part_118_1
    · exact alpha_part_118_2
    · exact alpha_part_118_3
    · exact alpha_part_118_4
    · exact alpha_part_118_5
    · exact alpha_part_118_6
    · exact alpha_part_118_7
    · exact alpha_part_118_8
    · exact alpha_part_118_9
    · exact alpha_part_118_10
    · exact alpha_part_118_11
    · exact alpha_part_118_12
    · exact alpha_part_118_13
    · exact alpha_part_118_14
    · exact alpha_part_118_15
    · exact alpha_part_118_16
    · exact alpha_part_118_17
    · exact alpha_part_118_18
    · exact alpha_part_118_19
    · exact alpha_part_118_20
    · exact alpha_part_118_21
    · exact alpha_part_118_22
    · exact alpha_part_118_23
    · exact alpha_part_118_24
    · exact alpha_part_118_25
    · exact alpha_part_118_26
    · exact alpha_part_118_27
    · exact alpha_part_118_28
    · exact alpha_part_118_29
    · exact alpha_part_118_30
    · exact alpha_part_118_31
    · exact alpha_part_118_32
    · exact alpha_part_118_33
    · exact alpha_part_118_34
    · exact alpha_part_118_35
    · exact alpha_part_118_36
    · exact alpha_part_118_37
    · exact alpha_part_118_38
    · exact alpha_part_118_39
    · exact alpha_part_118_40
    · exact alpha_part_118_41
    · exact alpha_part_118_42
    · exact alpha_part_118_43
    · exact alpha_part_118_44
    · exact alpha_part_118_45
    · exact alpha_part_118_46
    · exact alpha_part_118_47
    · exact alpha_part_118_48
    · exact alpha_part_118_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
