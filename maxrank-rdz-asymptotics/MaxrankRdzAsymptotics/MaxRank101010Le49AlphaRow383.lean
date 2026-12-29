module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized383 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178247366421410624075714454 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_383 (col : Nat) : specialized383 col = jrNat 383 col := by
  rfl

def alphaSpecial383 (b : Nat) : Nat :=
  sumNat (fun j => (specialized383 (20*b+j) - if 383 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_383 (b : Nat) : alphaPart 383 b = alphaSpecial383 b := by
  unfold alphaPart alphaSpecial383
  simp only [specialized_correct_383]

theorem alpha_part_383_0 : alphaPart 383 0 = 4006281894275677782030748 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_1 : alphaPart 383 1 = 5423007664947703395627243 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_2 : alphaPart 383 2 = 4046896266057677131792656 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_3 : alphaPart 383 3 = 4176832031252090153680601 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_4 : alphaPart 383 4 = 6132356639407362428999690 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_5 : alphaPart 383 5 = 4603831100701158036462376 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_6 : alphaPart 383 6 = 6960769463582741034104365 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_7 : alphaPart 383 7 = 6051862992945105259045854 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_8 : alphaPart 383 8 = 4003496103485803465842363 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_9 : alphaPart 383 9 = 5518333390679011720473959 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_10 : alphaPart 383 10 = 5118470000634070383216581 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_11 : alphaPart 383 11 = 5707523995314732736385169 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_12 : alphaPart 383 12 = 6427519201142022092860815 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_13 : alphaPart 383 13 = 5266122447863277545453886 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_14 : alphaPart 383 14 = 5901172977063724702284230 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_15 : alphaPart 383 15 = 6079933215592694768351055 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_16 : alphaPart 383 16 = 5460041008075860851850298 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_17 : alphaPart 383 17 = 5659856708512121529626439 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_18 : alphaPart 383 18 = 6709450849922726627210186 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_19 : alphaPart 383 19 = 6100318304209499827924210 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_20 : alphaPart 383 20 = 5098337460325599712973547 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_21 : alphaPart 383 21 = 6330412458122880326025046 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_22 : alphaPart 383 22 = 6782962209012661093845507 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_23 : alphaPart 383 23 = 6001228987694182998608410 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_24 : alphaPart 383 24 = 4905927627804127539116447 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_25 : alphaPart 383 25 = 5214165291578666719357478 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_26 : alphaPart 383 26 = 4811825120381729906090858 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_27 : alphaPart 383 27 = 5129901922424637826309430 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_28 : alphaPart 383 28 = 5660916093403614612489055 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_29 : alphaPart 383 29 = 6181059157929129919543747 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_30 : alphaPart 383 30 = 6139493844456617901652576 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_31 : alphaPart 383 31 = 4583493411975038670459608 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_32 : alphaPart 383 32 = 5175211679940408610069291 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_33 : alphaPart 383 33 = 5653244115978821970443074 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_34 : alphaPart 383 34 = 4665133289603870212619881 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_35 : alphaPart 383 35 = 5013469731610987744997107 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_36 : alphaPart 383 36 = 6026076477874843873741130 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_37 : alphaPart 383 37 = 6557530151285101107802589 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_38 : alphaPart 383 38 = 5902044836799827842725572 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_39 : alphaPart 383 39 = 5004959370285575717171246 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_40 : alphaPart 383 40 = 7506046813901152946095340 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_41 : alphaPart 383 41 = 2867214305718330613674684 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_42 : alphaPart 383 42 = 5656001131342541277732288 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_43 : alphaPart 383 43 = 6017331734111396244188369 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_44 : alphaPart 383 44 = 5500332611827325246924656 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_45 : alphaPart 383 45 = 4151166143422770517465408 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_46 : alphaPart 383 46 = 5448185949255858224509469 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_47 : alphaPart 383 47 = 5215865088496620422778845 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_48 : alphaPart 383 48 = 5161238706937722951553019 := by
  rw [alpha_special_eq_383]
  decide +kernel
theorem alpha_part_383_49 : alphaPart 383 49 = 7455411918761793643522902 := by
  rw [alpha_special_eq_383]
  decide +kernel

def alphaValues383 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4006281894275677782030748 else (if b < 2 then 5423007664947703395627243 else 4046896266057677131792656)) else (if b < 4 then 4176832031252090153680601 else (if b < 5 then 6132356639407362428999690 else 4603831100701158036462376))) else (if b < 9 then (if b < 7 then 6960769463582741034104365 else (if b < 8 then 6051862992945105259045854 else 4003496103485803465842363)) else (if b < 10 then 5518333390679011720473959 else (if b < 11 then 5118470000634070383216581 else 5707523995314732736385169)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6427519201142022092860815 else (if b < 14 then 5266122447863277545453886 else 5901172977063724702284230)) else (if b < 16 then 6079933215592694768351055 else (if b < 17 then 5460041008075860851850298 else 5659856708512121529626439))) else (if b < 21 then (if b < 19 then 6709450849922726627210186 else (if b < 20 then 6100318304209499827924210 else 5098337460325599712973547)) else (if b < 23 then (if b < 22 then 6330412458122880326025046 else 6782962209012661093845507) else (if b < 24 then 6001228987694182998608410 else 4905927627804127539116447))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5214165291578666719357478 else (if b < 27 then 4811825120381729906090858 else 5129901922424637826309430)) else (if b < 29 then 5660916093403614612489055 else (if b < 30 then 6181059157929129919543747 else 6139493844456617901652576))) else (if b < 34 then (if b < 32 then 4583493411975038670459608 else (if b < 33 then 5175211679940408610069291 else 5653244115978821970443074)) else (if b < 35 then 4665133289603870212619881 else (if b < 36 then 5013469731610987744997107 else 6026076477874843873741130)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6557530151285101107802589 else (if b < 39 then 5902044836799827842725572 else 5004959370285575717171246)) else (if b < 41 then 7506046813901152946095340 else (if b < 42 then 2867214305718330613674684 else 5656001131342541277732288))) else (if b < 46 then (if b < 44 then 6017331734111396244188369 else (if b < 45 then 5500332611827325246924656 else 4151166143422770517465408)) else (if b < 48 then (if b < 47 then 5448185949255858224509469 else 5215865088496620422778845) else (if b < 49 then 5161238706937722951553019 else 7455411918761793643522902))))))

