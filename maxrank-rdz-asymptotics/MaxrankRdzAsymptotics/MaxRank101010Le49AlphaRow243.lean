module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized243 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177098979097947964356846932 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_243 (col : Nat) : specialized243 col = jrNat 243 col := by
  rfl

def alphaSpecial243 (b : Nat) : Nat :=
  sumNat (fun j => (specialized243 (20*b+j) - if 243 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_243 (b : Nat) : alphaPart 243 b = alphaSpecial243 b := by
  unfold alphaPart alphaSpecial243
  simp only [specialized_correct_243]

theorem alpha_part_243_0 : alphaPart 243 0 = 6405655006801678588758423 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_1 : alphaPart 243 1 = 5974288795560909516629553 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_2 : alphaPart 243 2 = 5426980750269324735132145 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_3 : alphaPart 243 3 = 5509651109030163208633250 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_4 : alphaPart 243 4 = 6357346295081475403521531 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_5 : alphaPart 243 5 = 5915738359375717375457595 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_6 : alphaPart 243 6 = 4986802486231154599947933 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_7 : alphaPart 243 7 = 5026742449245146794278558 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_8 : alphaPart 243 8 = 5070100486526010091323430 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_9 : alphaPart 243 9 = 4048143409089400783272813 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_10 : alphaPart 243 10 = 4151113839779660316122404 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_11 : alphaPart 243 11 = 6218215476417237017945404 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_12 : alphaPart 243 12 = 4656856655271280973881978 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_13 : alphaPart 243 13 = 3285977289907464432735345 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_14 : alphaPart 243 14 = 5233952561888964534913183 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_15 : alphaPart 243 15 = 6290748652328849363441760 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_16 : alphaPart 243 16 = 6085934507914678117159636 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_17 : alphaPart 243 17 = 5158723504545895655764605 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_18 : alphaPart 243 18 = 4762097106753139310531352 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_19 : alphaPart 243 19 = 3885858632433390859694208 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_20 : alphaPart 243 20 = 5450905765091630018746150 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_21 : alphaPart 243 21 = 4083990898594548713149651 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_22 : alphaPart 243 22 = 4413845830345876501717247 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_23 : alphaPart 243 23 = 6832012185907417379413632 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_24 : alphaPart 243 24 = 5076420590860158924705848 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_25 : alphaPart 243 25 = 4784752254325565982651291 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_26 : alphaPart 243 26 = 3543011346655177416052531 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_27 : alphaPart 243 27 = 4129938912552477069643150 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_28 : alphaPart 243 28 = 3586952848840485746388456 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_29 : alphaPart 243 29 = 4584069629140522445850113 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_30 : alphaPart 243 30 = 3731577166605912964181155 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_31 : alphaPart 243 31 = 4815923665204085368502394 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_32 : alphaPart 243 32 = 6116400182200152845308847 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_33 : alphaPart 243 33 = 5234302617150146951061487 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_34 : alphaPart 243 34 = 4505060674385604797384297 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_35 : alphaPart 243 35 = 5188571965400176857724752 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_36 : alphaPart 243 36 = 4821432229496959376870908 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_37 : alphaPart 243 37 = 6040163239966448149217747 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_38 : alphaPart 243 38 = 6594296575041259353566931 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_39 : alphaPart 243 39 = 4544209483737841411653369 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_40 : alphaPart 243 40 = 4968177789272871392845469 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_41 : alphaPart 243 41 = 5066987309853906967175316 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_42 : alphaPart 243 42 = 6555084895275240851565163 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_43 : alphaPart 243 43 = 4746904310035331782715280 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_44 : alphaPart 243 44 = 3361483705697055489319411 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_45 : alphaPart 243 45 = 5679368396513033084458949 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_46 : alphaPart 243 46 = 6484248325969382471054593 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_47 : alphaPart 243 47 = 4250329633638475558398343 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_48 : alphaPart 243 48 = 5514178010618218458891103 := by
  rw [alpha_special_eq_243]
  decide +kernel
theorem alpha_part_243_49 : alphaPart 243 49 = 5222906249340985735103601 := by
  rw [alpha_special_eq_243]
  decide +kernel

def alphaValues243 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6405655006801678588758423 else (if b < 2 then 5974288795560909516629553 else 5426980750269324735132145)) else (if b < 4 then 5509651109030163208633250 else (if b < 5 then 6357346295081475403521531 else 5915738359375717375457595))) else (if b < 9 then (if b < 7 then 4986802486231154599947933 else (if b < 8 then 5026742449245146794278558 else 5070100486526010091323430)) else (if b < 10 then 4048143409089400783272813 else (if b < 11 then 4151113839779660316122404 else 6218215476417237017945404)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4656856655271280973881978 else (if b < 14 then 3285977289907464432735345 else 5233952561888964534913183)) else (if b < 16 then 6290748652328849363441760 else (if b < 17 then 6085934507914678117159636 else 5158723504545895655764605))) else (if b < 21 then (if b < 19 then 4762097106753139310531352 else (if b < 20 then 3885858632433390859694208 else 5450905765091630018746150)) else (if b < 23 then (if b < 22 then 4083990898594548713149651 else 4413845830345876501717247) else (if b < 24 then 6832012185907417379413632 else 5076420590860158924705848))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4784752254325565982651291 else (if b < 27 then 3543011346655177416052531 else 4129938912552477069643150)) else (if b < 29 then 3586952848840485746388456 else (if b < 30 then 4584069629140522445850113 else 3731577166605912964181155))) else (if b < 34 then (if b < 32 then 4815923665204085368502394 else (if b < 33 then 6116400182200152845308847 else 5234302617150146951061487)) else (if b < 35 then 4505060674385604797384297 else (if b < 36 then 5188571965400176857724752 else 4821432229496959376870908)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6040163239966448149217747 else (if b < 39 then 6594296575041259353566931 else 4544209483737841411653369)) else (if b < 41 then 4968177789272871392845469 else (if b < 42 then 5066987309853906967175316 else 6555084895275240851565163))) else (if b < 46 then (if b < 44 then 4746904310035331782715280 else (if b < 45 then 3361483705697055489319411 else 5679368396513033084458949)) else (if b < 48 then (if b < 47 then 6484248325969382471054593 else 4250329633638475558398343) else (if b < 49 then 5514178010618218458891103 else 5222906249340985735103601))))))

