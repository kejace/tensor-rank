module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized483 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1190301569883665040266770 * (r4 col / rDen col % 65536) + 1226042069874585764855886 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r983 col / rDen col % 65536))) + (1214260893631396993096903 * (r14 col / rDen col % 65536) + 1224552749892391047100963 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r993 col / rDen col % 65536))) + (1382273916085285124092312 * (r24 col / rDen col % 65536) + 1089407144348953569700960 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1003 col / rDen col % 65536))) + (1088266617569065703848746 * (r34 col / rDen col % 65536) + 1163360389681305739359051 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1013 col / rDen col % 65536))) + (1205624768931623235329676 * (r44 col / rDen col % 65536) + 1214999038430350413724851 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1023 col / rDen col % 65536))) + (1260274806151188320061013 * (r54 col / rDen col % 65536) + 1317703654724202338443645 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1033 col / rDen col % 65536))) + (1243913265498193086956681 * (r64 col / rDen col % 65536) + 1272980102976997346529868 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1043 col / rDen col % 65536))) + (1117113087309322971268496 * (r74 col / rDen col % 65536) + 1202784774766160699552191 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1053 col / rDen col % 65536))) + (1217414824173309666463100 * (r84 col / rDen col % 65536) + 1213285213628208930229322 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1063 col / rDen col % 65536))) + (1235996480865362845870552 * (r94 col / rDen col % 65536) + 1131978287446333494591100 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1073 col / rDen col % 65536))) + (1289960500243739462075281 * (r104 col / rDen col % 65536) + 1314384325741739805058696 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1083 col / rDen col % 65536))) + (1051531569916078989364738 * (r114 col / rDen col % 65536) + 1163756379419602825567932 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1093 col / rDen col % 65536))) + (1162166214583951732261206 * (r124 col / rDen col % 65536) + 1333408375506043793118846 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1103 col / rDen col % 65536))) + (1279484119001700004920790 * (r134 col / rDen col % 65536) + 1548074191509948250166890 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1113 col / rDen col % 65536))) + (1181840391183395868261970 * (r144 col / rDen col % 65536) + 1164031131719096411369926 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1123 col / rDen col % 65536))) + (1275968127594802265027738 * (r154 col / rDen col % 65536) + 1293632953321989218872644 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1133 col / rDen col % 65536))) + (1239563693459934023903272 * (r164 col / rDen col % 65536) + 1206244075527818182993888 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1143 col / rDen col % 65536))) + (1117807160697370874104838 * (r174 col / rDen col % 65536) + 1115426996621294708848636 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1153 col / rDen col % 65536))) + (1235866216298579246349913 * (r184 col / rDen col % 65536) + 1212123091712094747658156 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1163 col / rDen col % 65536))) + (1216934067597684681781249 * (r194 col / rDen col % 65536) + 1174394143292500443976876 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1173 col / rDen col % 65536))) + (1148215953943307238847089 * (r204 col / rDen col % 65536) + 1227910180721301560485808 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1183 col / rDen col % 65536))) + (1243846352824545919996174 * (r214 col / rDen col % 65536) + 1100993685663069767288820 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1193 col / rDen col % 65536))) + (1237044799519222893541822 * (r224 col / rDen col % 65536) + 1202658191295233242649244 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1203 col / rDen col % 65536))) + (1246259114177725181253166 * (r234 col / rDen col % 65536) + 1250940525509730963859822 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1213 col / rDen col % 65536))) + (1274546824252098729396128 * (r244 col / rDen col % 65536) + 1229814416555086982053323 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1223 col / rDen col % 65536))) + (1250423529565599619147791 * (r254 col / rDen col % 65536) + 1159950615674812231572145 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1233 col / rDen col % 65536))) + (1193662767651889773207066 * (r264 col / rDen col % 65536) + 1234362304807463967876976 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1243 col / rDen col % 65536))) + (1238277283034197928890720 * (r274 col / rDen col % 65536) + 1116839951323777145209615 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1253 col / rDen col % 65536))) + (1277283084598129548246088 * (r284 col / rDen col % 65536) + 1341241848617993690713696 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1263 col / rDen col % 65536))) + (1411963389121336377091313 * (r294 col / rDen col % 65536) + 1216071208457043113230694 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1273 col / rDen col % 65536))) + (1233484176947502338009536 * (r304 col / rDen col % 65536) + 1164461055578192521093568 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1283 col / rDen col % 65536))) + (1283232345311356109173844 * (r314 col / rDen col % 65536) + 1379518301917330445640720 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1293 col / rDen col % 65536))) + (1184346751380101865333619 * (r324 col / rDen col % 65536) + 1225581681642026668979266 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1303 col / rDen col % 65536))) + (1146901788221965634456137 * (r334 col / rDen col % 65536) + 1182705180647956710764416 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1313 col / rDen col % 65536))) + (1271213020280750557410832 * (r344 col / rDen col % 65536) + 1205219236120895011407232 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1323 col / rDen col % 65536))) + (1165002755450320481666716 * (r354 col / rDen col % 65536) + 1147042336656960539402041 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1333 col / rDen col % 65536))) + (1197291800391973323693782 * (r364 col / rDen col % 65536) + 1239513942883439070824154 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1343 col / rDen col % 65536))) + (1169673054327098219162235 * (r374 col / rDen col % 65536) + 1216645538445169927043479 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1353 col / rDen col % 65536))) + (1253048134925670746713288 * (r384 col / rDen col % 65536) + 1291055659303191761315688 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1363 col / rDen col % 65536))) + (1168642109704845352594231 * (r394 col / rDen col % 65536) + 1100447502913576716382096 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1373 col / rDen col % 65536))) + (1234381147123315543688656 * (r404 col / rDen col % 65536) + 1104663581239450406774524 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1383 col / rDen col % 65536))) + (1349350300377564195120352 * (r414 col / rDen col % 65536) + 1246184201752434969261148 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1393 col / rDen col % 65536))) + (1230135903233917701202540 * (r424 col / rDen col % 65536) + 1190119259626729456271128 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1403 col / rDen col % 65536))) + (1104431417281207805181724 * (r434 col / rDen col % 65536) + 1276904323585713254531921 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1413 col / rDen col % 65536))) + (1209166499669935210722726 * (r444 col / rDen col % 65536) + 1217592747911790831041534 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1423 col / rDen col % 65536))) + (1237949999879214816711034 * (r454 col / rDen col % 65536) + 1107300405489395165842982 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1433 col / rDen col % 65536))) + (1242600074992463898243476 * (r464 col / rDen col % 65536) + 1275560759410482563386502 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1443 col / rDen col % 65536))) + (1194373185302307422164846 * (r474 col / rDen col % 65536) + 1414218327424352523286416 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1453 col / rDen col % 65536))) + (1178945877678636353182745 * (r484 col / rDen col % 65536) + 1064021412346406107997008 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 179521823409259133307832001 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_483 (col : Nat) : specialized483 col = jrNat 483 col := by
  rfl

def alphaSpecial483 (b : Nat) : Nat :=
  sumNat (fun j => (specialized483 (20*b+j) - if 483 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_483 (b : Nat) : alphaPart 483 b = alphaSpecial483 b := by
  unfold alphaPart alphaSpecial483
  simp only [specialized_correct_483]

theorem alpha_part_483_0 : alphaPart 483 0 = 2907841220084914807190857 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_1 : alphaPart 483 1 = 5139624000548630949210631 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_2 : alphaPart 483 2 = 5180628610409067527337902 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_3 : alphaPart 483 3 = 4085162423267053506128042 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_4 : alphaPart 483 4 = 4688632983341223783437636 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_5 : alphaPart 483 5 = 4783946279580210509860999 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_6 : alphaPart 483 6 = 4647919767206481714349213 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_7 : alphaPart 483 7 = 4230994316572337254907609 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_8 : alphaPart 483 8 = 3617572310421166768166518 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_9 : alphaPart 483 9 = 5034653239598046322417723 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_10 : alphaPart 483 10 = 4355644264139584197607935 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_11 : alphaPart 483 11 = 4022589657724241875874754 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_12 : alphaPart 483 12 = 4832945526638984560647790 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_13 : alphaPart 483 13 = 3779007597360860701809571 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_14 : alphaPart 483 14 = 3539149027712725555060247 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_15 : alphaPart 483 15 = 4551845571244391350404102 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_16 : alphaPart 483 16 = 4267224422987273654488019 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_17 : alphaPart 483 17 = 3578659559623516606554243 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_18 : alphaPart 483 18 = 5657917606691234616166120 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_19 : alphaPart 483 19 = 3635669553954636405867216 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_20 : alphaPart 483 20 = 4237064256367804923291150 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_21 : alphaPart 483 21 = 4243270044733833486064695 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_22 : alphaPart 483 22 = 4370258866722822252514625 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_23 : alphaPart 483 23 = 5938193486970155799863789 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_24 : alphaPart 483 24 = 4398090010376181663946067 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_25 : alphaPart 483 25 = 4119528251256154307426819 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_26 : alphaPart 483 26 = 5322404080887051450476059 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_27 : alphaPart 483 27 = 3655107086759122320181652 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_28 : alphaPart 483 28 = 4360072511821647518737251 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_29 : alphaPart 483 29 = 4208202331670090646383190 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_30 : alphaPart 483 30 = 4785546209617539143353664 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_31 : alphaPart 483 31 = 4262537644226381140072722 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_32 : alphaPart 483 32 = 4269346304750353400931210 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_33 : alphaPart 483 33 = 3762677186917579416455860 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_34 : alphaPart 483 34 = 4717343110622309539807413 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_35 : alphaPart 483 35 = 4327169974583596734675030 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_36 : alphaPart 483 36 = 3829670579648131565492556 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_37 : alphaPart 483 37 = 5081882144214596731878772 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_38 : alphaPart 483 38 = 3087978395641687053607953 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_39 : alphaPart 483 39 = 3075319441752111173288470 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_40 : alphaPart 483 40 = 4532991873142110644296426 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_41 : alphaPart 483 41 = 4503115980177467155570006 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_42 : alphaPart 483 42 = 6558945240712256968564435 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_43 : alphaPart 483 43 = 3812115199298027979839337 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_44 : alphaPart 483 44 = 2864656051118041875265679 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_45 : alphaPart 483 45 = 4503778084519276006378550 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_46 : alphaPart 483 46 = 2585441413773112099247199 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_47 : alphaPart 483 47 = 3641644500947486865022013 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_48 : alphaPart 483 48 = 5224674321489508171643394 := by
  rw [alpha_special_eq_483]
  decide +kernel
theorem alpha_part_483_49 : alphaPart 483 49 = 4395196537725556462426202 := by
  rw [alpha_special_eq_483]
  decide +kernel

def alphaValues483 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 2907841220084914807190857 else (if b < 2 then 5139624000548630949210631 else 5180628610409067527337902)) else (if b < 4 then 4085162423267053506128042 else (if b < 5 then 4688632983341223783437636 else 4783946279580210509860999))) else (if b < 9 then (if b < 7 then 4647919767206481714349213 else (if b < 8 then 4230994316572337254907609 else 3617572310421166768166518)) else (if b < 10 then 5034653239598046322417723 else (if b < 11 then 4355644264139584197607935 else 4022589657724241875874754)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4832945526638984560647790 else (if b < 14 then 3779007597360860701809571 else 3539149027712725555060247)) else (if b < 16 then 4551845571244391350404102 else (if b < 17 then 4267224422987273654488019 else 3578659559623516606554243))) else (if b < 21 then (if b < 19 then 5657917606691234616166120 else (if b < 20 then 3635669553954636405867216 else 4237064256367804923291150)) else (if b < 23 then (if b < 22 then 4243270044733833486064695 else 4370258866722822252514625) else (if b < 24 then 5938193486970155799863789 else 4398090010376181663946067))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4119528251256154307426819 else (if b < 27 then 5322404080887051450476059 else 3655107086759122320181652)) else (if b < 29 then 4360072511821647518737251 else (if b < 30 then 4208202331670090646383190 else 4785546209617539143353664))) else (if b < 34 then (if b < 32 then 4262537644226381140072722 else (if b < 33 then 4269346304750353400931210 else 3762677186917579416455860)) else (if b < 35 then 4717343110622309539807413 else (if b < 36 then 4327169974583596734675030 else 3829670579648131565492556)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5081882144214596731878772 else (if b < 39 then 3087978395641687053607953 else 3075319441752111173288470)) else (if b < 41 then 4532991873142110644296426 else (if b < 42 then 4503115980177467155570006 else 6558945240712256968564435))) else (if b < 46 then (if b < 44 then 3812115199298027979839337 else (if b < 45 then 2864656051118041875265679 else 4503778084519276006378550)) else (if b < 48 then (if b < 47 then 2585441413773112099247199 else 3641644500947486865022013) else (if b < 49 then 5224674321489508171643394 else 4395196537725556462426202))))))

