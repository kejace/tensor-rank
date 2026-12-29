module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized506 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177265316582394128708005355 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_506 (col : Nat) : specialized506 col = jrNat 506 col := by
  rfl

def alphaSpecial506 (b : Nat) : Nat :=
  sumNat (fun j => (specialized506 (20*b+j) - if 506 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_506 (b : Nat) : alphaPart 506 b = alphaSpecial506 b := by
  unfold alphaPart alphaSpecial506
  simp only [specialized_correct_506]

theorem alpha_part_506_0 : alphaPart 506 0 = 5004479104542249344126866 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_1 : alphaPart 506 1 = 5277230551714836297548187 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_2 : alphaPart 506 2 = 6288259986238221161136068 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_3 : alphaPart 506 3 = 5342686275981156322221550 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_4 : alphaPart 506 4 = 4956084292130911978400384 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_5 : alphaPart 506 5 = 6434678763312327287690487 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_6 : alphaPart 506 6 = 4818328657941327910025088 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_7 : alphaPart 506 7 = 6159491113085272557750888 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_8 : alphaPart 506 8 = 3840327526907704644652160 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_9 : alphaPart 506 9 = 5789131696473846026732314 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_10 : alphaPart 506 10 = 6558801372130525450700703 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_11 : alphaPart 506 11 = 5542534247546455828492160 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_12 : alphaPart 506 12 = 5038775638869053886150407 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_13 : alphaPart 506 13 = 4313402598773023700362632 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_14 : alphaPart 506 14 = 4888048063504466403862027 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_15 : alphaPart 506 15 = 7621166462935084296054312 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_16 : alphaPart 506 16 = 7011150380387712961892584 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_17 : alphaPart 506 17 = 4892126859377756507948521 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_18 : alphaPart 506 18 = 4646895564984340539354479 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_19 : alphaPart 506 19 = 5307708728638543364580177 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_20 : alphaPart 506 20 = 5155521712816170614749716 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_21 : alphaPart 506 21 = 7241093759810282881336974 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_22 : alphaPart 506 22 = 6079555816262379245010576 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_23 : alphaPart 506 23 = 5666977041892603557580651 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_24 : alphaPart 506 24 = 6670129446106771957250851 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_25 : alphaPart 506 25 = 5890126417363077056014830 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_26 : alphaPart 506 26 = 6038812053347361362171684 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_27 : alphaPart 506 27 = 5218556748636365384272492 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_28 : alphaPart 506 28 = 4431408046147825376128966 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_29 : alphaPart 506 29 = 4599176266499084314909881 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_30 : alphaPart 506 30 = 4986909699619152125166787 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_31 : alphaPart 506 31 = 5685953855190701873665480 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_32 : alphaPart 506 32 = 5674139111154145366563554 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_33 : alphaPart 506 33 = 6221392958753420091898100 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_34 : alphaPart 506 34 = 4719341540173682091327007 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_35 : alphaPart 506 35 = 5936527982099764367391169 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_36 : alphaPart 506 36 = 4840187087508040807908275 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_37 : alphaPart 506 37 = 3407477643849901554758151 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_38 : alphaPart 506 38 = 4634301839811611388504478 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_39 : alphaPart 506 39 = 6005848646186174420568464 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_40 : alphaPart 506 40 = 6193932264258969800187939 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_41 : alphaPart 506 41 = 5333691282040616265361070 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_42 : alphaPart 506 42 = 4368413201353802266218788 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_43 : alphaPart 506 43 = 6740375247759634024785689 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_44 : alphaPart 506 44 = 6361765899988418147014665 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_45 : alphaPart 506 45 = 5447786854402667352146833 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_46 : alphaPart 506 46 = 5056448353160132512554139 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_47 : alphaPart 506 47 = 5468018160681450313996806 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_48 : alphaPart 506 48 = 6239273752982904325601601 := by
  rw [alpha_special_eq_506]
  decide +kernel
theorem alpha_part_506_49 : alphaPart 506 49 = 4455120298138593380412198 := by
  rw [alpha_special_eq_506]
  decide +kernel

def alphaValues506 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5004479104542249344126866 else (if b < 2 then 5277230551714836297548187 else 6288259986238221161136068)) else (if b < 4 then 5342686275981156322221550 else (if b < 5 then 4956084292130911978400384 else 6434678763312327287690487))) else (if b < 9 then (if b < 7 then 4818328657941327910025088 else (if b < 8 then 6159491113085272557750888 else 3840327526907704644652160)) else (if b < 10 then 5789131696473846026732314 else (if b < 11 then 6558801372130525450700703 else 5542534247546455828492160)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5038775638869053886150407 else (if b < 14 then 4313402598773023700362632 else 4888048063504466403862027)) else (if b < 16 then 7621166462935084296054312 else (if b < 17 then 7011150380387712961892584 else 4892126859377756507948521))) else (if b < 21 then (if b < 19 then 4646895564984340539354479 else (if b < 20 then 5307708728638543364580177 else 5155521712816170614749716)) else (if b < 23 then (if b < 22 then 7241093759810282881336974 else 6079555816262379245010576) else (if b < 24 then 5666977041892603557580651 else 6670129446106771957250851))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5890126417363077056014830 else (if b < 27 then 6038812053347361362171684 else 5218556748636365384272492)) else (if b < 29 then 4431408046147825376128966 else (if b < 30 then 4599176266499084314909881 else 4986909699619152125166787))) else (if b < 34 then (if b < 32 then 5685953855190701873665480 else (if b < 33 then 5674139111154145366563554 else 6221392958753420091898100)) else (if b < 35 then 4719341540173682091327007 else (if b < 36 then 5936527982099764367391169 else 4840187087508040807908275)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3407477643849901554758151 else (if b < 39 then 4634301839811611388504478 else 6005848646186174420568464)) else (if b < 41 then 6193932264258969800187939 else (if b < 42 then 5333691282040616265361070 else 4368413201353802266218788))) else (if b < 46 then (if b < 44 then 6740375247759634024785689 else (if b < 45 then 6361765899988418147014665 else 5447786854402667352146833)) else (if b < 48 then (if b < 47 then 5056448353160132512554139 else 5468018160681450313996806) else (if b < 49 then 6239273752982904325601601 else 4455120298138593380412198))))))

