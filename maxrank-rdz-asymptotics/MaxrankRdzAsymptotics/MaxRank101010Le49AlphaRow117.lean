module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized117 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 180089238962189735808392951 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_117 (col : Nat) : specialized117 col = jrNat 117 col := by
  rfl

def alphaSpecial117 (b : Nat) : Nat :=
  sumNat (fun j => (specialized117 (20*b+j) - if 117 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_117 (b : Nat) : alphaPart 117 b = alphaSpecial117 b := by
  unfold alphaPart alphaSpecial117
  simp only [specialized_correct_117]

theorem alpha_part_117_0 : alphaPart 117 0 = 4150792918450490556674321 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_1 : alphaPart 117 1 = 5180842281499973063035379 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_2 : alphaPart 117 2 = 5971514050952516524890395 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_3 : alphaPart 117 3 = 5355948687548689432194750 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_4 : alphaPart 117 4 = 5870053384888003794483925 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_5 : alphaPart 117 5 = 5952622474964881976166261 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_6 : alphaPart 117 6 = 3639069855311561088328218 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_7 : alphaPart 117 7 = 5834511008603414763176435 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_8 : alphaPart 117 8 = 7073614474166322671351266 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_9 : alphaPart 117 9 = 4709742423795658166610418 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_10 : alphaPart 117 10 = 5217106247824662569375329 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_11 : alphaPart 117 11 = 4210010075659888676416312 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_12 : alphaPart 117 12 = 5224825566084847465114367 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_13 : alphaPart 117 13 = 4220791887958328236467276 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_14 : alphaPart 117 14 = 4831234476178258025070085 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_15 : alphaPart 117 15 = 3950677796964299756943746 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_16 : alphaPart 117 16 = 7032617679826307490420538 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_17 : alphaPart 117 17 = 5233961647504308635620093 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_18 : alphaPart 117 18 = 5655640563343302336387391 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_19 : alphaPart 117 19 = 5977362754780757084605116 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_20 : alphaPart 117 20 = 5227361057066959218493487 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_21 : alphaPart 117 21 = 3364025369805173398290791 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_22 : alphaPart 117 22 = 3921457550344233988695860 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_23 : alphaPart 117 23 = 5753071697098847847408004 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_24 : alphaPart 117 24 = 4839985941623849620024469 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_25 : alphaPart 117 25 = 5988020167789229637792579 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_26 : alphaPart 117 26 = 5899489577836478227549544 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_27 : alphaPart 117 27 = 5017940245965242034845078 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_28 : alphaPart 117 28 = 4384457993542958560539287 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_29 : alphaPart 117 29 = 5102226660983130447721408 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_30 : alphaPart 117 30 = 5225162534167510472858079 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_31 : alphaPart 117 31 = 5415884900875717711315282 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_32 : alphaPart 117 32 = 4956033920703503644967711 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_33 : alphaPart 117 33 = 3999730709753586351069292 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_34 : alphaPart 117 34 = 4388645643156917956506157 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_35 : alphaPart 117 35 = 6766701978950742711839790 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_36 : alphaPart 117 36 = 6649804215501342662079650 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_37 : alphaPart 117 37 = 5479067630217158573575129 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_38 : alphaPart 117 38 = 4338002271303194693700932 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_39 : alphaPart 117 39 = 5806538489240674349519384 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_40 : alphaPart 117 40 = 4111930239236735895717758 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_41 : alphaPart 117 41 = 4137392442093439951487236 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_42 : alphaPart 117 42 = 4398966644976301099049685 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_43 : alphaPart 117 43 = 6486456962441387840713814 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_44 : alphaPart 117 44 = 3890230225466251685549212 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_45 : alphaPart 117 45 = 4949966069253894385277000 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_46 : alphaPart 117 46 = 4231115190947161911057013 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_47 : alphaPart 117 47 = 5853289222304747132989851 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_48 : alphaPart 117 48 = 4320552892234901086603383 := by
  rw [alpha_special_eq_117]
  decide +kernel
theorem alpha_part_117_49 : alphaPart 117 49 = 5477416648177839771401014 := by
  rw [alpha_special_eq_117]
  decide +kernel

def alphaValues117 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4150792918450490556674321 else (if b < 2 then 5180842281499973063035379 else 5971514050952516524890395)) else (if b < 4 then 5355948687548689432194750 else (if b < 5 then 5870053384888003794483925 else 5952622474964881976166261))) else (if b < 9 then (if b < 7 then 3639069855311561088328218 else (if b < 8 then 5834511008603414763176435 else 7073614474166322671351266)) else (if b < 10 then 4709742423795658166610418 else (if b < 11 then 5217106247824662569375329 else 4210010075659888676416312)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5224825566084847465114367 else (if b < 14 then 4220791887958328236467276 else 4831234476178258025070085)) else (if b < 16 then 3950677796964299756943746 else (if b < 17 then 7032617679826307490420538 else 5233961647504308635620093))) else (if b < 21 then (if b < 19 then 5655640563343302336387391 else (if b < 20 then 5977362754780757084605116 else 5227361057066959218493487)) else (if b < 23 then (if b < 22 then 3364025369805173398290791 else 3921457550344233988695860) else (if b < 24 then 5753071697098847847408004 else 4839985941623849620024469))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5988020167789229637792579 else (if b < 27 then 5899489577836478227549544 else 5017940245965242034845078)) else (if b < 29 then 4384457993542958560539287 else (if b < 30 then 5102226660983130447721408 else 5225162534167510472858079))) else (if b < 34 then (if b < 32 then 5415884900875717711315282 else (if b < 33 then 4956033920703503644967711 else 3999730709753586351069292)) else (if b < 35 then 4388645643156917956506157 else (if b < 36 then 6766701978950742711839790 else 6649804215501342662079650)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5479067630217158573575129 else (if b < 39 then 4338002271303194693700932 else 5806538489240674349519384)) else (if b < 41 then 4111930239236735895717758 else (if b < 42 then 4137392442093439951487236 else 4398966644976301099049685))) else (if b < 46 then (if b < 44 then 6486456962441387840713814 else (if b < 45 then 3890230225466251685549212 else 4949966069253894385277000)) else (if b < 48 then (if b < 47 then 4231115190947161911057013 else 5853289222304747132989851) else (if b < 49 then 4320552892234901086603383 else 5477416648177839771401014))))))

