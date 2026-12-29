module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized169 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1081495067439044207509156 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r989 col / rDen col % 65536))) + (1223361517504908780486306 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r999 col / rDen col % 65536))) + (1226154815687527347485091 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1009 col / rDen col % 65536))) + (1020102432069874983511145 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1019 col / rDen col % 65536))) + (1276216764043579801667223 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1029 col / rDen col % 65536))) + (1046468601071162494599568 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1039 col / rDen col % 65536))) + (1225635166923998675820830 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1049 col / rDen col % 65536))) + (1195219889581349629479406 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1059 col / rDen col % 65536))) + (1428344870216603456267696 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1069 col / rDen col % 65536))) + (1218029137893651291996466 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1079 col / rDen col % 65536))) + (1226277135396258013110874 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1089 col / rDen col % 65536))) + (1188168636400367308575406 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1099 col / rDen col % 65536))) + (1156852508875519107421774 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1109 col / rDen col % 65536))) + (1233287683921742828317090 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1119 col / rDen col % 65536))) + (1231665100018888846349476 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1129 col / rDen col % 65536))) + (1178355858003571272585088 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1139 col / rDen col % 65536))) + (1359634435582254009999898 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1149 col / rDen col % 65536))) + (1166175736508945104736608 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1159 col / rDen col % 65536))) + (1204659570288780229439416 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1169 col / rDen col % 65536))) + (1470840168117963146373328 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1179 col / rDen col % 65536))) + (1209004941077954134137607 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1189 col / rDen col % 65536))) + (1290099724291178776316586 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1199 col / rDen col % 65536))) + (1141753953696760071494878 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1209 col / rDen col % 65536))) + (1323151460992751199472624 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1219 col / rDen col % 65536))) + (1243897601297502710728675 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1229 col / rDen col % 65536))) + (1212451520839076939145630 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1239 col / rDen col % 65536))) + (1207456555103708794911664 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1249 col / rDen col % 65536))) + (1192446612438387525026386 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1259 col / rDen col % 65536))) + (1261733296683833905016341 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1269 col / rDen col % 65536))) + (1213580530462111685141692 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1279 col / rDen col % 65536))) + (1508496362503647643936084 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1289 col / rDen col % 65536))) + (1029143520980649253896168 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1299 col / rDen col % 65536))) + (1238384565750934693266292 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1309 col / rDen col % 65536))) + (1082672759575074169939425 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1319 col / rDen col % 65536))) + (1370055031133980853734354 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1329 col / rDen col % 65536))) + (1224764172975234319491694 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1339 col / rDen col % 65536))) + (1230661376981472067870624 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1349 col / rDen col % 65536))) + (1210498286984797714333348 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1359 col / rDen col % 65536))) + (889536463648381063292218 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1369 col / rDen col % 65536))) + (1514629412587245111104376 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1379 col / rDen col % 65536))) + (1217909572014093811198834 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1389 col / rDen col % 65536))) + (1361397502227691149963993 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1399 col / rDen col % 65536))) + (1225127842794174105098176 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1409 col / rDen col % 65536))) + (1166901091068588508711279 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1419 col / rDen col % 65536))) + (1275716265134478788654432 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1429 col / rDen col % 65536))) + (1214581650257824301351024 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1439 col / rDen col % 65536))) + (1203096660758344803508512 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1449 col / rDen col % 65536))) + (1162325535266229988828601 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1459 col / rDen col % 65536))) + (1225251913925143193041657 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 180672735872386897780281306 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_169 (col : Nat) : specialized169 col = jrNat 169 col := by
  rfl

def alphaSpecial169 (b : Nat) : Nat :=
  sumNat (fun j => (specialized169 (20*b+j) - if 169 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_169 (b : Nat) : alphaPart 169 b = alphaSpecial169 b := by
  unfold alphaPart alphaSpecial169
  simp only [specialized_correct_169]

theorem alpha_part_169_0 : alphaPart 169 0 = 5540551922497605717004586 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_1 : alphaPart 169 1 = 6069525941968102542250876 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_2 : alphaPart 169 2 = 5475706427721823139481364 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_3 : alphaPart 169 3 = 6484511195927586185961824 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_4 : alphaPart 169 4 = 6124636530325086534399913 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_5 : alphaPart 169 5 = 6286041373719114088175179 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_6 : alphaPart 169 6 = 7861654025596880227543661 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_7 : alphaPart 169 7 = 6323869528254943619584646 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_8 : alphaPart 169 8 = 4411006103317655973786370 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_9 : alphaPart 169 9 = 7901365392626656329092322 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_10 : alphaPart 169 10 = 7321791585828035741203397 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_11 : alphaPart 169 11 = 5848863313682319793293277 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_12 : alphaPart 169 12 = 4485064647908634325138543 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_13 : alphaPart 169 13 = 6206541742502493602595634 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_14 : alphaPart 169 14 = 7098291526011758602580811 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_15 : alphaPart 169 15 = 8774468374110039569455063 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_16 : alphaPart 169 16 = 6588094312532001247873153 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_17 : alphaPart 169 17 = 5203277889168962598220653 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_18 : alphaPart 169 18 = 7172614774344701836129839 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_19 : alphaPart 169 19 = 5242450254298067786325558 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_20 : alphaPart 169 20 = 7062367494539317051380220 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_21 : alphaPart 169 21 = 8190464758135228230943507 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_22 : alphaPart 169 22 = 5335587758019028840372624 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_23 : alphaPart 169 23 = 6777297875027054494898769 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_24 : alphaPart 169 24 = 7854361131926443567889697 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_25 : alphaPart 169 25 = 6529009984538686923222378 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_26 : alphaPart 169 26 = 7134036375772280100094990 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_27 : alphaPart 169 27 = 6972526860574992148246808 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_28 : alphaPart 169 28 = 7438075074752409184291513 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_29 : alphaPart 169 29 = 6545541925966167244648629 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_30 : alphaPart 169 30 = 4139131925361730707611554 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_31 : alphaPart 169 31 = 7152469924037902788625642 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_32 : alphaPart 169 32 = 5373080318673081473093214 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_33 : alphaPart 169 33 = 6147720473328361845022048 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_34 : alphaPart 169 34 = 4853088640914664391156340 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_35 : alphaPart 169 35 = 6736110406627053308569085 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_36 : alphaPart 169 36 = 5388116065942637989174262 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_37 : alphaPart 169 37 = 8270140426707584298861802 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_38 : alphaPart 169 38 = 5838958755189954393602479 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_39 : alphaPart 169 39 = 6691588659675422443734385 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_40 : alphaPart 169 40 = 5843857319977895306905712 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_41 : alphaPart 169 41 = 6431345347033094089741009 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_42 : alphaPart 169 42 = 5656103661839199016317497 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_43 : alphaPart 169 43 = 4490566615549586179203121 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_44 : alphaPart 169 44 = 6126243261995551576464161 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_45 : alphaPart 169 45 = 5774354893593385432031405 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_46 : alphaPart 169 46 = 6014527539581794348640886 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_47 : alphaPart 169 47 = 7128397776740685990839317 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_48 : alphaPart 169 48 = 5036343778470602839524874 := by
  rw [alpha_special_eq_169]
  decide +kernel
theorem alpha_part_169_49 : alphaPart 169 49 = 5946977559411091793592100 := by
  rw [alpha_special_eq_169]
  decide +kernel

def alphaValues169 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5540551922497605717004586 else (if b < 2 then 6069525941968102542250876 else 5475706427721823139481364)) else (if b < 4 then 6484511195927586185961824 else (if b < 5 then 6124636530325086534399913 else 6286041373719114088175179))) else (if b < 9 then (if b < 7 then 7861654025596880227543661 else (if b < 8 then 6323869528254943619584646 else 4411006103317655973786370)) else (if b < 10 then 7901365392626656329092322 else (if b < 11 then 7321791585828035741203397 else 5848863313682319793293277)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4485064647908634325138543 else (if b < 14 then 6206541742502493602595634 else 7098291526011758602580811)) else (if b < 16 then 8774468374110039569455063 else (if b < 17 then 6588094312532001247873153 else 5203277889168962598220653))) else (if b < 21 then (if b < 19 then 7172614774344701836129839 else (if b < 20 then 5242450254298067786325558 else 7062367494539317051380220)) else (if b < 23 then (if b < 22 then 8190464758135228230943507 else 5335587758019028840372624) else (if b < 24 then 6777297875027054494898769 else 7854361131926443567889697))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6529009984538686923222378 else (if b < 27 then 7134036375772280100094990 else 6972526860574992148246808)) else (if b < 29 then 7438075074752409184291513 else (if b < 30 then 6545541925966167244648629 else 4139131925361730707611554))) else (if b < 34 then (if b < 32 then 7152469924037902788625642 else (if b < 33 then 5373080318673081473093214 else 6147720473328361845022048)) else (if b < 35 then 4853088640914664391156340 else (if b < 36 then 6736110406627053308569085 else 5388116065942637989174262)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8270140426707584298861802 else (if b < 39 then 5838958755189954393602479 else 6691588659675422443734385)) else (if b < 41 then 5843857319977895306905712 else (if b < 42 then 6431345347033094089741009 else 5656103661839199016317497))) else (if b < 46 then (if b < 44 then 4490566615549586179203121 else (if b < 45 then 6126243261995551576464161 else 5774354893593385432031405)) else (if b < 48 then (if b < 47 then 6014527539581794348640886 else 7128397776740685990839317) else (if b < 49 then 5036343778470602839524874 else 5946977559411091793592100))))))

