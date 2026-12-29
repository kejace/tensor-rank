module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized413 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r4 col / rDen col % 65536) + 1226042069874585764855886 * (r491 col / rDen col % 65536) + 1281431826933710004608266 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r14 col / rDen col % 65536) + 1224552749892391047100963 * (r501 col / rDen col % 65536) + 1161988373966501383269055 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r24 col / rDen col % 65536) + 1089407144348953569700960 * (r511 col / rDen col % 65536) + 1194409117624302776343208 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r34 col / rDen col % 65536) + 1163360389681305739359051 * (r521 col / rDen col % 65536) + 1261320510930243684626051 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r44 col / rDen col % 65536) + 1214999038430350413724851 * (r531 col / rDen col % 65536) + 1261955987957358698609717 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r54 col / rDen col % 65536) + 1317703654724202338443645 * (r541 col / rDen col % 65536) + 1279019679880277748611425 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r64 col / rDen col % 65536) + 1272980102976997346529868 * (r551 col / rDen col % 65536) + 1224727437685967136041152 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r74 col / rDen col % 65536) + 1202784774766160699552191 * (r561 col / rDen col % 65536) + 1204067197770147053304340 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r84 col / rDen col % 65536) + 1213285213628208930229322 * (r571 col / rDen col % 65536) + 1168102995296595488645405 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r94 col / rDen col % 65536) + 1131978287446333494591100 * (r581 col / rDen col % 65536) + 851304418547233016742250 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r104 col / rDen col % 65536) + 1314384325741739805058696 * (r591 col / rDen col % 65536) + 1190020442300522283579280 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r114 col / rDen col % 65536) + 1163756379419602825567932 * (r601 col / rDen col % 65536) + 1183813178895135739844408 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r124 col / rDen col % 65536) + 1333408375506043793118846 * (r611 col / rDen col % 65536) + 1284115780894532337133453 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r134 col / rDen col % 65536) + 1548074191509948250166890 * (r621 col / rDen col % 65536) + 1238476873236348729769906 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r144 col / rDen col % 65536) + 1164031131719096411369926 * (r631 col / rDen col % 65536) + 1059351119056010913359926 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r154 col / rDen col % 65536) + 1293632953321989218872644 * (r641 col / rDen col % 65536) + 1227627876614684466000454 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r164 col / rDen col % 65536) + 1206244075527818182993888 * (r651 col / rDen col % 65536) + 1195887733034363508184260 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r174 col / rDen col % 65536) + 1115426996621294708848636 * (r661 col / rDen col % 65536) + 1190820119820251474888746 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r184 col / rDen col % 65536) + 1212123091712094747658156 * (r671 col / rDen col % 65536) + 1207185247562344869373276 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r194 col / rDen col % 65536) + 1174394143292500443976876 * (r681 col / rDen col % 65536) + 1148724569947956199750376 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r204 col / rDen col % 65536) + 1227910180721301560485808 * (r691 col / rDen col % 65536) + 1212849596245695228764592 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r214 col / rDen col % 65536) + 1100993685663069767288820 * (r701 col / rDen col % 65536) + 1491168640713822785680494 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r224 col / rDen col % 65536) + 1202658191295233242649244 * (r711 col / rDen col % 65536) + 1191314672331163277438836 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r234 col / rDen col % 65536) + 1250940525509730963859822 * (r721 col / rDen col % 65536) + 1281807970588865479462516 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r244 col / rDen col % 65536) + 1229814416555086982053323 * (r731 col / rDen col % 65536) + 1260137974142626104961903 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r254 col / rDen col % 65536) + 1159950615674812231572145 * (r741 col / rDen col % 65536) + 1242727354498643460572479 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r264 col / rDen col % 65536) + 1234362304807463967876976 * (r751 col / rDen col % 65536) + 1115708108004887090606896 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r274 col / rDen col % 65536) + 1116839951323777145209615 * (r761 col / rDen col % 65536) + 1281311845938264211270009 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r284 col / rDen col % 65536) + 1341241848617993690713696 * (r771 col / rDen col % 65536) + 1140175808735598272232336 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r294 col / rDen col % 65536) + 1216071208457043113230694 * (r781 col / rDen col % 65536) + 1207527667290199899978896 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r304 col / rDen col % 65536) + 1164461055578192521093568 * (r791 col / rDen col % 65536) + 1159435000066130720277086 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r314 col / rDen col % 65536) + 1379518301917330445640720 * (r801 col / rDen col % 65536) + 1346101665771992609672584 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r324 col / rDen col % 65536) + 1225581681642026668979266 * (r811 col / rDen col % 65536) + 1129884412484097860806506 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r334 col / rDen col % 65536) + 1182705180647956710764416 * (r821 col / rDen col % 65536) + 1229416322947459329314176 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r344 col / rDen col % 65536) + 1205219236120895011407232 * (r831 col / rDen col % 65536) + 1216238826257138713084288 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r354 col / rDen col % 65536) + 1147042336656960539402041 * (r841 col / rDen col % 65536) + 1154969653732073187149348 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r364 col / rDen col % 65536) + 1239513942883439070824154 * (r851 col / rDen col % 65536) + 1330124113725087613894430 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r374 col / rDen col % 65536) + 1216645538445169927043479 * (r861 col / rDen col % 65536) + 1205250576815059808065624 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r384 col / rDen col % 65536) + 1291055659303191761315688 * (r871 col / rDen col % 65536) + 1044085432771571924818937 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r394 col / rDen col % 65536) + 1100447502913576716382096 * (r881 col / rDen col % 65536) + 1067958852956344783778704 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r404 col / rDen col % 65536) + 1104663581239450406774524 * (r891 col / rDen col % 65536) + 1190663702604913550551486 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r414 col / rDen col % 65536) + 1246184201752434969261148 * (r901 col / rDen col % 65536) + 1164483464060716006690390 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r424 col / rDen col % 65536) + 1190119259626729456271128 * (r911 col / rDen col % 65536) + 1315695248943219663986594 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r434 col / rDen col % 65536) + 1276904323585713254531921 * (r921 col / rDen col % 65536) + 1167774628034654849076801 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r444 col / rDen col % 65536) + 1217592747911790831041534 * (r931 col / rDen col % 65536) + 1269167918080249813356049 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r454 col / rDen col % 65536) + 1107300405489395165842982 * (r941 col / rDen col % 65536) + 973727175051420412598714 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r464 col / rDen col % 65536) + 1275560759410482563386502 * (r951 col / rDen col % 65536) + 1439577732860062352356002 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r474 col / rDen col % 65536) + 1414218327424352523286416 * (r961 col / rDen col % 65536) + 1179496775926758463547784 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r484 col / rDen col % 65536) + 1064021412346406107997008 * (r971 col / rDen col % 65536) + 1198081316156236229413840 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178718352922873716111647890 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_413 (col : Nat) : specialized413 col = jrNat 413 col := by
  rfl

