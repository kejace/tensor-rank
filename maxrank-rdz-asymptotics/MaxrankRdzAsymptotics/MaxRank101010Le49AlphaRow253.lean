module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized253 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175989111383710609785939645 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_253 (col : Nat) : specialized253 col = jrNat 253 col := by
  rfl

def alphaSpecial253 (b : Nat) : Nat :=
  sumNat (fun j => (specialized253 (20*b+j) - if 253 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_253 (b : Nat) : alphaPart 253 b = alphaSpecial253 b := by
  unfold alphaPart alphaSpecial253
  simp only [specialized_correct_253]

theorem alpha_part_253_0 : alphaPart 253 0 = 5295081161903188812311983 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_1 : alphaPart 253 1 = 4187475862187286706230100 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_2 : alphaPart 253 2 = 4055096712260153585888719 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_3 : alphaPart 253 3 = 5029001906732655095309700 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_4 : alphaPart 253 4 = 4058907412480373487211843 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_5 : alphaPart 253 5 = 5594731717953884022323944 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_6 : alphaPart 253 6 = 3555395156974470747051415 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_7 : alphaPart 253 7 = 4532436126338022951089029 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_8 : alphaPart 253 8 = 5119764657039492305958997 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_9 : alphaPart 253 9 = 4382243346982896681362845 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_10 : alphaPart 253 10 = 5055153266989551472698987 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_11 : alphaPart 253 11 = 3331137999460436310640027 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_12 : alphaPart 253 12 = 4408767657057378576248306 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_13 : alphaPart 253 13 = 5506281592448359283984365 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_14 : alphaPart 253 14 = 4524563979239358032748015 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_15 : alphaPart 253 15 = 5257635910235744500147274 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_16 : alphaPart 253 16 = 3731228397961930397929013 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_17 : alphaPart 253 17 = 3965973318391061824621180 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_18 : alphaPart 253 18 = 5475965496957453739810608 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_19 : alphaPart 253 19 = 4641155031682415591202605 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_20 : alphaPart 253 20 = 6164289837819987186125458 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_21 : alphaPart 253 21 = 3719065067441296920274271 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_22 : alphaPart 253 22 = 6685850323930613738788445 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_23 : alphaPart 253 23 = 5521021746598399850073073 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_24 : alphaPart 253 24 = 4674479118174751483288600 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_25 : alphaPart 253 25 = 5292351703106604349326493 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_26 : alphaPart 253 26 = 4742081962126373562559133 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_27 : alphaPart 253 27 = 4673679296445595185229454 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_28 : alphaPart 253 28 = 5877448491199015310758050 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_29 : alphaPart 253 29 = 5418798603410967460059333 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_30 : alphaPart 253 30 = 6041734360873406724758592 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_31 : alphaPart 253 31 = 5000577198798700788832242 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_32 : alphaPart 253 32 = 5274229174207144983807034 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_33 : alphaPart 253 33 = 4119345272895136475528529 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_34 : alphaPart 253 34 = 4203630499610389451153878 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_35 : alphaPart 253 35 = 4372434492517206292780751 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_36 : alphaPart 253 36 = 4942278303242144423150068 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_37 : alphaPart 253 37 = 5139318086641162854308768 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_38 : alphaPart 253 38 = 4300694277825543089147300 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_39 : alphaPart 253 39 = 4200095222064364029392829 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_40 : alphaPart 253 40 = 4893064976553316946907527 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_41 : alphaPart 253 41 = 4692834763531324389416586 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_42 : alphaPart 253 42 = 5776860891578342510383541 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_43 : alphaPart 253 43 = 5026213072745858559902569 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_44 : alphaPart 253 44 = 5426059769313707254630238 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_45 : alphaPart 253 45 = 3734667466778506342254361 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_46 : alphaPart 253 46 = 5877227944347580883944101 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_47 : alphaPart 253 47 = 2468930150478060793126539 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_48 : alphaPart 253 48 = 4231665031406856253074187 := by
  rw [alpha_special_eq_253]
  decide +kernel
theorem alpha_part_253_49 : alphaPart 253 49 = 4674740267858101966897904 := by
  rw [alpha_special_eq_253]
  decide +kernel

def alphaValues253 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5295081161903188812311983 else (if b < 2 then 4187475862187286706230100 else 4055096712260153585888719)) else (if b < 4 then 5029001906732655095309700 else (if b < 5 then 4058907412480373487211843 else 5594731717953884022323944))) else (if b < 9 then (if b < 7 then 3555395156974470747051415 else (if b < 8 then 4532436126338022951089029 else 5119764657039492305958997)) else (if b < 10 then 4382243346982896681362845 else (if b < 11 then 5055153266989551472698987 else 3331137999460436310640027)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4408767657057378576248306 else (if b < 14 then 5506281592448359283984365 else 4524563979239358032748015)) else (if b < 16 then 5257635910235744500147274 else (if b < 17 then 3731228397961930397929013 else 3965973318391061824621180))) else (if b < 21 then (if b < 19 then 5475965496957453739810608 else (if b < 20 then 4641155031682415591202605 else 6164289837819987186125458)) else (if b < 23 then (if b < 22 then 3719065067441296920274271 else 6685850323930613738788445) else (if b < 24 then 5521021746598399850073073 else 4674479118174751483288600))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5292351703106604349326493 else (if b < 27 then 4742081962126373562559133 else 4673679296445595185229454)) else (if b < 29 then 5877448491199015310758050 else (if b < 30 then 5418798603410967460059333 else 6041734360873406724758592))) else (if b < 34 then (if b < 32 then 5000577198798700788832242 else (if b < 33 then 5274229174207144983807034 else 4119345272895136475528529)) else (if b < 35 then 4203630499610389451153878 else (if b < 36 then 4372434492517206292780751 else 4942278303242144423150068)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5139318086641162854308768 else (if b < 39 then 4300694277825543089147300 else 4200095222064364029392829)) else (if b < 41 then 4893064976553316946907527 else (if b < 42 then 4692834763531324389416586 else 5776860891578342510383541))) else (if b < 46 then (if b < 44 then 5026213072745858559902569 else (if b < 45 then 5426059769313707254630238 else 3734667466778506342254361)) else (if b < 48 then (if b < 47 then 5877227944347580883944101 else 2468930150478060793126539) else (if b < 49 then 4231665031406856253074187 else 4674740267858101966897904))))))

