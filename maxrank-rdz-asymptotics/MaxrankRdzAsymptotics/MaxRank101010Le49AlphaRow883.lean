module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized883 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175968716297858144528281257 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_883 (col : Nat) : specialized883 col = jrNat 883 col := by
  rfl

def alphaSpecial883 (b : Nat) : Nat :=
  sumNat (fun j => (specialized883 (20*b+j) - if 883 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_883 (b : Nat) : alphaPart 883 b = alphaSpecial883 b := by
  unfold alphaPart alphaSpecial883
  simp only [specialized_correct_883]

theorem alpha_part_883_0 : alphaPart 883 0 = 4416451567702763757888652 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_1 : alphaPart 883 1 = 4753266176444791890000894 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_2 : alphaPart 883 2 = 5447839735835977551610153 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_3 : alphaPart 883 3 = 4356958499674222672383025 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_4 : alphaPart 883 4 = 4108182184099271426763453 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_5 : alphaPart 883 5 = 5565781204151312152733688 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_6 : alphaPart 883 6 = 5298405517659818642427513 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_7 : alphaPart 883 7 = 5456833139222550428723046 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_8 : alphaPart 883 8 = 6053250813908537062074245 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_9 : alphaPart 883 9 = 4652883285734760493017988 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_10 : alphaPart 883 10 = 5555310644206156951295679 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_11 : alphaPart 883 11 = 5794857141920164239620304 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_12 : alphaPart 883 12 = 6021684512716972448039449 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_13 : alphaPart 883 13 = 7059886138713648485479122 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_14 : alphaPart 883 14 = 4696459197652028890661007 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_15 : alphaPart 883 15 = 4770698612807887381072538 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_16 : alphaPart 883 16 = 4565854658489914798128426 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_17 : alphaPart 883 17 = 5205087201305767751844345 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_18 : alphaPart 883 18 = 5317064919438528656600081 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_19 : alphaPart 883 19 = 5097750913717835148046482 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_20 : alphaPart 883 20 = 5507478422652537864355645 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_21 : alphaPart 883 21 = 4627830648696198514178957 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_22 : alphaPart 883 22 = 6701606802644229599199509 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_23 : alphaPart 883 23 = 4630196812847432672922644 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_24 : alphaPart 883 24 = 5037640935156543032570974 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_25 : alphaPart 883 25 = 4732418689503972252765962 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_26 : alphaPart 883 26 = 3793430027357882278708121 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_27 : alphaPart 883 27 = 5569674553912173493687250 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_28 : alphaPart 883 28 = 3990719488153418628911281 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_29 : alphaPart 883 29 = 5002708286655739901541773 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_30 : alphaPart 883 30 = 6735667936544611565851972 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_31 : alphaPart 883 31 = 5125881678884840361201054 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_32 : alphaPart 883 32 = 4755247138705006606540811 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_33 : alphaPart 883 33 = 4420805306011112479824973 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_34 : alphaPart 883 34 = 5486813107086327585028276 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_35 : alphaPart 883 35 = 4721125045157044215170417 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_36 : alphaPart 883 36 = 5527672310299841802572773 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_37 : alphaPart 883 37 = 5322854760813577995370052 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_38 : alphaPart 883 38 = 4204185121427674414202087 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_39 : alphaPart 883 39 = 5338148594665671349674207 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_40 : alphaPart 883 40 = 5561551900556798573620329 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_41 : alphaPart 883 41 = 4908654921289609811917800 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_42 : alphaPart 883 42 = 4418197804102503608796881 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_43 : alphaPart 883 43 = 3939390431630088898877109 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_44 : alphaPart 883 44 = 5650184895917036543827890 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_45 : alphaPart 883 45 = 6285611935136446690027227 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_46 : alphaPart 883 46 = 6016941988565058685358725 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_47 : alphaPart 883 47 = 4710406970220830862177625 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_48 : alphaPart 883 48 = 4962685421834069017973994 := by
  rw [alpha_special_eq_883]
  decide +kernel
theorem alpha_part_883_49 : alphaPart 883 49 = 5365566775236748840214177 := by
  rw [alpha_special_eq_883]
  decide +kernel

def alphaValues883 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4416451567702763757888652 else (if b < 2 then 4753266176444791890000894 else 5447839735835977551610153)) else (if b < 4 then 4356958499674222672383025 else (if b < 5 then 4108182184099271426763453 else 5565781204151312152733688))) else (if b < 9 then (if b < 7 then 5298405517659818642427513 else (if b < 8 then 5456833139222550428723046 else 6053250813908537062074245)) else (if b < 10 then 4652883285734760493017988 else (if b < 11 then 5555310644206156951295679 else 5794857141920164239620304)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6021684512716972448039449 else (if b < 14 then 7059886138713648485479122 else 4696459197652028890661007)) else (if b < 16 then 4770698612807887381072538 else (if b < 17 then 4565854658489914798128426 else 5205087201305767751844345))) else (if b < 21 then (if b < 19 then 5317064919438528656600081 else (if b < 20 then 5097750913717835148046482 else 5507478422652537864355645)) else (if b < 23 then (if b < 22 then 4627830648696198514178957 else 6701606802644229599199509) else (if b < 24 then 4630196812847432672922644 else 5037640935156543032570974))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4732418689503972252765962 else (if b < 27 then 3793430027357882278708121 else 5569674553912173493687250)) else (if b < 29 then 3990719488153418628911281 else (if b < 30 then 5002708286655739901541773 else 6735667936544611565851972))) else (if b < 34 then (if b < 32 then 5125881678884840361201054 else (if b < 33 then 4755247138705006606540811 else 4420805306011112479824973)) else (if b < 35 then 5486813107086327585028276 else (if b < 36 then 4721125045157044215170417 else 5527672310299841802572773)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5322854760813577995370052 else (if b < 39 then 4204185121427674414202087 else 5338148594665671349674207)) else (if b < 41 then 5561551900556798573620329 else (if b < 42 then 4908654921289609811917800 else 4418197804102503608796881))) else (if b < 46 then (if b < 44 then 3939390431630088898877109 else (if b < 45 then 5650184895917036543827890 else 6285611935136446690027227)) else (if b < 48 then (if b < 47 then 6016941988565058685358725 else 4710406970220830862177625) else (if b < 49 then 4962685421834069017973994 else 5365566775236748840214177))))))

