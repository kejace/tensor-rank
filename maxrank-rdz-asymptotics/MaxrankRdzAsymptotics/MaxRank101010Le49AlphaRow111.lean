module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized111 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (937370311951545477629560 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r981 col / rDen col % 65536))) + (1229393349142065376836316 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r991 col / rDen col % 65536))) + (1232141570090531489506885 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1001 col / rDen col % 65536))) + (1326095984655985621375367 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1011 col / rDen col % 65536))) + (907829410771181440239487 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1021 col / rDen col % 65536))) + (1233019651387280322243118 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1031 col / rDen col % 65536))) + (1250240663614484949682736 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1041 col / rDen col % 65536))) + (1280197628561690615412604 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1051 col / rDen col % 65536))) + (1431083102846841800095967 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1061 col / rDen col % 65536))) + (1181949729726229896496783 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1071 col / rDen col % 65536))) + (1197784827638669900118238 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1081 col / rDen col % 65536))) + (1191903191569421243356854 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1091 col / rDen col % 65536))) + (1096312345307177099551111 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1101 col / rDen col % 65536))) + (1203249828526325824550646 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1111 col / rDen col % 65536))) + (1202761183080888101817364 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1121 col / rDen col % 65536))) + (1200525610425063670223719 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1131 col / rDen col % 65536))) + (1130519824846123008675726 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1141 col / rDen col % 65536))) + (1177537228582939642858539 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1151 col / rDen col % 65536))) + (1203993500866338455631196 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1161 col / rDen col % 65536))) + (1250711087372888959836576 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1171 col / rDen col % 65536))) + (1216291133745882062014382 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1181 col / rDen col % 65536))) + (1300243545702153655844448 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1191 col / rDen col % 65536))) + (1111621121458868698868116 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1201 col / rDen col % 65536))) + (1176381837897694842596656 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1211 col / rDen col % 65536))) + (1072324816813951448130481 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1221 col / rDen col % 65536))) + (1089380912889305111068581 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1231 col / rDen col % 65536))) + (1231677562166554518825520 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1241 col / rDen col % 65536))) + (1213856542191002010495877 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1251 col / rDen col % 65536))) + (1210197707326064862058995 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1261 col / rDen col % 65536))) + (1202052744046745685193376 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1271 col / rDen col % 65536))) + (1224683175224166673384766 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1281 col / rDen col % 65536))) + (1184246827793759785095622 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1291 col / rDen col % 65536))) + (1386840728587576106960413 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1301 col / rDen col % 65536))) + (1240401549623391346114851 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1311 col / rDen col % 65536))) + (1266956054818443785739112 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1321 col / rDen col % 65536))) + (1204516533295681787666440 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1331 col / rDen col % 65536))) + (1320645059333446323880292 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1341 col / rDen col % 65536))) + (1205737880097228709113544 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1351 col / rDen col % 65536))) + (1206168925990167676184986 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1361 col / rDen col % 65536))) + (1216808271379863016781884 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1371 col / rDen col % 65536))) + (1248438817229868412564231 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1381 col / rDen col % 65536))) + (1262234453550884844135250 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1391 col / rDen col % 65536))) + (1287232779267360589845225 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1401 col / rDen col % 65536))) + (1149552326189653590651426 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1411 col / rDen col % 65536))) + (1011776535936319358092549 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1421 col / rDen col % 65536))) + (1179308229194425341136654 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1431 col / rDen col % 65536))) + (1207179047830747118619509 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1441 col / rDen col % 65536))) + (1199518952579203223199860 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1451 col / rDen col % 65536))) + (1199059611601415593971372 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178261298570445146848760526 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_111 (col : Nat) : specialized111 col = jrNat 111 col := by
  rfl

def alphaSpecial111 (b : Nat) : Nat :=
  sumNat (fun j => (specialized111 (20*b+j) - if 111 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_111 (b : Nat) : alphaPart 111 b = alphaSpecial111 b := by
  unfold alphaPart alphaSpecial111
  simp only [specialized_correct_111]

theorem alpha_part_111_0 : alphaPart 111 0 = 5569449024251893416605064 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_1 : alphaPart 111 1 = 4845386512273958055427362 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_2 : alphaPart 111 2 = 6069443520163851173728141 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_3 : alphaPart 111 3 = 6665262463259559203778302 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_4 : alphaPart 111 4 = 5863955652949876891190450 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_5 : alphaPart 111 5 = 7344047099647766355373278 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_6 : alphaPart 111 6 = 5269683146175878002366694 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_7 : alphaPart 111 7 = 5568435131883481092150888 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_8 : alphaPart 111 8 = 7975821737948607311429216 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_9 : alphaPart 111 9 = 4562548390901089949872376 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_10 : alphaPart 111 10 = 5215204763982652021475334 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_11 : alphaPart 111 11 = 6999976127262860906693757 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_12 : alphaPart 111 12 = 5246384927711646474789797 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_13 : alphaPart 111 13 = 7374801657692338306714069 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_14 : alphaPart 111 14 = 5191374860454056886908102 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_15 : alphaPart 111 15 = 6636144858086547813280177 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_16 : alphaPart 111 16 = 5979088085108703408707674 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_17 : alphaPart 111 17 = 6652379996730122455607924 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_18 : alphaPart 111 18 = 6885963250246508066060313 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_19 : alphaPart 111 19 = 6658204990596126801179941 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_20 : alphaPart 111 20 = 7689773515012695968338071 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_21 : alphaPart 111 21 = 8010634669945622419949797 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_22 : alphaPart 111 22 = 6229166584765957370916639 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_23 : alphaPart 111 23 = 6745115329687961864128881 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_24 : alphaPart 111 24 = 4774947951636197252643192 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_25 : alphaPart 111 25 = 6209461123720223415245528 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_26 : alphaPart 111 26 = 5750026679614283483664093 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_27 : alphaPart 111 27 = 6448436204633864534154035 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_28 : alphaPart 111 28 = 5610924864959982778157618 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_29 : alphaPart 111 29 = 4934095958390298970111187 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_30 : alphaPart 111 30 = 6089651764561319243729805 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_31 : alphaPart 111 31 = 5403267457339579790309576 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_32 : alphaPart 111 32 = 5847687005283925209473988 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_33 : alphaPart 111 33 = 6084617910272200449031060 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_34 : alphaPart 111 34 = 5101597207993114051401114 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_35 : alphaPart 111 35 = 6296005980594203500483791 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_36 : alphaPart 111 36 = 6435891043204638062974513 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_37 : alphaPart 111 37 = 6978490677129863387115404 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_38 : alphaPart 111 38 = 6519130340858775253046199 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_39 : alphaPart 111 39 = 5724192433176705855441115 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_40 : alphaPart 111 40 = 5410065611410437212503446 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_41 : alphaPart 111 41 = 6130396982430098452428950 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_42 : alphaPart 111 42 = 5000743515911913461472620 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_43 : alphaPart 111 43 = 5568087173981458501789585 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_44 : alphaPart 111 44 = 7309114490607372837810961 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_45 : alphaPart 111 45 = 5210341237064846424727567 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_46 : alphaPart 111 46 = 7302792232236369362734544 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_47 : alphaPart 111 47 = 5457107145809070771456608 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_48 : alphaPart 111 48 = 4434744980499478053597800 := by
  rw [alpha_special_eq_111]
  decide +kernel
theorem alpha_part_111_49 : alphaPart 111 49 = 5746681886085047437321467 := by
  rw [alpha_special_eq_111]
  decide +kernel

def alphaValues111 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5569449024251893416605064 else (if b < 2 then 4845386512273958055427362 else 6069443520163851173728141)) else (if b < 4 then 6665262463259559203778302 else (if b < 5 then 5863955652949876891190450 else 7344047099647766355373278))) else (if b < 9 then (if b < 7 then 5269683146175878002366694 else (if b < 8 then 5568435131883481092150888 else 7975821737948607311429216)) else (if b < 10 then 4562548390901089949872376 else (if b < 11 then 5215204763982652021475334 else 6999976127262860906693757)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5246384927711646474789797 else (if b < 14 then 7374801657692338306714069 else 5191374860454056886908102)) else (if b < 16 then 6636144858086547813280177 else (if b < 17 then 5979088085108703408707674 else 6652379996730122455607924))) else (if b < 21 then (if b < 19 then 6885963250246508066060313 else (if b < 20 then 6658204990596126801179941 else 7689773515012695968338071)) else (if b < 23 then (if b < 22 then 8010634669945622419949797 else 6229166584765957370916639) else (if b < 24 then 6745115329687961864128881 else 4774947951636197252643192))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6209461123720223415245528 else (if b < 27 then 5750026679614283483664093 else 6448436204633864534154035)) else (if b < 29 then 5610924864959982778157618 else (if b < 30 then 4934095958390298970111187 else 6089651764561319243729805))) else (if b < 34 then (if b < 32 then 5403267457339579790309576 else (if b < 33 then 5847687005283925209473988 else 6084617910272200449031060)) else (if b < 35 then 5101597207993114051401114 else (if b < 36 then 6296005980594203500483791 else 6435891043204638062974513)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6978490677129863387115404 else (if b < 39 then 6519130340858775253046199 else 5724192433176705855441115)) else (if b < 41 then 5410065611410437212503446 else (if b < 42 then 6130396982430098452428950 else 5000743515911913461472620))) else (if b < 46 then (if b < 44 then 5568087173981458501789585 else (if b < 45 then 7309114490607372837810961 else 5210341237064846424727567)) else (if b < 48 then (if b < 47 then 7302792232236369362734544 else 5457107145809070771456608) else (if b < 49 then 4434744980499478053597800 else 5746681886085047437321467))))))