def alphaSpecial413 (b : Nat) : Nat :=
  sumNat (fun j => (specialized413 (20*b+j) - if 413 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_413 (b : Nat) : alphaPart 413 b = alphaSpecial413 b := by
  unfold alphaPart alphaSpecial413
  simp only [specialized_correct_413]

theorem alpha_part_413_0 : alphaPart 413 0 = 4697390390204220248927852 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_1 : alphaPart 413 1 = 5946065422955812140682546 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_2 : alphaPart 413 2 = 4418772422577807819135553 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_3 : alphaPart 413 3 = 6540142347831444839491039 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_4 : alphaPart 413 4 = 5910952144636071403737456 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_5 : alphaPart 413 5 = 6669503531053963244939415 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_6 : alphaPart 413 6 = 5585308712506275270797671 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_7 : alphaPart 413 7 = 4653563321505074815539469 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_8 : alphaPart 413 8 = 5171512453229850036989119 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_9 : alphaPart 413 9 = 6674725340625680694159673 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_10 : alphaPart 413 10 = 6978092602322692578459444 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_11 : alphaPart 413 11 = 5773026265800527120820235 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_12 : alphaPart 413 12 = 4138464048428987728836146 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_13 : alphaPart 413 13 = 6822399554332691299180124 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_14 : alphaPart 413 14 = 4756603096131072516342450 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_15 : alphaPart 413 15 = 4019216098466372052760928 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_16 : alphaPart 413 16 = 4596595329920493826901307 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_17 : alphaPart 413 17 = 4422552078739633529084931 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_18 : alphaPart 413 18 = 6478555984737802568167593 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_19 : alphaPart 413 19 = 5501407421216572930191664 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_20 : alphaPart 413 20 = 4806181411268863370001586 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_21 : alphaPart 413 21 = 5062435694753893796633498 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_22 : alphaPart 413 22 = 4740190329501432179569972 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_23 : alphaPart 413 23 = 5237435623618198250374966 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_24 : alphaPart 413 24 = 5050113828202721170889025 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_25 : alphaPart 413 25 = 6306098781744374905181123 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_26 : alphaPart 413 26 = 5832821621664906100237345 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_27 : alphaPart 413 27 = 4234470993166120990184745 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_28 : alphaPart 413 28 = 5645503269355127619370362 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_29 : alphaPart 413 29 = 6524338063299935892900531 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_30 : alphaPart 413 30 = 7033915253373851882848134 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_31 : alphaPart 413 31 = 3661243301201775887312356 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_32 : alphaPart 413 32 = 5521057507721784572715853 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_33 : alphaPart 413 33 = 4949073653576037767045038 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_34 : alphaPart 413 34 = 3916864749514576831918538 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_35 : alphaPart 413 35 = 5315313969887342775321109 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_36 : alphaPart 413 36 = 5810585741192213836744144 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_37 : alphaPart 413 37 = 4517206297167604844398268 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_38 : alphaPart 413 38 = 4774482613951057777879259 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_39 : alphaPart 413 39 = 5356761481476880139739061 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_40 : alphaPart 413 40 = 6091705372188563437323048 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_41 : alphaPart 413 41 = 5385208772254356712260766 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_42 : alphaPart 413 42 = 4839831801754411947248063 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_43 : alphaPart 413 43 = 5656490540601598611016707 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_44 : alphaPart 413 44 = 6375613889862719661357860 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_45 : alphaPart 413 45 = 5371840974784093958630563 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_46 : alphaPart 413 46 = 5682454440086328595333988 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_47 : alphaPart 413 47 = 4821234161405782695115470 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_48 : alphaPart 413 48 = 3488222792896085214509219 := by
  rw [alpha_special_eq_413]
  decide +kernel
theorem alpha_part_413_49 : alphaPart 413 49 = 5745722110314390576666474 := by
  rw [alpha_special_eq_413]
  decide +kernel

def alphaValues413 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4697390390204220248927852 else (if b < 2 then 5946065422955812140682546 else 4418772422577807819135553)) else (if b < 4 then 6540142347831444839491039 else (if b < 5 then 5910952144636071403737456 else 6669503531053963244939415))) else (if b < 9 then (if b < 7 then 5585308712506275270797671 else (if b < 8 then 4653563321505074815539469 else 5171512453229850036989119)) else (if b < 10 then 6674725340625680694159673 else (if b < 11 then 6978092602322692578459444 else 5773026265800527120820235)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4138464048428987728836146 else (if b < 14 then 6822399554332691299180124 else 4756603096131072516342450)) else (if b < 16 then 4019216098466372052760928 else (if b < 17 then 4596595329920493826901307 else 4422552078739633529084931))) else (if b < 21 then (if b < 19 then 6478555984737802568167593 else (if b < 20 then 5501407421216572930191664 else 4806181411268863370001586)) else (if b < 23 then (if b < 22 then 5062435694753893796633498 else 4740190329501432179569972) else (if b < 24 then 5237435623618198250374966 else 5050113828202721170889025))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6306098781744374905181123 else (if b < 27 then 5832821621664906100237345 else 4234470993166120990184745)) else (if b < 29 then 5645503269355127619370362 else (if b < 30 then 6524338063299935892900531 else 7033915253373851882848134))) else (if b < 34 then (if b < 32 then 3661243301201775887312356 else (if b < 33 then 5521057507721784572715853 else 4949073653576037767045038)) else (if b < 35 then 3916864749514576831918538 else (if b < 36 then 5315313969887342775321109 else 5810585741192213836744144)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4517206297167604844398268 else (if b < 39 then 4774482613951057777879259 else 5356761481476880139739061)) else (if b < 41 then 6091705372188563437323048 else (if b < 42 then 5385208772254356712260766 else 4839831801754411947248063))) else (if b < 46 then (if b < 44 then 5656490540601598611016707 else (if b < 45 then 6375613889862719661357860 else 5371840974784093958630563)) else (if b < 48 then (if b < 47 then 5682454440086328595333988 else 4821234161405782695115470) else (if b < 49 then 3488222792896085214509219 else 5745722110314390576666474))))))

