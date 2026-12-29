module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized113 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178198745861852238840919042 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_113 (col : Nat) : specialized113 col = jrNat 113 col := by
  rfl

def alphaSpecial113 (b : Nat) : Nat :=
  sumNat (fun j => (specialized113 (20*b+j) - if 113 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_113 (b : Nat) : alphaPart 113 b = alphaSpecial113 b := by
  unfold alphaPart alphaSpecial113
  simp only [specialized_correct_113]

theorem alpha_part_113_0 : alphaPart 113 0 = 4859502684262335539071061 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_1 : alphaPart 113 1 = 5366666187789137823604780 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_2 : alphaPart 113 2 = 5482235872656080746943930 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_3 : alphaPart 113 3 = 6809925206758295735500561 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_4 : alphaPart 113 4 = 4199017528381857238169998 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_5 : alphaPart 113 5 = 4034696106859809261836701 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_6 : alphaPart 113 6 = 5325760268258972457279564 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_7 : alphaPart 113 7 = 6150243795355635044450484 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_8 : alphaPart 113 8 = 3336314895659738776164884 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_9 : alphaPart 113 9 = 3647724739910980270741234 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_10 : alphaPart 113 10 = 5024875064543565675012005 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_11 : alphaPart 113 11 = 3208311558023305358160426 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_12 : alphaPart 113 12 = 4415563475822925474481304 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_13 : alphaPart 113 13 = 6503339598797705811753167 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_14 : alphaPart 113 14 = 4255002974709903640370880 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_15 : alphaPart 113 15 = 4512679707975040341419817 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_16 : alphaPart 113 16 = 4317648906908987915852990 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_17 : alphaPart 113 17 = 4843886046623539288935726 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_18 : alphaPart 113 18 = 3948763727017373727917630 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_19 : alphaPart 113 19 = 5281905843039236648649808 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_20 : alphaPart 113 20 = 4420847875791623473628302 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_21 : alphaPart 113 21 = 3542805600278558577653185 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_22 : alphaPart 113 22 = 4665299899238631183407270 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_23 : alphaPart 113 23 = 4138917042769451491766453 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_24 : alphaPart 113 24 = 4220274431368626967705753 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_25 : alphaPart 113 25 = 6377195287893908853419932 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_26 : alphaPart 113 26 = 5366470867589448777888946 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_27 : alphaPart 113 27 = 5080858558068275902261183 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_28 : alphaPart 113 28 = 6090973499338898456911150 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_29 : alphaPart 113 29 = 5323242956666515638177207 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_30 : alphaPart 113 30 = 6572300730633980586401313 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_31 : alphaPart 113 31 = 5350692177714171661197619 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_32 : alphaPart 113 32 = 4558161518167402492914974 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_33 : alphaPart 113 33 = 5256076734004106291322697 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_34 : alphaPart 113 34 = 4341178135805958604625289 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_35 : alphaPart 113 35 = 4682725150556908152723805 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_36 : alphaPart 113 36 = 5503233769007506356363367 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_37 : alphaPart 113 37 = 4836709322431552451902200 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_38 : alphaPart 113 38 = 4347661939277563652382046 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_39 : alphaPart 113 39 = 3541522170307971288320849 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_40 : alphaPart 113 40 = 4616518655839759753936352 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_41 : alphaPart 113 41 = 4514849534500940207252193 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_42 : alphaPart 113 42 = 3380759637892419688552003 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_43 : alphaPart 113 43 = 4758646813769511839712001 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_44 : alphaPart 113 44 = 6239102790626429814636719 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_45 : alphaPart 113 45 = 4325978632881825226727538 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_46 : alphaPart 113 46 = 4407206095930511002972467 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_47 : alphaPart 113 47 = 4941980835767850981043020 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_48 : alphaPart 113 48 = 3960205822191985660751903 := by
  rw [alpha_special_eq_113]
  decide +kernel
theorem alpha_part_113_49 : alphaPart 113 49 = 3772194835997636738951122 := by
  rw [alpha_special_eq_113]
  decide +kernel

def alphaValues113 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4859502684262335539071061 else (if b < 2 then 5366666187789137823604780 else 5482235872656080746943930)) else (if b < 4 then 6809925206758295735500561 else (if b < 5 then 4199017528381857238169998 else 4034696106859809261836701))) else (if b < 9 then (if b < 7 then 5325760268258972457279564 else (if b < 8 then 6150243795355635044450484 else 3336314895659738776164884)) else (if b < 10 then 3647724739910980270741234 else (if b < 11 then 5024875064543565675012005 else 3208311558023305358160426)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4415563475822925474481304 else (if b < 14 then 6503339598797705811753167 else 4255002974709903640370880)) else (if b < 16 then 4512679707975040341419817 else (if b < 17 then 4317648906908987915852990 else 4843886046623539288935726))) else (if b < 21 then (if b < 19 then 3948763727017373727917630 else (if b < 20 then 5281905843039236648649808 else 4420847875791623473628302)) else (if b < 23 then (if b < 22 then 3542805600278558577653185 else 4665299899238631183407270) else (if b < 24 then 4138917042769451491766453 else 4220274431368626967705753))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6377195287893908853419932 else (if b < 27 then 5366470867589448777888946 else 5080858558068275902261183)) else (if b < 29 then 6090973499338898456911150 else (if b < 30 then 5323242956666515638177207 else 6572300730633980586401313))) else (if b < 34 then (if b < 32 then 5350692177714171661197619 else (if b < 33 then 4558161518167402492914974 else 5256076734004106291322697)) else (if b < 35 then 4341178135805958604625289 else (if b < 36 then 4682725150556908152723805 else 5503233769007506356363367)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4836709322431552451902200 else (if b < 39 then 4347661939277563652382046 else 3541522170307971288320849)) else (if b < 41 then 4616518655839759753936352 else (if b < 42 then 4514849534500940207252193 else 3380759637892419688552003))) else (if b < 46 then (if b < 44 then 4758646813769511839712001 else (if b < 45 then 6239102790626429814636719 else 4325978632881825226727538)) else (if b < 48 then (if b < 47 then 4407206095930511002972467 else 4941980835767850981043020) else (if b < 49 then 3960205822191985660751903 else 3772194835997636738951122))))))

