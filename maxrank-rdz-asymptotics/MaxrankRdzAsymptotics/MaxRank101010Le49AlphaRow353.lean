module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized353 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177232382663022634189772968 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_353 (col : Nat) : specialized353 col = jrNat 353 col := by
  rfl

def alphaSpecial353 (b : Nat) : Nat :=
  sumNat (fun j => (specialized353 (20*b+j) - if 353 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_353 (b : Nat) : alphaPart 353 b = alphaSpecial353 b := by
  unfold alphaPart alphaSpecial353
  simp only [specialized_correct_353]

theorem alpha_part_353_0 : alphaPart 353 0 = 5867028704633185667590130 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_1 : alphaPart 353 1 = 7162149132407430035695103 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_2 : alphaPart 353 2 = 4649609364648982749555671 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_3 : alphaPart 353 3 = 6834488047189277005439922 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_4 : alphaPart 353 4 = 3373262764768677567106761 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_5 : alphaPart 353 5 = 6107996229648640592695480 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_6 : alphaPart 353 6 = 4526039231914854818928190 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_7 : alphaPart 353 7 = 6438527051897242544249381 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_8 : alphaPart 353 8 = 7793146876555836396124128 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_9 : alphaPart 353 9 = 5693105425168262798421517 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_10 : alphaPart 353 10 = 5496745541067523124102010 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_11 : alphaPart 353 11 = 4670998890395347550333446 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_12 : alphaPart 353 12 = 5111060978271769236035529 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_13 : alphaPart 353 13 = 5212801952334397307364639 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_14 : alphaPart 353 14 = 4848123182575351948436433 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_15 : alphaPart 353 15 = 4801892081443762276943910 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_16 : alphaPart 353 16 = 5767469700099549036531631 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_17 : alphaPart 353 17 = 5117598464160358973134070 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_18 : alphaPart 353 18 = 6478485075187516652598381 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_19 : alphaPart 353 19 = 7443989548123551924314294 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_20 : alphaPart 353 20 = 4839817083460687038901694 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_21 : alphaPart 353 21 = 5283631118460161909589469 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_22 : alphaPart 353 22 = 7210436917280888266601037 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_23 : alphaPart 353 23 = 7406372770645851029047691 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_24 : alphaPart 353 24 = 7753023135044262602517804 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_25 : alphaPart 353 25 = 6473467776234208000569289 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_26 : alphaPart 353 26 = 5692524798853786179336335 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_27 : alphaPart 353 27 = 5171082100695654498434827 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_28 : alphaPart 353 28 = 5310950587068622012091963 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_29 : alphaPart 353 29 = 6087864023098566807150016 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_30 : alphaPart 353 30 = 4964068905915517612427073 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_31 : alphaPart 353 31 = 4476583875628371630595403 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_32 : alphaPart 353 32 = 5074937040562497636905726 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_33 : alphaPart 353 33 = 4940851119677713903187934 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_34 : alphaPart 353 34 = 5114903183408997976281733 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_35 : alphaPart 353 35 = 6390334814486639311172295 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_36 : alphaPart 353 36 = 5373478285500726007065851 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_37 : alphaPart 353 37 = 5864755821393216264077306 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_38 : alphaPart 353 38 = 6415407364738007030581925 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_39 : alphaPart 353 39 = 5288466064788603936837109 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_40 : alphaPart 353 40 = 6526203525786984368013301 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_41 : alphaPart 353 41 = 5116577673498085008672391 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_42 : alphaPart 353 42 = 5481992211935406861560703 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_43 : alphaPart 353 43 = 6859954275410558103967252 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_44 : alphaPart 353 44 = 6034691318527355771773561 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_45 : alphaPart 353 45 = 4074488602693060243459757 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_46 : alphaPart 353 46 = 7164394585524239382102884 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_47 : alphaPart 353 47 = 4809492547381709134535967 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_48 : alphaPart 353 48 = 6861744046608240693497206 := by
  rw [alpha_special_eq_353]
  decide +kernel
theorem alpha_part_353_49 : alphaPart 353 49 = 5701622853484545457455730 := by
  rw [alpha_special_eq_353]
  decide +kernel

def alphaValues353 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5867028704633185667590130 else (if b < 2 then 7162149132407430035695103 else 4649609364648982749555671)) else (if b < 4 then 6834488047189277005439922 else (if b < 5 then 3373262764768677567106761 else 6107996229648640592695480))) else (if b < 9 then (if b < 7 then 4526039231914854818928190 else (if b < 8 then 6438527051897242544249381 else 7793146876555836396124128)) else (if b < 10 then 5693105425168262798421517 else (if b < 11 then 5496745541067523124102010 else 4670998890395347550333446)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5111060978271769236035529 else (if b < 14 then 5212801952334397307364639 else 4848123182575351948436433)) else (if b < 16 then 4801892081443762276943910 else (if b < 17 then 5767469700099549036531631 else 5117598464160358973134070))) else (if b < 21 then (if b < 19 then 6478485075187516652598381 else (if b < 20 then 7443989548123551924314294 else 4839817083460687038901694)) else (if b < 23 then (if b < 22 then 5283631118460161909589469 else 7210436917280888266601037) else (if b < 24 then 7406372770645851029047691 else 7753023135044262602517804))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6473467776234208000569289 else (if b < 27 then 5692524798853786179336335 else 5171082100695654498434827)) else (if b < 29 then 5310950587068622012091963 else (if b < 30 then 6087864023098566807150016 else 4964068905915517612427073))) else (if b < 34 then (if b < 32 then 4476583875628371630595403 else (if b < 33 then 5074937040562497636905726 else 4940851119677713903187934)) else (if b < 35 then 5114903183408997976281733 else (if b < 36 then 6390334814486639311172295 else 5373478285500726007065851)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5864755821393216264077306 else (if b < 39 then 6415407364738007030581925 else 5288466064788603936837109)) else (if b < 41 then 6526203525786984368013301 else (if b < 42 then 5116577673498085008672391 else 5481992211935406861560703))) else (if b < 46 then (if b < 44 then 6859954275410558103967252 else (if b < 45 then 6034691318527355771773561 else 4074488602693060243459757)) else (if b < 48 then (if b < 47 then 7164394585524239382102884 else 4809492547381709134535967) else (if b < 49 then 6861744046608240693497206 else 5701622853484545457455730))))))

