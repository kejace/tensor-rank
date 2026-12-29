module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized823 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204317052759232404908550 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r983 col / rDen col % 65536))) + (1229024946494573238873556 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r993 col / rDen col % 65536))) + (1438268458707802269175216 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1003 col / rDen col % 65536))) + (1192531567960901997796841 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1013 col / rDen col % 65536))) + (1201563536299953976173676 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1023 col / rDen col % 65536))) + (997518297123758846634433 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1033 col / rDen col % 65536))) + (1283721021469023117421389 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1043 col / rDen col % 65536))) + (1277839049897332159122001 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1053 col / rDen col % 65536))) + (1211806857684571901589664 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1063 col / rDen col % 65536))) + (1196303318712667026271138 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1073 col / rDen col % 65536))) + (1120804430782091067753826 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1083 col / rDen col % 65536))) + (1181072305071963961465744 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1093 col / rDen col % 65536))) + (1351993321163978358425106 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1103 col / rDen col % 65536))) + (1248908005021026564870576 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1113 col / rDen col % 65536))) + (1130303100750258922823560 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1123 col / rDen col % 65536))) + (1376265480827642438748334 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1133 col / rDen col % 65536))) + (1221344608264775963330200 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1143 col / rDen col % 65536))) + (1287645283615499843159654 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1153 col / rDen col % 65536))) + (1178518291466579099499187 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1163 col / rDen col % 65536))) + (1234053751915386979154572 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1173 col / rDen col % 65536))) + (1229516930953765917383747 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1183 col / rDen col % 65536))) + (1275895973793061265278756 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1193 col / rDen col % 65536))) + (1244200062846244253291742 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1203 col / rDen col % 65536))) + (1109193141171405161245132 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1213 col / rDen col % 65536))) + (1294839338996032245980205 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1223 col / rDen col % 65536))) + (1005497888542391316418995 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1233 col / rDen col % 65536))) + (1206613227663325630861916 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1243 col / rDen col % 65536))) + (1045264429390298647314163 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1253 col / rDen col % 65536))) + (1065907211361103807048084 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1263 col / rDen col % 65536))) + (1219789335993403224102591 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1273 col / rDen col % 65536))) + (1235064219957169876590368 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1283 col / rDen col % 65536))) + (1010282215305015215584508 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1293 col / rDen col % 65536))) + (1183301276093058387532519 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1303 col / rDen col % 65536))) + (1225522160635602418490232 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1313 col / rDen col % 65536))) + (1209092977575888885263188 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1323 col / rDen col % 65536))) + (1282504309702443537311866 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1333 col / rDen col % 65536))) + (1184015212936172025777312 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1343 col / rDen col % 65536))) + (1236509382765487479923344 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1353 col / rDen col % 65536))) + (1210996775775964179606712 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1363 col / rDen col % 65536))) + (1226632142849692061674706 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1373 col / rDen col % 65536))) + (1259617518343598979826614 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1383 col / rDen col % 65536))) + (1168764252025260505072120 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1393 col / rDen col % 65536))) + (1236043982108009002484992 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1403 col / rDen col % 65536))) + (1021681941958064070453401 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1413 col / rDen col % 65536))) + (1204322615524040574550048 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1423 col / rDen col % 65536))) + (1204897380560396069353984 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1433 col / rDen col % 65536))) + (1212948377248778607220973 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1443 col / rDen col % 65536))) + (1219783380571972735772786 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1453 col / rDen col % 65536))) + (1122479178406203751176836 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175813437294755583089804916 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_823 (col : Nat) : specialized823 col = jrNat 823 col := by
  rfl

def alphaSpecial823 (b : Nat) : Nat :=
  sumNat (fun j => (specialized823 (20*b+j) - if 823 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_823 (b : Nat) : alphaPart 823 b = alphaSpecial823 b := by
  unfold alphaPart alphaSpecial823
  simp only [specialized_correct_823]

theorem alpha_part_823_0 : alphaPart 823 0 = 6036602788086844238113972 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_1 : alphaPart 823 1 = 6354977119071822685690054 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_2 : alphaPart 823 2 = 4370062229822759690271187 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_3 : alphaPart 823 3 = 6533420531771671783793484 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_4 : alphaPart 823 4 = 6476332908740156502166537 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_5 : alphaPart 823 5 = 7995438179740758536809140 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_6 : alphaPart 823 6 = 5756972400877667223981885 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_7 : alphaPart 823 7 = 6332099501731660945023224 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_8 : alphaPart 823 8 = 5961285679314871719774690 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_9 : alphaPart 823 9 = 7078175273099323711426629 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_10 : alphaPart 823 10 = 6115211447811544953242919 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_11 : alphaPart 823 11 = 5993405163432145979101755 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_12 : alphaPart 823 12 = 5696434233522819969605830 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_13 : alphaPart 823 13 = 5141845780973951545973213 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_14 : alphaPart 823 14 = 6329017003813082696085583 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_15 : alphaPart 823 15 = 7159418143247298530725374 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_16 : alphaPart 823 16 = 5682963278222533541899942 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_17 : alphaPart 823 17 = 6635270411951276332480803 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_18 : alphaPart 823 18 = 5552375610121319873401252 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_19 : alphaPart 823 19 = 6036876918613820687431158 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_20 : alphaPart 823 20 = 5955501726752316551630616 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_21 : alphaPart 823 21 = 6897668858238016951637873 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_22 : alphaPart 823 22 = 4792447633972091558291663 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_23 : alphaPart 823 23 = 6667902229656515245839382 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_24 : alphaPart 823 24 = 7273151261887946383099492 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_25 : alphaPart 823 25 = 4474299461376212189974672 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_26 : alphaPart 823 26 = 6166525910856874826059480 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_27 : alphaPart 823 27 = 6248060062614057235767089 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_28 : alphaPart 823 28 = 7057499240919184073878505 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_29 : alphaPart 823 29 = 7038137980311249367836016 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_30 : alphaPart 823 30 = 6782311824211876014279178 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_31 : alphaPart 823 31 = 7921289529023019103207769 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_32 : alphaPart 823 32 = 5030737587859887072585098 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_33 : alphaPart 823 33 = 6114821008435510101014824 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_34 : alphaPart 823 34 = 7653878705136153047266383 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_35 : alphaPart 823 35 = 6440244530482581876312026 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_36 : alphaPart 823 36 = 4288317498293815149210532 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_37 : alphaPart 823 37 = 6291450571411035667646590 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_38 : alphaPart 823 38 = 5358898700516813178993079 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_39 : alphaPart 823 39 = 6783955594620454491012316 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_40 : alphaPart 823 40 = 7893319048372243406182464 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_41 : alphaPart 823 41 = 7636182195526058800895692 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_42 : alphaPart 823 42 = 5997056536032391747835071 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_43 : alphaPart 823 43 = 5954294940344421984486897 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_44 : alphaPart 823 44 = 5512671969181901763778726 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_45 : alphaPart 823 45 = 5101966273902662750061113 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_46 : alphaPart 823 46 = 8246857041680419208578221 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_47 : alphaPart 823 47 = 6912701544116680768393579 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_48 : alphaPart 823 48 = 7147110448497250747821726 := by
  rw [alpha_special_eq_823]
  decide +kernel
theorem alpha_part_823_49 : alphaPart 823 49 = 5446684740072843775123531 := by
  rw [alpha_special_eq_823]
  decide +kernel

def alphaValues823 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6036602788086844238113972 else (if b < 2 then 6354977119071822685690054 else 4370062229822759690271187)) else (if b < 4 then 6533420531771671783793484 else (if b < 5 then 6476332908740156502166537 else 7995438179740758536809140))) else (if b < 9 then (if b < 7 then 5756972400877667223981885 else (if b < 8 then 6332099501731660945023224 else 5961285679314871719774690)) else (if b < 10 then 7078175273099323711426629 else (if b < 11 then 6115211447811544953242919 else 5993405163432145979101755)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5696434233522819969605830 else (if b < 14 then 5141845780973951545973213 else 6329017003813082696085583)) else (if b < 16 then 7159418143247298530725374 else (if b < 17 then 5682963278222533541899942 else 6635270411951276332480803))) else (if b < 21 then (if b < 19 then 5552375610121319873401252 else (if b < 20 then 6036876918613820687431158 else 5955501726752316551630616)) else (if b < 23 then (if b < 22 then 6897668858238016951637873 else 4792447633972091558291663) else (if b < 24 then 6667902229656515245839382 else 7273151261887946383099492))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4474299461376212189974672 else (if b < 27 then 6166525910856874826059480 else 6248060062614057235767089)) else (if b < 29 then 7057499240919184073878505 else (if b < 30 then 7038137980311249367836016 else 6782311824211876014279178))) else (if b < 34 then (if b < 32 then 7921289529023019103207769 else (if b < 33 then 5030737587859887072585098 else 6114821008435510101014824)) else (if b < 35 then 7653878705136153047266383 else (if b < 36 then 6440244530482581876312026 else 4288317498293815149210532)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6291450571411035667646590 else (if b < 39 then 5358898700516813178993079 else 6783955594620454491012316)) else (if b < 41 then 7893319048372243406182464 else (if b < 42 then 7636182195526058800895692 else 5997056536032391747835071))) else (if b < 46 then (if b < 44 then 5954294940344421984486897 else (if b < 45 then 5512671969181901763778726 else 5101966273902662750061113)) else (if b < 48 then (if b < 47 then 8246857041680419208578221 else 6912701544116680768393579) else (if b < 49 then 7147110448497250747821726 else 5446684740072843775123531))))))

