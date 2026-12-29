module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized501 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177902301225357243094968893 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_501 (col : Nat) : specialized501 col = jrNat 501 col := by
  rfl

def alphaSpecial501 (b : Nat) : Nat :=
  sumNat (fun j => (specialized501 (20*b+j) - if 501 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_501 (b : Nat) : alphaPart 501 b = alphaSpecial501 b := by
  unfold alphaPart alphaSpecial501
  simp only [specialized_correct_501]

theorem alpha_part_501_0 : alphaPart 501 0 = 4726811427610579311280153 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_1 : alphaPart 501 1 = 6563314616560259690686039 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_2 : alphaPart 501 2 = 7097588288390028234206419 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_3 : alphaPart 501 3 = 7991213705682121264080569 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_4 : alphaPart 501 4 = 5780100150452842516192944 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_5 : alphaPart 501 5 = 4521703066345025328893561 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_6 : alphaPart 501 6 = 6045034730936318255000959 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_7 : alphaPart 501 7 = 5171041332001808793355406 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_8 : alphaPart 501 8 = 5413279155019094497431565 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_9 : alphaPart 501 9 = 6007906444385903761915250 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_10 : alphaPart 501 10 = 8152160697295810431266696 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_11 : alphaPart 501 11 = 5161242489659447359197372 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_12 : alphaPart 501 12 = 4939137677742257208067774 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_13 : alphaPart 501 13 = 5304360751502340484914820 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_14 : alphaPart 501 14 = 5538711627113215064254396 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_15 : alphaPart 501 15 = 4868196880190295442633334 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_16 : alphaPart 501 16 = 5798136037227059696815590 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_17 : alphaPart 501 17 = 5315621518218988296675231 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_18 : alphaPart 501 18 = 6074729558385687232798543 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_19 : alphaPart 501 19 = 6989841538001190377186722 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_20 : alphaPart 501 20 = 7156197008371763010420916 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_21 : alphaPart 501 21 = 4599499161528738113848802 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_22 : alphaPart 501 22 = 4527416807842600890360033 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_23 : alphaPart 501 23 = 4351745623593422797356502 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_24 : alphaPart 501 24 = 6177097914699059255097481 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_25 : alphaPart 501 25 = 6383185478274180950310204 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_26 : alphaPart 501 26 = 5316912935859308641983906 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_27 : alphaPart 501 27 = 5572386944676201542490291 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_28 : alphaPart 501 28 = 7269619522012334252954900 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_29 : alphaPart 501 29 = 5529057074215089928986434 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_30 : alphaPart 501 30 = 5021315410183255987039774 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_31 : alphaPart 501 31 = 6517229404622778457249596 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_32 : alphaPart 501 32 = 6181312116295254399593768 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_33 : alphaPart 501 33 = 5930646572350078360569873 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_34 : alphaPart 501 34 = 6141132598431679500600956 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_35 : alphaPart 501 35 = 6508979984538066495949009 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_36 : alphaPart 501 36 = 5003123544499576190629181 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_37 : alphaPart 501 37 = 6476228637446646907063796 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_38 : alphaPart 501 38 = 4943605950968097046261205 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_39 : alphaPart 501 39 = 3669985231716863146918385 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_40 : alphaPart 501 40 = 4562471542560218625505543 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_41 : alphaPart 501 41 = 6047659809776546155218125 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_42 : alphaPart 501 42 = 5547657634088853005573099 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_43 : alphaPart 501 43 = 4831770263912423072480444 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_44 : alphaPart 501 44 = 5239170659807826627940779 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_45 : alphaPart 501 45 = 6262360814642427379422303 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_46 : alphaPart 501 46 = 5431817761320351964120214 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_47 : alphaPart 501 47 = 5518871610370864073247056 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_48 : alphaPart 501 48 = 5017583445420628883036359 := by
  rw [alpha_special_eq_501]
  decide +kernel
theorem alpha_part_501_49 : alphaPart 501 49 = 6094956705150966032164321 := by
  rw [alpha_special_eq_501]
  decide +kernel

def alphaValues501 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4726811427610579311280153 else (if b < 2 then 6563314616560259690686039 else 7097588288390028234206419)) else (if b < 4 then 7991213705682121264080569 else (if b < 5 then 5780100150452842516192944 else 4521703066345025328893561))) else (if b < 9 then (if b < 7 then 6045034730936318255000959 else (if b < 8 then 5171041332001808793355406 else 5413279155019094497431565)) else (if b < 10 then 6007906444385903761915250 else (if b < 11 then 8152160697295810431266696 else 5161242489659447359197372)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4939137677742257208067774 else (if b < 14 then 5304360751502340484914820 else 5538711627113215064254396)) else (if b < 16 then 4868196880190295442633334 else (if b < 17 then 5798136037227059696815590 else 5315621518218988296675231))) else (if b < 21 then (if b < 19 then 6074729558385687232798543 else (if b < 20 then 6989841538001190377186722 else 7156197008371763010420916)) else (if b < 23 then (if b < 22 then 4599499161528738113848802 else 4527416807842600890360033) else (if b < 24 then 4351745623593422797356502 else 6177097914699059255097481))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6383185478274180950310204 else (if b < 27 then 5316912935859308641983906 else 5572386944676201542490291)) else (if b < 29 then 7269619522012334252954900 else (if b < 30 then 5529057074215089928986434 else 5021315410183255987039774))) else (if b < 34 then (if b < 32 then 6517229404622778457249596 else (if b < 33 then 6181312116295254399593768 else 5930646572350078360569873)) else (if b < 35 then 6141132598431679500600956 else (if b < 36 then 6508979984538066495949009 else 5003123544499576190629181)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6476228637446646907063796 else (if b < 39 then 4943605950968097046261205 else 3669985231716863146918385)) else (if b < 41 then 4562471542560218625505543 else (if b < 42 then 6047659809776546155218125 else 5547657634088853005573099))) else (if b < 46 then (if b < 44 then 4831770263912423072480444 else (if b < 45 then 5239170659807826627940779 else 6262360814642427379422303)) else (if b < 48 then (if b < 47 then 5431817761320351964120214 else 5518871610370864073247056) else (if b < 49 then 5017583445420628883036359 else 6094956705150966032164321))))))