theorem alpha_row_353 : alphaRow 353 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 353 380000000000000000000000000 alphaValues353
  · intro b
    fin_cases b
    · exact alpha_part_353_0
    · exact alpha_part_353_1
    · exact alpha_part_353_2
    · exact alpha_part_353_3
    · exact alpha_part_353_4
    · exact alpha_part_353_5
    · exact alpha_part_353_6
    · exact alpha_part_353_7
    · exact alpha_part_353_8
    · exact alpha_part_353_9
    · exact alpha_part_353_10
    · exact alpha_part_353_11
    · exact alpha_part_353_12
    · exact alpha_part_353_13
    · exact alpha_part_353_14
    · exact alpha_part_353_15
    · exact alpha_part_353_16
    · exact alpha_part_353_17
    · exact alpha_part_353_18
    · exact alpha_part_353_19
    · exact alpha_part_353_20
    · exact alpha_part_353_21
    · exact alpha_part_353_22
    · exact alpha_part_353_23
    · exact alpha_part_353_24
    · exact alpha_part_353_25
    · exact alpha_part_353_26
    · exact alpha_part_353_27
    · exact alpha_part_353_28
    · exact alpha_part_353_29
    · exact alpha_part_353_30
    · exact alpha_part_353_31
    · exact alpha_part_353_32
    · exact alpha_part_353_33
    · exact alpha_part_353_34
    · exact alpha_part_353_35
    · exact alpha_part_353_36
    · exact alpha_part_353_37
    · exact alpha_part_353_38
    · exact alpha_part_353_39
    · exact alpha_part_353_40
    · exact alpha_part_353_41
    · exact alpha_part_353_42
    · exact alpha_part_353_43
    · exact alpha_part_353_44
    · exact alpha_part_353_45
    · exact alpha_part_353_46
    · exact alpha_part_353_47
    · exact alpha_part_353_48
    · exact alpha_part_353_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
