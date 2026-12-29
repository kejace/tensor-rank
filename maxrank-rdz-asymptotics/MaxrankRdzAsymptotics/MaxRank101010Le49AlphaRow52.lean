module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized52 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177333595914231428669071676 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_52 (col : Nat) : specialized52 col = jrNat 52 col := by
  rfl

def alphaSpecial52 (b : Nat) : Nat :=
  sumNat (fun j => (specialized52 (20*b+j) - if 52 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_52 (b : Nat) : alphaPart 52 b = alphaSpecial52 b := by
  unfold alphaPart alphaSpecial52
  simp only [specialized_correct_52]

theorem alpha_part_52_0 : alphaPart 52 0 = 5510347177042183741241637 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_1 : alphaPart 52 1 = 5636825230520519098613158 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_2 : alphaPart 52 2 = 4955898585876497059377045 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_3 : alphaPart 52 3 = 4738698601626444978321185 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_4 : alphaPart 52 4 = 3812558124630638348097714 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_5 : alphaPart 52 5 = 5965669174806416436898622 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_6 : alphaPart 52 6 = 7052120241188404534999379 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_7 : alphaPart 52 7 = 6430646482793044727981591 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_8 : alphaPart 52 8 = 8371268589484231757679700 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_9 : alphaPart 52 9 = 5105651064247998348490373 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_10 : alphaPart 52 10 = 6224846750871979454095937 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_11 : alphaPart 52 11 = 4312912611802004746045537 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_12 : alphaPart 52 12 = 4985735996536415796957856 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_13 : alphaPart 52 13 = 4272978097653378784386968 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_14 : alphaPart 52 14 = 7297412860311005934112485 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_15 : alphaPart 52 15 = 4252154472489826396336712 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_16 : alphaPart 52 16 = 5506491752942327175245228 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_17 : alphaPart 52 17 = 4915736726115748212231376 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_18 : alphaPart 52 18 = 7842276466449365392907038 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_19 : alphaPart 52 19 = 8175244312468060443331293 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_20 : alphaPart 52 20 = 6710986217104457259508520 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_21 : alphaPart 52 21 = 4657288428264536185771072 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_22 : alphaPart 52 22 = 6170143727005428175444597 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_23 : alphaPart 52 23 = 6090324544211602296000366 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_24 : alphaPart 52 24 = 6046288377626545779682073 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_25 : alphaPart 52 25 = 6556682666659253013344989 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_26 : alphaPart 52 26 = 6243845382334858538280507 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_27 : alphaPart 52 27 = 6089457941948904725188400 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_28 : alphaPart 52 28 = 9286696864787302996054230 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_29 : alphaPart 52 29 = 4948916570149440600543498 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_30 : alphaPart 52 30 = 6452377863016790868226176 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_31 : alphaPart 52 31 = 8283455943485037776542838 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_32 : alphaPart 52 32 = 7562861309937318268980056 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_33 : alphaPart 52 33 = 5154161305005442465318396 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_34 : alphaPart 52 34 = 7749411304520250913069305 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_35 : alphaPart 52 35 = 4516685651935795340810089 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_36 : alphaPart 52 36 = 7900993143244828299984316 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_37 : alphaPart 52 37 = 6908218324532762630241495 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_38 : alphaPart 52 38 = 5191868822505237252756876 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_39 : alphaPart 52 39 = 5968403475835944378346060 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_40 : alphaPart 52 40 = 5693130905430390542069355 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_41 : alphaPart 52 41 = 5092037365961467768022028 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_42 : alphaPart 52 42 = 4977698214103986118249457 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_43 : alphaPart 52 43 = 7140906803656223898105546 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_44 : alphaPart 52 44 = 4818090680225560958481422 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_45 : alphaPart 52 45 = 5395385566061310854119917 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_46 : alphaPart 52 46 = 6749009398478694312568314 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_47 : alphaPart 52 47 = 6105802505719428772388664 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_48 : alphaPart 52 48 = 5768687617757354414854520 := by
  rw [alpha_special_eq_52]
  decide +kernel
theorem alpha_part_52_49 : alphaPart 52 49 = 5326026609466252839438827 := by
  rw [alpha_special_eq_52]
  decide +kernel

def alphaValues52 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5510347177042183741241637 else (if b < 2 then 5636825230520519098613158 else 4955898585876497059377045)) else (if b < 4 then 4738698601626444978321185 else (if b < 5 then 3812558124630638348097714 else 5965669174806416436898622))) else (if b < 9 then (if b < 7 then 7052120241188404534999379 else (if b < 8 then 6430646482793044727981591 else 8371268589484231757679700)) else (if b < 10 then 5105651064247998348490373 else (if b < 11 then 6224846750871979454095937 else 4312912611802004746045537)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4985735996536415796957856 else (if b < 14 then 4272978097653378784386968 else 7297412860311005934112485)) else (if b < 16 then 4252154472489826396336712 else (if b < 17 then 5506491752942327175245228 else 4915736726115748212231376))) else (if b < 21 then (if b < 19 then 7842276466449365392907038 else (if b < 20 then 8175244312468060443331293 else 6710986217104457259508520)) else (if b < 23 then (if b < 22 then 4657288428264536185771072 else 6170143727005428175444597) else (if b < 24 then 6090324544211602296000366 else 6046288377626545779682073))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6556682666659253013344989 else (if b < 27 then 6243845382334858538280507 else 6089457941948904725188400)) else (if b < 29 then 9286696864787302996054230 else (if b < 30 then 4948916570149440600543498 else 6452377863016790868226176))) else (if b < 34 then (if b < 32 then 8283455943485037776542838 else (if b < 33 then 7562861309937318268980056 else 5154161305005442465318396)) else (if b < 35 then 7749411304520250913069305 else (if b < 36 then 4516685651935795340810089 else 7900993143244828299984316)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6908218324532762630241495 else (if b < 39 then 5191868822505237252756876 else 5968403475835944378346060)) else (if b < 41 then 5693130905430390542069355 else (if b < 42 then 5092037365961467768022028 else 4977698214103986118249457))) else (if b < 46 then (if b < 44 then 7140906803656223898105546 else (if b < 45 then 4818090680225560958481422 else 5395385566061310854119917)) else (if b < 48 then (if b < 47 then 6749009398478694312568314 else 6105802505719428772388664) else (if b < 49 then 5768687617757354414854520 else 5326026609466252839438827))))))