theorem alpha_row_111 : alphaRow 111 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 111 380000000000000000000000000 alphaValues111
  · intro b
    fin_cases b
    · exact alpha_part_111_0
    · exact alpha_part_111_1
    · exact alpha_part_111_2
    · exact alpha_part_111_3
    · exact alpha_part_111_4
    · exact alpha_part_111_5
    · exact alpha_part_111_6
    · exact alpha_part_111_7
    · exact alpha_part_111_8
    · exact alpha_part_111_9
    · exact alpha_part_111_10
    · exact alpha_part_111_11
    · exact alpha_part_111_12
    · exact alpha_part_111_13
    · exact alpha_part_111_14
    · exact alpha_part_111_15
    · exact alpha_part_111_16
    · exact alpha_part_111_17
    · exact alpha_part_111_18
    · exact alpha_part_111_19
    · exact alpha_part_111_20
    · exact alpha_part_111_21
    · exact alpha_part_111_22
    · exact alpha_part_111_23
    · exact alpha_part_111_24
    · exact alpha_part_111_25
    · exact alpha_part_111_26
    · exact alpha_part_111_27
    · exact alpha_part_111_28
    · exact alpha_part_111_29
    · exact alpha_part_111_30
    · exact alpha_part_111_31
    · exact alpha_part_111_32
    · exact alpha_part_111_33
    · exact alpha_part_111_34
    · exact alpha_part_111_35
    · exact alpha_part_111_36
    · exact alpha_part_111_37
    · exact alpha_part_111_38
    · exact alpha_part_111_39
    · exact alpha_part_111_40
    · exact alpha_part_111_41
    · exact alpha_part_111_42
    · exact alpha_part_111_43
    · exact alpha_part_111_44
    · exact alpha_part_111_45
    · exact alpha_part_111_46
    · exact alpha_part_111_47
    · exact alpha_part_111_48
    · exact alpha_part_111_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