theorem alpha_row_383 : alphaRow 383 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 383 380000000000000000000000000 alphaValues383
  · intro b
    fin_cases b
    · exact alpha_part_383_0
    · exact alpha_part_383_1
    · exact alpha_part_383_2
    · exact alpha_part_383_3
    · exact alpha_part_383_4
    · exact alpha_part_383_5
    · exact alpha_part_383_6
    · exact alpha_part_383_7
    · exact alpha_part_383_8
    · exact alpha_part_383_9
    · exact alpha_part_383_10
    · exact alpha_part_383_11
    · exact alpha_part_383_12
    · exact alpha_part_383_13
    · exact alpha_part_383_14
    · exact alpha_part_383_15
    · exact alpha_part_383_16
    · exact alpha_part_383_17
    · exact alpha_part_383_18
    · exact alpha_part_383_19
    · exact alpha_part_383_20
    · exact alpha_part_383_21
    · exact alpha_part_383_22
    · exact alpha_part_383_23
    · exact alpha_part_383_24
    · exact alpha_part_383_25
    · exact alpha_part_383_26
    · exact alpha_part_383_27
    · exact alpha_part_383_28
    · exact alpha_part_383_29
    · exact alpha_part_383_30
    · exact alpha_part_383_31
    · exact alpha_part_383_32
    · exact alpha_part_383_33
    · exact alpha_part_383_34
    · exact alpha_part_383_35
    · exact alpha_part_383_36
    · exact alpha_part_383_37
    · exact alpha_part_383_38
    · exact alpha_part_383_39
    · exact alpha_part_383_40
    · exact alpha_part_383_41
    · exact alpha_part_383_42
    · exact alpha_part_383_43
    · exact alpha_part_383_44
    · exact alpha_part_383_45
    · exact alpha_part_383_46
    · exact alpha_part_383_47
    · exact alpha_part_383_48
    · exact alpha_part_383_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