theorem alpha_row_883 : alphaRow 883 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 883 380000000000000000000000000 alphaValues883
  · intro b
    fin_cases b
    · exact alpha_part_883_0
    · exact alpha_part_883_1
    · exact alpha_part_883_2
    · exact alpha_part_883_3
    · exact alpha_part_883_4
    · exact alpha_part_883_5
    · exact alpha_part_883_6
    · exact alpha_part_883_7
    · exact alpha_part_883_8
    · exact alpha_part_883_9
    · exact alpha_part_883_10
    · exact alpha_part_883_11
    · exact alpha_part_883_12
    · exact alpha_part_883_13
    · exact alpha_part_883_14
    · exact alpha_part_883_15
    · exact alpha_part_883_16
    · exact alpha_part_883_17
    · exact alpha_part_883_18
    · exact alpha_part_883_19
    · exact alpha_part_883_20
    · exact alpha_part_883_21
    · exact alpha_part_883_22
    · exact alpha_part_883_23
    · exact alpha_part_883_24
    · exact alpha_part_883_25
    · exact alpha_part_883_26
    · exact alpha_part_883_27
    · exact alpha_part_883_28
    · exact alpha_part_883_29
    · exact alpha_part_883_30
    · exact alpha_part_883_31
    · exact alpha_part_883_32
    · exact alpha_part_883_33
    · exact alpha_part_883_34
    · exact alpha_part_883_35
    · exact alpha_part_883_36
    · exact alpha_part_883_37
    · exact alpha_part_883_38
    · exact alpha_part_883_39
    · exact alpha_part_883_40
    · exact alpha_part_883_41
    · exact alpha_part_883_42
    · exact alpha_part_883_43
    · exact alpha_part_883_44
    · exact alpha_part_883_45
    · exact alpha_part_883_46
    · exact alpha_part_883_47
    · exact alpha_part_883_48
    · exact alpha_part_883_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