theorem alpha_row_253 : alphaRow 253 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 253 380000000000000000000000000 alphaValues253
  · intro b
    fin_cases b
    · exact alpha_part_253_0
    · exact alpha_part_253_1
    · exact alpha_part_253_2
    · exact alpha_part_253_3
    · exact alpha_part_253_4
    · exact alpha_part_253_5
    · exact alpha_part_253_6
    · exact alpha_part_253_7
    · exact alpha_part_253_8
    · exact alpha_part_253_9
    · exact alpha_part_253_10
    · exact alpha_part_253_11
    · exact alpha_part_253_12
    · exact alpha_part_253_13
    · exact alpha_part_253_14
    · exact alpha_part_253_15
    · exact alpha_part_253_16
    · exact alpha_part_253_17
    · exact alpha_part_253_18
    · exact alpha_part_253_19
    · exact alpha_part_253_20
    · exact alpha_part_253_21
    · exact alpha_part_253_22
    · exact alpha_part_253_23
    · exact alpha_part_253_24
    · exact alpha_part_253_25
    · exact alpha_part_253_26
    · exact alpha_part_253_27
    · exact alpha_part_253_28
    · exact alpha_part_253_29
    · exact alpha_part_253_30
    · exact alpha_part_253_31
    · exact alpha_part_253_32
    · exact alpha_part_253_33
    · exact alpha_part_253_34
    · exact alpha_part_253_35
    · exact alpha_part_253_36
    · exact alpha_part_253_37
    · exact alpha_part_253_38
    · exact alpha_part_253_39
    · exact alpha_part_253_40
    · exact alpha_part_253_41
    · exact alpha_part_253_42
    · exact alpha_part_253_43
    · exact alpha_part_253_44
    · exact alpha_part_253_45
    · exact alpha_part_253_46
    · exact alpha_part_253_47
    · exact alpha_part_253_48
    · exact alpha_part_253_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
