module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized119 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1098783679404934149570610 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r989 col / rDen col % 65536))) + (1252205739920007469161446 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r999 col / rDen col % 65536))) + (1214229669820351617085471 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1009 col / rDen col % 65536))) + (1342863093300986195878247 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1019 col / rDen col % 65536))) + (1317510655657695431775159 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1029 col / rDen col % 65536))) + (1349809648540588824080413 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1039 col / rDen col % 65536))) + (1204253700513422520381920 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1049 col / rDen col % 65536))) + (1134662230158458529998812 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1059 col / rDen col % 65536))) + (1382567767444179310403880 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1069 col / rDen col % 65536))) + (1138038343365757930442986 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1079 col / rDen col % 65536))) + (1206870500498338630881988 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1089 col / rDen col % 65536))) + (1188533790831222705723186 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1099 col / rDen col % 65536))) + (1164249072242350975039582 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1109 col / rDen col % 65536))) + (1205034907955400309355486 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1119 col / rDen col % 65536))) + (1369856490816426835522351 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1129 col / rDen col % 65536))) + (1203167097215050871373328 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1139 col / rDen col % 65536))) + (1315266603364301927659598 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1149 col / rDen col % 65536))) + (1201913370063129328434800 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1159 col / rDen col % 65536))) + (1209475397342711140311001 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1169 col / rDen col % 65536))) + (1145256546506032800283504 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1179 col / rDen col % 65536))) + (1212516845111205642697765 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1189 col / rDen col % 65536))) + (1106236083942237849019745 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1199 col / rDen col % 65536))) + (1311386295717336573638716 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1209 col / rDen col % 65536))) + (1331026656030601809565816 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1219 col / rDen col % 65536))) + (1379538906343512204643807 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1229 col / rDen col % 65536))) + (1238962754830448422216538 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1239 col / rDen col % 65536))) + (1386531011554814478078319 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1249 col / rDen col % 65536))) + (1296653805519749314911745 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1259 col / rDen col % 65536))) + (1191396553611751004752483 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1269 col / rDen col % 65536))) + (1215952215059016778141936 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1279 col / rDen col % 65536))) + (1145268206679132773328161 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1289 col / rDen col % 65536))) + (1398525474723204458112472 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1299 col / rDen col % 65536))) + (1125175077113534178118414 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1309 col / rDen col % 65536))) + (1251836248587165865837151 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1319 col / rDen col % 65536))) + (1141282749111758916169012 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1329 col / rDen col % 65536))) + (1098662563103924728277848 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1339 col / rDen col % 65536))) + (1295713098192186494833952 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1349 col / rDen col % 65536))) + (1209380136745696443989808 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1359 col / rDen col % 65536))) + (1063083729715972531927570 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1369 col / rDen col % 65536))) + (1302391872677871043689500 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1379 col / rDen col % 65536))) + (1205844099461736194349166 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1389 col / rDen col % 65536))) + (1110330661600458571859482 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1399 col / rDen col % 65536))) + (1186677950822354107333801 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1409 col / rDen col % 65536))) + (1182228471004444304308801 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1419 col / rDen col % 65536))) + (1318573636338603909674848 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1429 col / rDen col % 65536))) + (1091248537806215843427020 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1439 col / rDen col % 65536))) + (1250289678424369179298632 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1449 col / rDen col % 65536))) + (1225326857786269640676951 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1459 col / rDen col % 65536))) + (1207778105547554968838239 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 180381114695689383133643250 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_119 (col : Nat) : specialized119 col = jrNat 119 col := by
  rfl

def alphaSpecial119 (b : Nat) : Nat :=
  sumNat (fun j => (specialized119 (20*b+j) - if 119 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_119 (b : Nat) : alphaPart 119 b = alphaSpecial119 b := by
  unfold alphaPart alphaSpecial119
  simp only [specialized_correct_119]

theorem alpha_part_119_0 : alphaPart 119 0 = 5807077154218890830870612 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_1 : alphaPart 119 1 = 5521064503862405315148319 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_2 : alphaPart 119 2 = 3690820961107134628642319 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_3 : alphaPart 119 3 = 7818094391431055100521443 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_4 : alphaPart 119 4 = 5498261658390980922667386 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_5 : alphaPart 119 5 = 4033759924939005221124531 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_6 : alphaPart 119 6 = 6320206085846407269224238 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_7 : alphaPart 119 7 = 4454990435839891699483830 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_8 : alphaPart 119 8 = 6944262711512635033436604 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_9 : alphaPart 119 9 = 6083589675198143476264450 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_10 : alphaPart 119 10 = 6304807445494734695890557 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_11 : alphaPart 119 11 = 5903065657142334722556570 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_12 : alphaPart 119 12 = 5872156865556925724895455 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_13 : alphaPart 119 13 = 5733056200988890700579062 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_14 : alphaPart 119 14 = 8950164435973026352497163 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_15 : alphaPart 119 15 = 6257279772234953838956016 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_16 : alphaPart 119 16 = 7169952957835220940328070 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_17 : alphaPart 119 17 = 5352796492483000175287147 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_18 : alphaPart 119 18 = 7421015878129565348631983 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_19 : alphaPart 119 19 = 4490641684796936134927174 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_20 : alphaPart 119 20 = 5607576145366046555069929 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_21 : alphaPart 119 21 = 6190102348115646001906816 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_22 : alphaPart 119 22 = 5703703821393734660386415 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_23 : alphaPart 119 23 = 5907255163394444443040737 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_24 : alphaPart 119 24 = 6350265083613640452818830 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_25 : alphaPart 119 25 = 5339415548609864539298879 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_26 : alphaPart 119 26 = 5808163411441479097384732 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_27 : alphaPart 119 27 = 5570592267740334174228789 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_28 : alphaPart 119 28 = 6885805498345476254873614 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_29 : alphaPart 119 29 = 5938331019929296252502264 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_30 : alphaPart 119 30 = 4905591133869936877242808 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_31 : alphaPart 119 31 = 6331751196491078970920870 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_32 : alphaPart 119 32 = 4792265937795593064081267 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_33 : alphaPart 119 33 = 7302375759010874890260676 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_34 : alphaPart 119 34 = 8157096788368163102901869 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_35 : alphaPart 119 35 = 5665379035100386673885425 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_36 : alphaPart 119 36 = 5198703386051880338675725 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_37 : alphaPart 119 37 = 4380435439730110159749474 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_38 : alphaPart 119 38 = 5877929852741267016314813 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_39 : alphaPart 119 39 = 6001421092622487020711866 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_40 : alphaPart 119 40 = 8053870907642959818270080 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_41 : alphaPart 119 41 = 6179808293256599617663757 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_42 : alphaPart 119 42 = 6556695767376217183122667 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_43 : alphaPart 119 43 = 6391308023483579635000628 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_44 : alphaPart 119 44 = 7017024659044558096068169 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_45 : alphaPart 119 45 = 5701727700227050199663589 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_46 : alphaPart 119 46 = 7618820887510583168237867 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_47 : alphaPart 119 47 = 3967610415164483313290576 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_48 : alphaPart 119 48 = 5741198884784135489882774 := by
  rw [alpha_special_eq_119]
  decide +kernel
theorem alpha_part_119_49 : alphaPart 119 49 = 6087184904604145320480341 := by
  rw [alpha_special_eq_119]
  decide +kernel

def alphaValues119 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5807077154218890830870612 else (if b < 2 then 5521064503862405315148319 else 3690820961107134628642319)) else (if b < 4 then 7818094391431055100521443 else (if b < 5 then 5498261658390980922667386 else 4033759924939005221124531))) else (if b < 9 then (if b < 7 then 6320206085846407269224238 else (if b < 8 then 4454990435839891699483830 else 6944262711512635033436604)) else (if b < 10 then 6083589675198143476264450 else (if b < 11 then 6304807445494734695890557 else 5903065657142334722556570)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5872156865556925724895455 else (if b < 14 then 5733056200988890700579062 else 8950164435973026352497163)) else (if b < 16 then 6257279772234953838956016 else (if b < 17 then 7169952957835220940328070 else 5352796492483000175287147))) else (if b < 21 then (if b < 19 then 7421015878129565348631983 else (if b < 20 then 4490641684796936134927174 else 5607576145366046555069929)) else (if b < 23 then (if b < 22 then 6190102348115646001906816 else 5703703821393734660386415) else (if b < 24 then 5907255163394444443040737 else 6350265083613640452818830))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5339415548609864539298879 else (if b < 27 then 5808163411441479097384732 else 5570592267740334174228789)) else (if b < 29 then 6885805498345476254873614 else (if b < 30 then 5938331019929296252502264 else 4905591133869936877242808))) else (if b < 34 then (if b < 32 then 6331751196491078970920870 else (if b < 33 then 4792265937795593064081267 else 7302375759010874890260676)) else (if b < 35 then 8157096788368163102901869 else (if b < 36 then 5665379035100386673885425 else 5198703386051880338675725)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4380435439730110159749474 else (if b < 39 then 5877929852741267016314813 else 6001421092622487020711866)) else (if b < 41 then 8053870907642959818270080 else (if b < 42 then 6179808293256599617663757 else 6556695767376217183122667))) else (if b < 46 then (if b < 44 then 6391308023483579635000628 else (if b < 45 then 7017024659044558096068169 else 5701727700227050199663589)) else (if b < 48 then (if b < 47 then 7618820887510583168237867 else 3967610415164483313290576) else (if b < 49 then 5741198884784135489882774 else 6087184904604145320480341))))))