theorem alpha_row_506 : alphaRow 506 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 506 380000000000000000000000000 alphaValues506
  · intro b
    fin_cases b
    · exact alpha_part_506_0
    · exact alpha_part_506_1
    · exact alpha_part_506_2
    · exact alpha_part_506_3
    · exact alpha_part_506_4
    · exact alpha_part_506_5
    · exact alpha_part_506_6
    · exact alpha_part_506_7
    · exact alpha_part_506_8
    · exact alpha_part_506_9
    · exact alpha_part_506_10
    · exact alpha_part_506_11
    · exact alpha_part_506_12
    · exact alpha_part_506_13
    · exact alpha_part_506_14
    · exact alpha_part_506_15
    · exact alpha_part_506_16
    · exact alpha_part_506_17
    · exact alpha_part_506_18
    · exact alpha_part_506_19
    · exact alpha_part_506_20
    · exact alpha_part_506_21
    · exact alpha_part_506_22
    · exact alpha_part_506_23
    · exact alpha_part_506_24
    · exact alpha_part_506_25
    · exact alpha_part_506_26
    · exact alpha_part_506_27
    · exact alpha_part_506_28
    · exact alpha_part_506_29
    · exact alpha_part_506_30
    · exact alpha_part_506_31
    · exact alpha_part_506_32
    · exact alpha_part_506_33
    · exact alpha_part_506_34
    · exact alpha_part_506_35
    · exact alpha_part_506_36
    · exact alpha_part_506_37
    · exact alpha_part_506_38
    · exact alpha_part_506_39
    · exact alpha_part_506_40
    · exact alpha_part_506_41
    · exact alpha_part_506_42
    · exact alpha_part_506_43
    · exact alpha_part_506_44
    · exact alpha_part_506_45
    · exact alpha_part_506_46
    · exact alpha_part_506_47
    · exact alpha_part_506_48
    · exact alpha_part_506_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