theorem alpha_row_169 : alphaRow 169 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 169 380000000000000000000000000 alphaValues169
  · intro b
    fin_cases b
    · exact alpha_part_169_0
    · exact alpha_part_169_1
    · exact alpha_part_169_2
    · exact alpha_part_169_3
    · exact alpha_part_169_4
    · exact alpha_part_169_5
    · exact alpha_part_169_6
    · exact alpha_part_169_7
    · exact alpha_part_169_8
    · exact alpha_part_169_9
    · exact alpha_part_169_10
    · exact alpha_part_169_11
    · exact alpha_part_169_12
    · exact alpha_part_169_13
    · exact alpha_part_169_14
    · exact alpha_part_169_15
    · exact alpha_part_169_16
    · exact alpha_part_169_17
    · exact alpha_part_169_18
    · exact alpha_part_169_19
    · exact alpha_part_169_20
    · exact alpha_part_169_21
    · exact alpha_part_169_22
    · exact alpha_part_169_23
    · exact alpha_part_169_24
    · exact alpha_part_169_25
    · exact alpha_part_169_26
    · exact alpha_part_169_27
    · exact alpha_part_169_28
    · exact alpha_part_169_29
    · exact alpha_part_169_30
    · exact alpha_part_169_31
    · exact alpha_part_169_32
    · exact alpha_part_169_33
    · exact alpha_part_169_34
    · exact alpha_part_169_35
    · exact alpha_part_169_36
    · exact alpha_part_169_37
    · exact alpha_part_169_38
    · exact alpha_part_169_39
    · exact alpha_part_169_40
    · exact alpha_part_169_41
    · exact alpha_part_169_42
    · exact alpha_part_169_43
    · exact alpha_part_169_44
    · exact alpha_part_169_45
    · exact alpha_part_169_46
    · exact alpha_part_169_47
    · exact alpha_part_169_48
    · exact alpha_part_169_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