theorem alpha_row_117 : alphaRow 117 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 117 380000000000000000000000000 alphaValues117
  · intro b
    fin_cases b
    · exact alpha_part_117_0
    · exact alpha_part_117_1
    · exact alpha_part_117_2
    · exact alpha_part_117_3
    · exact alpha_part_117_4
    · exact alpha_part_117_5
    · exact alpha_part_117_6
    · exact alpha_part_117_7
    · exact alpha_part_117_8
    · exact alpha_part_117_9
    · exact alpha_part_117_10
    · exact alpha_part_117_11
    · exact alpha_part_117_12
    · exact alpha_part_117_13
    · exact alpha_part_117_14
    · exact alpha_part_117_15
    · exact alpha_part_117_16
    · exact alpha_part_117_17
    · exact alpha_part_117_18
    · exact alpha_part_117_19
    · exact alpha_part_117_20
    · exact alpha_part_117_21
    · exact alpha_part_117_22
    · exact alpha_part_117_23
    · exact alpha_part_117_24
    · exact alpha_part_117_25
    · exact alpha_part_117_26
    · exact alpha_part_117_27
    · exact alpha_part_117_28
    · exact alpha_part_117_29
    · exact alpha_part_117_30
    · exact alpha_part_117_31
    · exact alpha_part_117_32
    · exact alpha_part_117_33
    · exact alpha_part_117_34
    · exact alpha_part_117_35
    · exact alpha_part_117_36
    · exact alpha_part_117_37
    · exact alpha_part_117_38
    · exact alpha_part_117_39
    · exact alpha_part_117_40
    · exact alpha_part_117_41
    · exact alpha_part_117_42
    · exact alpha_part_117_43
    · exact alpha_part_117_44
    · exact alpha_part_117_45
    · exact alpha_part_117_46
    · exact alpha_part_117_47
    · exact alpha_part_117_48
    · exact alpha_part_117_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