theorem alpha_row_413 : alphaRow 413 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 413 380000000000000000000000000 alphaValues413
  · intro b
    fin_cases b
    · exact alpha_part_413_0
    · exact alpha_part_413_1
    · exact alpha_part_413_2
    · exact alpha_part_413_3
    · exact alpha_part_413_4
    · exact alpha_part_413_5
    · exact alpha_part_413_6
    · exact alpha_part_413_7
    · exact alpha_part_413_8
    · exact alpha_part_413_9
    · exact alpha_part_413_10
    · exact alpha_part_413_11
    · exact alpha_part_413_12
    · exact alpha_part_413_13
    · exact alpha_part_413_14
    · exact alpha_part_413_15
    · exact alpha_part_413_16
    · exact alpha_part_413_17
    · exact alpha_part_413_18
    · exact alpha_part_413_19
    · exact alpha_part_413_20
    · exact alpha_part_413_21
    · exact alpha_part_413_22
    · exact alpha_part_413_23
    · exact alpha_part_413_24
    · exact alpha_part_413_25
    · exact alpha_part_413_26
    · exact alpha_part_413_27
    · exact alpha_part_413_28
    · exact alpha_part_413_29
    · exact alpha_part_413_30
    · exact alpha_part_413_31
    · exact alpha_part_413_32
    · exact alpha_part_413_33
    · exact alpha_part_413_34
    · exact alpha_part_413_35
    · exact alpha_part_413_36
    · exact alpha_part_413_37
    · exact alpha_part_413_38
    · exact alpha_part_413_39
    · exact alpha_part_413_40
    · exact alpha_part_413_41
    · exact alpha_part_413_42
    · exact alpha_part_413_43
    · exact alpha_part_413_44
    · exact alpha_part_413_45
    · exact alpha_part_413_46
    · exact alpha_part_413_47
    · exact alpha_part_413_48
    · exact alpha_part_413_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