theorem alpha_row_243 : alphaRow 243 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 243 380000000000000000000000000 alphaValues243
  · intro b
    fin_cases b
    · exact alpha_part_243_0
    · exact alpha_part_243_1
    · exact alpha_part_243_2
    · exact alpha_part_243_3
    · exact alpha_part_243_4
    · exact alpha_part_243_5
    · exact alpha_part_243_6
    · exact alpha_part_243_7
    · exact alpha_part_243_8
    · exact alpha_part_243_9
    · exact alpha_part_243_10
    · exact alpha_part_243_11
    · exact alpha_part_243_12
    · exact alpha_part_243_13
    · exact alpha_part_243_14
    · exact alpha_part_243_15
    · exact alpha_part_243_16
    · exact alpha_part_243_17
    · exact alpha_part_243_18
    · exact alpha_part_243_19
    · exact alpha_part_243_20
    · exact alpha_part_243_21
    · exact alpha_part_243_22
    · exact alpha_part_243_23
    · exact alpha_part_243_24
    · exact alpha_part_243_25
    · exact alpha_part_243_26
    · exact alpha_part_243_27
    · exact alpha_part_243_28
    · exact alpha_part_243_29
    · exact alpha_part_243_30
    · exact alpha_part_243_31
    · exact alpha_part_243_32
    · exact alpha_part_243_33
    · exact alpha_part_243_34
    · exact alpha_part_243_35
    · exact alpha_part_243_36
    · exact alpha_part_243_37
    · exact alpha_part_243_38
    · exact alpha_part_243_39
    · exact alpha_part_243_40
    · exact alpha_part_243_41
    · exact alpha_part_243_42
    · exact alpha_part_243_43
    · exact alpha_part_243_44
    · exact alpha_part_243_45
    · exact alpha_part_243_46
    · exact alpha_part_243_47
    · exact alpha_part_243_48
    · exact alpha_part_243_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
