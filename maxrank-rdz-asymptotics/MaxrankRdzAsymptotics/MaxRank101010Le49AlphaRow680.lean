module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized680 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177518017255635078913241866 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_680 (col : Nat) : specialized680 col = jrNat 680 col := by
  rfl

def alphaSpecial680 (b : Nat) : Nat :=
  sumNat (fun j => (specialized680 (20*b+j) - if 680 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_680 (b : Nat) : alphaPart 680 b = alphaSpecial680 b := by
  unfold alphaPart alphaSpecial680
  simp only [specialized_correct_680]

theorem alpha_part_680_0 : alphaPart 680 0 = 7830487649424049484496126 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_1 : alphaPart 680 1 = 7839293754912467971184902 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_2 : alphaPart 680 2 = 5100035466095831091662489 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_3 : alphaPart 680 3 = 7664361320028462754289596 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_4 : alphaPart 680 4 = 5775639965437303400248257 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_5 : alphaPart 680 5 = 5218857693267606520117575 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_6 : alphaPart 680 6 = 4678757313699094521824049 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_7 : alphaPart 680 7 = 5230719439934986740518453 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_8 : alphaPart 680 8 = 6304188430850665586147437 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_9 : alphaPart 680 9 = 6176037103729758354056198 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_10 : alphaPart 680 10 = 3595943064752173000710712 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_11 : alphaPart 680 11 = 4731988010535496075605757 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_12 : alphaPart 680 12 = 5688846213693762746804283 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_13 : alphaPart 680 13 = 5336074190684732271211702 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_14 : alphaPart 680 14 = 5218984774230849135325927 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_15 : alphaPart 680 15 = 5510036062844611308714312 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_16 : alphaPart 680 16 = 5902397821827581596266617 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_17 : alphaPart 680 17 = 5227499635309121402672785 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_18 : alphaPart 680 18 = 5496185001684118541952434 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_19 : alphaPart 680 19 = 4900766393420654459718222 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_20 : alphaPart 680 20 = 5184057157121099957360090 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_21 : alphaPart 680 21 = 3505870971081831572499032 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_22 : alphaPart 680 22 = 6286053906617033181980634 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_23 : alphaPart 680 23 = 4475447631031155848200162 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_24 : alphaPart 680 24 = 4849175545566701117096810 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_25 : alphaPart 680 25 = 4210394655640150173311198 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_26 : alphaPart 680 26 = 6196727809167176479511930 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_27 : alphaPart 680 27 = 6352302241043098314928193 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_28 : alphaPart 680 28 = 5676851319042322698406163 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_29 : alphaPart 680 29 = 6163894111051894833620637 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_30 : alphaPart 680 30 = 6441096874684208481889836 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_31 : alphaPart 680 31 = 4070905178632004772718883 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_32 : alphaPart 680 32 = 5019817460968424779520966 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_33 : alphaPart 680 33 = 5024858409038209985757486 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_34 : alphaPart 680 34 = 6123890072117472816785766 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_35 : alphaPart 680 35 = 6128376776145313288105005 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_36 : alphaPart 680 36 = 5961636675828596178595435 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_37 : alphaPart 680 37 = 4999948297196665074265632 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_38 : alphaPart 680 38 = 5349812621916280326468862 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_39 : alphaPart 680 39 = 4156620957458535793662301 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_40 : alphaPart 680 40 = 6376532304737378354874435 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_41 : alphaPart 680 41 = 6042289013975766782302176 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_42 : alphaPart 680 42 = 4438306807394503652976742 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_43 : alphaPart 680 43 = 5209305952788181121650333 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_44 : alphaPart 680 44 = 5532930062334049394589278 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_45 : alphaPart 680 45 = 4811815237872138253274971 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_46 : alphaPart 680 46 = 5797670374877204411037398 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_47 : alphaPart 680 47 = 4576093822382768618575602 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_48 : alphaPart 680 48 = 6957889934523794049031548 := by
  rw [alpha_special_eq_680]
  decide +kernel
theorem alpha_part_680_49 : alphaPart 680 49 = 4593224070833984222196870 := by
  rw [alpha_special_eq_680]
  decide +kernel

def alphaValues680 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7830487649424049484496126 else (if b < 2 then 7839293754912467971184902 else 5100035466095831091662489)) else (if b < 4 then 7664361320028462754289596 else (if b < 5 then 5775639965437303400248257 else 5218857693267606520117575))) else (if b < 9 then (if b < 7 then 4678757313699094521824049 else (if b < 8 then 5230719439934986740518453 else 6304188430850665586147437)) else (if b < 10 then 6176037103729758354056198 else (if b < 11 then 3595943064752173000710712 else 4731988010535496075605757)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5688846213693762746804283 else (if b < 14 then 5336074190684732271211702 else 5218984774230849135325927)) else (if b < 16 then 5510036062844611308714312 else (if b < 17 then 5902397821827581596266617 else 5227499635309121402672785))) else (if b < 21 then (if b < 19 then 5496185001684118541952434 else (if b < 20 then 4900766393420654459718222 else 5184057157121099957360090)) else (if b < 23 then (if b < 22 then 3505870971081831572499032 else 6286053906617033181980634) else (if b < 24 then 4475447631031155848200162 else 4849175545566701117096810))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4210394655640150173311198 else (if b < 27 then 6196727809167176479511930 else 6352302241043098314928193)) else (if b < 29 then 5676851319042322698406163 else (if b < 30 then 6163894111051894833620637 else 6441096874684208481889836))) else (if b < 34 then (if b < 32 then 4070905178632004772718883 else (if b < 33 then 5019817460968424779520966 else 5024858409038209985757486)) else (if b < 35 then 6123890072117472816785766 else (if b < 36 then 6128376776145313288105005 else 5961636675828596178595435)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4999948297196665074265632 else (if b < 39 then 5349812621916280326468862 else 4156620957458535793662301)) else (if b < 41 then 6376532304737378354874435 else (if b < 42 then 6042289013975766782302176 else 4438306807394503652976742))) else (if b < 46 then (if b < 44 then 5209305952788181121650333 else (if b < 45 then 5532930062334049394589278 else 4811815237872138253274971)) else (if b < 48 then (if b < 47 then 5797670374877204411037398 else 4576093822382768618575602) else (if b < 49 then 6957889934523794049031548 else 4593224070833984222196870))))))