theorem alpha_row_501 : alphaRow 501 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 501 380000000000000000000000000 alphaValues501
  · intro b
    fin_cases b
    · exact alpha_part_501_0
    · exact alpha_part_501_1
    · exact alpha_part_501_2
    · exact alpha_part_501_3
    · exact alpha_part_501_4
    · exact alpha_part_501_5
    · exact alpha_part_501_6
    · exact alpha_part_501_7
    · exact alpha_part_501_8
    · exact alpha_part_501_9
    · exact alpha_part_501_10
    · exact alpha_part_501_11
    · exact alpha_part_501_12
    · exact alpha_part_501_13
    · exact alpha_part_501_14
    · exact alpha_part_501_15
    · exact alpha_part_501_16
    · exact alpha_part_501_17
    · exact alpha_part_501_18
    · exact alpha_part_501_19
    · exact alpha_part_501_20
    · exact alpha_part_501_21
    · exact alpha_part_501_22
    · exact alpha_part_501_23
    · exact alpha_part_501_24
    · exact alpha_part_501_25
    · exact alpha_part_501_26
    · exact alpha_part_501_27
    · exact alpha_part_501_28
    · exact alpha_part_501_29
    · exact alpha_part_501_30
    · exact alpha_part_501_31
    · exact alpha_part_501_32
    · exact alpha_part_501_33
    · exact alpha_part_501_34
    · exact alpha_part_501_35
    · exact alpha_part_501_36
    · exact alpha_part_501_37
    · exact alpha_part_501_38
    · exact alpha_part_501_39
    · exact alpha_part_501_40
    · exact alpha_part_501_41
    · exact alpha_part_501_42
    · exact alpha_part_501_43
    · exact alpha_part_501_44
    · exact alpha_part_501_45
    · exact alpha_part_501_46
    · exact alpha_part_501_47
    · exact alpha_part_501_48
    · exact alpha_part_501_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