theorem alpha_row_823 : alphaRow 823 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 823 380000000000000000000000000 alphaValues823
  · intro b
    fin_cases b
    · exact alpha_part_823_0
    · exact alpha_part_823_1
    · exact alpha_part_823_2
    · exact alpha_part_823_3
    · exact alpha_part_823_4
    · exact alpha_part_823_5
    · exact alpha_part_823_6
    · exact alpha_part_823_7
    · exact alpha_part_823_8
    · exact alpha_part_823_9
    · exact alpha_part_823_10
    · exact alpha_part_823_11
    · exact alpha_part_823_12
    · exact alpha_part_823_13
    · exact alpha_part_823_14
    · exact alpha_part_823_15
    · exact alpha_part_823_16
    · exact alpha_part_823_17
    · exact alpha_part_823_18
    · exact alpha_part_823_19
    · exact alpha_part_823_20
    · exact alpha_part_823_21
    · exact alpha_part_823_22
    · exact alpha_part_823_23
    · exact alpha_part_823_24
    · exact alpha_part_823_25
    · exact alpha_part_823_26
    · exact alpha_part_823_27
    · exact alpha_part_823_28
    · exact alpha_part_823_29
    · exact alpha_part_823_30
    · exact alpha_part_823_31
    · exact alpha_part_823_32
    · exact alpha_part_823_33
    · exact alpha_part_823_34
    · exact alpha_part_823_35
    · exact alpha_part_823_36
    · exact alpha_part_823_37
    · exact alpha_part_823_38
    · exact alpha_part_823_39
    · exact alpha_part_823_40
    · exact alpha_part_823_41
    · exact alpha_part_823_42
    · exact alpha_part_823_43
    · exact alpha_part_823_44
    · exact alpha_part_823_45
    · exact alpha_part_823_46
    · exact alpha_part_823_47
    · exact alpha_part_823_48
    · exact alpha_part_823_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
