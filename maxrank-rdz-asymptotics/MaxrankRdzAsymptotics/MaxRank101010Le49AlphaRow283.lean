module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized283 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178839815991505959606313827 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_283 (col : Nat) : specialized283 col = jrNat 283 col := by
  rfl

def alphaSpecial283 (b : Nat) : Nat :=
  sumNat (fun j => (specialized283 (20*b+j) - if 283 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_283 (b : Nat) : alphaPart 283 b = alphaSpecial283 b := by
  unfold alphaPart alphaSpecial283
  simp only [specialized_correct_283]

theorem alpha_part_283_0 : alphaPart 283 0 = 5659686375388391981683285 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_1 : alphaPart 283 1 = 4049881101842587871922561 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_2 : alphaPart 283 2 = 5046694115119145908340299 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_3 : alphaPart 283 3 = 6528677405426591050527170 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_4 : alphaPart 283 4 = 4909525991667109188858913 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_5 : alphaPart 283 5 = 6619896977855578384733779 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_6 : alphaPart 283 6 = 4534764714643803289906725 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_7 : alphaPart 283 7 = 5471106040487730292205157 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_8 : alphaPart 283 8 = 4530267090311703366889217 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_9 : alphaPart 283 9 = 4811803266759480027283239 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_10 : alphaPart 283 10 = 4027139116104684643949948 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_11 : alphaPart 283 11 = 3468847199796774595666959 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_12 : alphaPart 283 12 = 4949454089481153063313256 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_13 : alphaPart 283 13 = 5126395963809241850328120 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_14 : alphaPart 283 14 = 5178345927337812867238236 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_15 : alphaPart 283 15 = 5440585056385219714221168 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_16 : alphaPart 283 16 = 3795450632300134594966638 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_17 : alphaPart 283 17 = 4401026370160278613707527 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_18 : alphaPart 283 18 = 5345575623864108762184680 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_19 : alphaPart 283 19 = 4785050902955234586573310 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_20 : alphaPart 283 20 = 4215496804336934552301871 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_21 : alphaPart 283 21 = 4624717330975837247519545 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_22 : alphaPart 283 22 = 5314201403261547081422993 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_23 : alphaPart 283 23 = 6060500602055207655233624 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_24 : alphaPart 283 24 = 6382008928213810035329359 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_25 : alphaPart 283 25 = 5203894118010990814473143 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_26 : alphaPart 283 26 = 5041154455426751269047865 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_27 : alphaPart 283 27 = 3498861323535744878464516 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_28 : alphaPart 283 28 = 6979805378913102016197771 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_29 : alphaPart 283 29 = 5896725235446088560388674 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_30 : alphaPart 283 30 = 4279676490503332260646390 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_31 : alphaPart 283 31 = 4981850231655661246604979 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_32 : alphaPart 283 32 = 4641286381534869070456390 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_33 : alphaPart 283 33 = 4277601291059317245265287 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_34 : alphaPart 283 34 = 6569859517852960498881320 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_35 : alphaPart 283 35 = 5089707164153008749452400 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_36 : alphaPart 283 36 = 3961105730205962306682893 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_37 : alphaPart 283 37 = 5852605668058084806794087 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_38 : alphaPart 283 38 = 3900716531006505549128185 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_39 : alphaPart 283 39 = 4159841321448891975967163 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_40 : alphaPart 283 40 = 4784999465662385020133225 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_41 : alphaPart 283 41 = 6555491470713951982655491 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_42 : alphaPart 283 42 = 3869120079890481303897246 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_43 : alphaPart 283 43 = 5715079013024444229918783 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_44 : alphaPart 283 44 = 5513760496435443908256059 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_45 : alphaPart 283 45 = 4107995615771268386533251 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_46 : alphaPart 283 46 = 5908935771606681695508970 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_47 : alphaPart 283 47 = 6838557775497468676727091 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_48 : alphaPart 283 48 = 4937696828053804686333293 := by
  rw [alpha_special_eq_283]
  decide +kernel
theorem alpha_part_283_49 : alphaPart 283 49 = 4422400064512499346834931 := by
  rw [alpha_special_eq_283]
  decide +kernel

def alphaValues283 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5659686375388391981683285 else (if b < 2 then 4049881101842587871922561 else 5046694115119145908340299)) else (if b < 4 then 6528677405426591050527170 else (if b < 5 then 4909525991667109188858913 else 6619896977855578384733779))) else (if b < 9 then (if b < 7 then 4534764714643803289906725 else (if b < 8 then 5471106040487730292205157 else 4530267090311703366889217)) else (if b < 10 then 4811803266759480027283239 else (if b < 11 then 4027139116104684643949948 else 3468847199796774595666959)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4949454089481153063313256 else (if b < 14 then 5126395963809241850328120 else 5178345927337812867238236)) else (if b < 16 then 5440585056385219714221168 else (if b < 17 then 3795450632300134594966638 else 4401026370160278613707527))) else (if b < 21 then (if b < 19 then 5345575623864108762184680 else (if b < 20 then 4785050902955234586573310 else 4215496804336934552301871)) else (if b < 23 then (if b < 22 then 4624717330975837247519545 else 5314201403261547081422993) else (if b < 24 then 6060500602055207655233624 else 6382008928213810035329359))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5203894118010990814473143 else (if b < 27 then 5041154455426751269047865 else 3498861323535744878464516)) else (if b < 29 then 6979805378913102016197771 else (if b < 30 then 5896725235446088560388674 else 4279676490503332260646390))) else (if b < 34 then (if b < 32 then 4981850231655661246604979 else (if b < 33 then 4641286381534869070456390 else 4277601291059317245265287)) else (if b < 35 then 6569859517852960498881320 else (if b < 36 then 5089707164153008749452400 else 3961105730205962306682893)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5852605668058084806794087 else (if b < 39 then 3900716531006505549128185 else 4159841321448891975967163)) else (if b < 41 then 4784999465662385020133225 else (if b < 42 then 6555491470713951982655491 else 3869120079890481303897246))) else (if b < 46 then (if b < 44 then 5715079013024444229918783 else (if b < 45 then 5513760496435443908256059 else 4107995615771268386533251)) else (if b < 48 then (if b < 47 then 5908935771606681695508970 else 6838557775497468676727091) else (if b < 49 then 4937696828053804686333293 else 4422400064512499346834931))))))