theorem alpha_row_483 : alphaRow 483 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 483 380000000000000000000000000 alphaValues483
  · intro b
    fin_cases b
    · exact alpha_part_483_0
    · exact alpha_part_483_1
    · exact alpha_part_483_2
    · exact alpha_part_483_3
    · exact alpha_part_483_4
    · exact alpha_part_483_5
    · exact alpha_part_483_6
    · exact alpha_part_483_7
    · exact alpha_part_483_8
    · exact alpha_part_483_9
    · exact alpha_part_483_10
    · exact alpha_part_483_11
    · exact alpha_part_483_12
    · exact alpha_part_483_13
    · exact alpha_part_483_14
    · exact alpha_part_483_15
    · exact alpha_part_483_16
    · exact alpha_part_483_17
    · exact alpha_part_483_18
    · exact alpha_part_483_19
    · exact alpha_part_483_20
    · exact alpha_part_483_21
    · exact alpha_part_483_22
    · exact alpha_part_483_23
    · exact alpha_part_483_24
    · exact alpha_part_483_25
    · exact alpha_part_483_26
    · exact alpha_part_483_27
    · exact alpha_part_483_28
    · exact alpha_part_483_29
    · exact alpha_part_483_30
    · exact alpha_part_483_31
    · exact alpha_part_483_32
    · exact alpha_part_483_33
    · exact alpha_part_483_34
    · exact alpha_part_483_35
    · exact alpha_part_483_36
    · exact alpha_part_483_37
    · exact alpha_part_483_38
    · exact alpha_part_483_39
    · exact alpha_part_483_40
    · exact alpha_part_483_41
    · exact alpha_part_483_42
    · exact alpha_part_483_43
    · exact alpha_part_483_44
    · exact alpha_part_483_45
    · exact alpha_part_483_46
    · exact alpha_part_483_47
    · exact alpha_part_483_48
    · exact alpha_part_483_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