theorem alpha_row_680 : alphaRow 680 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 680 380000000000000000000000000 alphaValues680
  · intro b
    fin_cases b
    · exact alpha_part_680_0
    · exact alpha_part_680_1
    · exact alpha_part_680_2
    · exact alpha_part_680_3
    · exact alpha_part_680_4
    · exact alpha_part_680_5
    · exact alpha_part_680_6
    · exact alpha_part_680_7
    · exact alpha_part_680_8
    · exact alpha_part_680_9
    · exact alpha_part_680_10
    · exact alpha_part_680_11
    · exact alpha_part_680_12
    · exact alpha_part_680_13
    · exact alpha_part_680_14
    · exact alpha_part_680_15
    · exact alpha_part_680_16
    · exact alpha_part_680_17
    · exact alpha_part_680_18
    · exact alpha_part_680_19
    · exact alpha_part_680_20
    · exact alpha_part_680_21
    · exact alpha_part_680_22
    · exact alpha_part_680_23
    · exact alpha_part_680_24
    · exact alpha_part_680_25
    · exact alpha_part_680_26
    · exact alpha_part_680_27
    · exact alpha_part_680_28
    · exact alpha_part_680_29
    · exact alpha_part_680_30
    · exact alpha_part_680_31
    · exact alpha_part_680_32
    · exact alpha_part_680_33
    · exact alpha_part_680_34
    · exact alpha_part_680_35
    · exact alpha_part_680_36
    · exact alpha_part_680_37
    · exact alpha_part_680_38
    · exact alpha_part_680_39
    · exact alpha_part_680_40
    · exact alpha_part_680_41
    · exact alpha_part_680_42
    · exact alpha_part_680_43
    · exact alpha_part_680_44
    · exact alpha_part_680_45
    · exact alpha_part_680_46
    · exact alpha_part_680_47
    · exact alpha_part_680_48
    · exact alpha_part_680_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