theorem alpha_row_119 : alphaRow 119 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 119 380000000000000000000000000 alphaValues119
  · intro b
    fin_cases b
    · exact alpha_part_119_0
    · exact alpha_part_119_1
    · exact alpha_part_119_2
    · exact alpha_part_119_3
    · exact alpha_part_119_4
    · exact alpha_part_119_5
    · exact alpha_part_119_6
    · exact alpha_part_119_7
    · exact alpha_part_119_8
    · exact alpha_part_119_9
    · exact alpha_part_119_10
    · exact alpha_part_119_11
    · exact alpha_part_119_12
    · exact alpha_part_119_13
    · exact alpha_part_119_14
    · exact alpha_part_119_15
    · exact alpha_part_119_16
    · exact alpha_part_119_17
    · exact alpha_part_119_18
    · exact alpha_part_119_19
    · exact alpha_part_119_20
    · exact alpha_part_119_21
    · exact alpha_part_119_22
    · exact alpha_part_119_23
    · exact alpha_part_119_24
    · exact alpha_part_119_25
    · exact alpha_part_119_26
    · exact alpha_part_119_27
    · exact alpha_part_119_28
    · exact alpha_part_119_29
    · exact alpha_part_119_30
    · exact alpha_part_119_31
    · exact alpha_part_119_32
    · exact alpha_part_119_33
    · exact alpha_part_119_34
    · exact alpha_part_119_35
    · exact alpha_part_119_36
    · exact alpha_part_119_37
    · exact alpha_part_119_38
    · exact alpha_part_119_39
    · exact alpha_part_119_40
    · exact alpha_part_119_41
    · exact alpha_part_119_42
    · exact alpha_part_119_43
    · exact alpha_part_119_44
    · exact alpha_part_119_45
    · exact alpha_part_119_46
    · exact alpha_part_119_47
    · exact alpha_part_119_48
    · exact alpha_part_119_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