theorem alpha_row_52 : alphaRow 52 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 52 380000000000000000000000000 alphaValues52
  · intro b
    fin_cases b
    · exact alpha_part_52_0
    · exact alpha_part_52_1
    · exact alpha_part_52_2
    · exact alpha_part_52_3
    · exact alpha_part_52_4
    · exact alpha_part_52_5
    · exact alpha_part_52_6
    · exact alpha_part_52_7
    · exact alpha_part_52_8
    · exact alpha_part_52_9
    · exact alpha_part_52_10
    · exact alpha_part_52_11
    · exact alpha_part_52_12
    · exact alpha_part_52_13
    · exact alpha_part_52_14
    · exact alpha_part_52_15
    · exact alpha_part_52_16
    · exact alpha_part_52_17
    · exact alpha_part_52_18
    · exact alpha_part_52_19
    · exact alpha_part_52_20
    · exact alpha_part_52_21
    · exact alpha_part_52_22
    · exact alpha_part_52_23
    · exact alpha_part_52_24
    · exact alpha_part_52_25
    · exact alpha_part_52_26
    · exact alpha_part_52_27
    · exact alpha_part_52_28
    · exact alpha_part_52_29
    · exact alpha_part_52_30
    · exact alpha_part_52_31
    · exact alpha_part_52_32
    · exact alpha_part_52_33
    · exact alpha_part_52_34
    · exact alpha_part_52_35
    · exact alpha_part_52_36
    · exact alpha_part_52_37
    · exact alpha_part_52_38
    · exact alpha_part_52_39
    · exact alpha_part_52_40
    · exact alpha_part_52_41
    · exact alpha_part_52_42
    · exact alpha_part_52_43
    · exact alpha_part_52_44
    · exact alpha_part_52_45
    · exact alpha_part_52_46
    · exact alpha_part_52_47
    · exact alpha_part_52_48
    · exact alpha_part_52_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