theorem alpha_row_283 : alphaRow 283 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 283 380000000000000000000000000 alphaValues283
  · intro b
    fin_cases b
    · exact alpha_part_283_0
    · exact alpha_part_283_1
    · exact alpha_part_283_2
    · exact alpha_part_283_3
    · exact alpha_part_283_4
    · exact alpha_part_283_5
    · exact alpha_part_283_6
    · exact alpha_part_283_7
    · exact alpha_part_283_8
    · exact alpha_part_283_9
    · exact alpha_part_283_10
    · exact alpha_part_283_11
    · exact alpha_part_283_12
    · exact alpha_part_283_13
    · exact alpha_part_283_14
    · exact alpha_part_283_15
    · exact alpha_part_283_16
    · exact alpha_part_283_17
    · exact alpha_part_283_18
    · exact alpha_part_283_19
    · exact alpha_part_283_20
    · exact alpha_part_283_21
    · exact alpha_part_283_22
    · exact alpha_part_283_23
    · exact alpha_part_283_24
    · exact alpha_part_283_25
    · exact alpha_part_283_26
    · exact alpha_part_283_27
    · exact alpha_part_283_28
    · exact alpha_part_283_29
    · exact alpha_part_283_30
    · exact alpha_part_283_31
    · exact alpha_part_283_32
    · exact alpha_part_283_33
    · exact alpha_part_283_34
    · exact alpha_part_283_35
    · exact alpha_part_283_36
    · exact alpha_part_283_37
    · exact alpha_part_283_38
    · exact alpha_part_283_39
    · exact alpha_part_283_40
    · exact alpha_part_283_41
    · exact alpha_part_283_42
    · exact alpha_part_283_43
    · exact alpha_part_283_44
    · exact alpha_part_283_45
    · exact alpha_part_283_46
    · exact alpha_part_283_47
    · exact alpha_part_283_48
    · exact alpha_part_283_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