theorem alpha_row_113 : alphaRow 113 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 113 380000000000000000000000000 alphaValues113
  · intro b
    fin_cases b
    · exact alpha_part_113_0
    · exact alpha_part_113_1
    · exact alpha_part_113_2
    · exact alpha_part_113_3
    · exact alpha_part_113_4
    · exact alpha_part_113_5
    · exact alpha_part_113_6
    · exact alpha_part_113_7
    · exact alpha_part_113_8
    · exact alpha_part_113_9
    · exact alpha_part_113_10
    · exact alpha_part_113_11
    · exact alpha_part_113_12
    · exact alpha_part_113_13
    · exact alpha_part_113_14
    · exact alpha_part_113_15
    · exact alpha_part_113_16
    · exact alpha_part_113_17
    · exact alpha_part_113_18
    · exact alpha_part_113_19
    · exact alpha_part_113_20
    · exact alpha_part_113_21
    · exact alpha_part_113_22
    · exact alpha_part_113_23
    · exact alpha_part_113_24
    · exact alpha_part_113_25
    · exact alpha_part_113_26
    · exact alpha_part_113_27
    · exact alpha_part_113_28
    · exact alpha_part_113_29
    · exact alpha_part_113_30
    · exact alpha_part_113_31
    · exact alpha_part_113_32
    · exact alpha_part_113_33
    · exact alpha_part_113_34
    · exact alpha_part_113_35
    · exact alpha_part_113_36
    · exact alpha_part_113_37
    · exact alpha_part_113_38
    · exact alpha_part_113_39
    · exact alpha_part_113_40
    · exact alpha_part_113_41
    · exact alpha_part_113_42
    · exact alpha_part_113_43
    · exact alpha_part_113_44
    · exact alpha_part_113_45
    · exact alpha_part_113_46
    · exact alpha_part_113_47
    · exact alpha_part_113_48
    · exact alpha_part_113_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
