module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized488 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178382822778287842212704471 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_488 (col : Nat) : specialized488 col = jrNat 488 col := by
  rfl

def alphaSpecial488 (b : Nat) : Nat :=
  sumNat (fun j => (specialized488 (20*b+j) - if 488 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_488 (b : Nat) : alphaPart 488 b = alphaSpecial488 b := by
  unfold alphaPart alphaSpecial488
  simp only [specialized_correct_488]

theorem alpha_part_488_0 : alphaPart 488 0 = 4394361256572561508216520 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_1 : alphaPart 488 1 = 4394383498679050011938982 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_2 : alphaPart 488 2 = 5124078050021909014512129 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_3 : alphaPart 488 3 = 4213386112926457071814926 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_4 : alphaPart 488 4 = 6518655757017709145132094 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_5 : alphaPart 488 5 = 4904148298134488445148061 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_6 : alphaPart 488 6 = 4011154646993553569376025 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_7 : alphaPart 488 7 = 6380727881269415428148805 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_8 : alphaPart 488 8 = 2892451286835174908473101 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_9 : alphaPart 488 9 = 4788522227343504150215083 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_10 : alphaPart 488 10 = 4059349517758000047844022 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_11 : alphaPart 488 11 = 5227293155310149066571320 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_12 : alphaPart 488 12 = 5163227508563936619550636 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_13 : alphaPart 488 13 = 5902038369308415772445405 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_14 : alphaPart 488 14 = 4139258249127391003650736 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_15 : alphaPart 488 15 = 4497197916108348525127119 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_16 : alphaPart 488 16 = 4641870944782873465512121 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_17 : alphaPart 488 17 = 4818641618781142229528009 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_18 : alphaPart 488 18 = 4522248394280977347590401 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_19 : alphaPart 488 19 = 4665906658487869630445752 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_20 : alphaPart 488 20 = 6736862086507014114784967 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_21 : alphaPart 488 21 = 3511708081100235805267349 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_22 : alphaPart 488 22 = 4807196847782664777958662 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_23 : alphaPart 488 23 = 3417881226183407579231084 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_24 : alphaPart 488 24 = 4510746082689330663298553 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_25 : alphaPart 488 25 = 4244172552853339256524258 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_26 : alphaPart 488 26 = 5528056007081155335331464 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_27 : alphaPart 488 27 = 4016627596280297355712485 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_28 : alphaPart 488 28 = 5028556779822540565268671 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_29 : alphaPart 488 29 = 4276750960087142140225783 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_30 : alphaPart 488 30 = 3365938643184095776527588 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_31 : alphaPart 488 31 = 4440894051223331043501478 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_32 : alphaPart 488 32 = 4030701701120955177327425 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_33 : alphaPart 488 33 = 4342781871837552172391002 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_34 : alphaPart 488 34 = 5374928029963337326691488 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_35 : alphaPart 488 35 = 6256099689488891583527703 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_36 : alphaPart 488 36 = 4948728812595370117952655 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_37 : alphaPart 488 37 = 3932502994548831884138894 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_38 : alphaPart 488 38 = 4613585606866992144135329 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_39 : alphaPart 488 39 = 2568941288229049423135805 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_40 : alphaPart 488 40 = 3904645235273737645268111 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_41 : alphaPart 488 41 = 5129848001373943345227554 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_42 : alphaPart 488 42 = 5064768976776695991500220 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_43 : alphaPart 488 43 = 5412628661851157347672104 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_44 : alphaPart 488 44 = 3590121066968362110758934 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_45 : alphaPart 488 45 = 4592969376342505790297834 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_46 : alphaPart 488 46 = 4199498193847239691845956 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_47 : alphaPart 488 47 = 5046499141043933253078476 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_48 : alphaPart 488 48 = 5441609685279643599674255 := by
  rw [alpha_special_eq_488]
  decide +kernel
theorem alpha_part_488_49 : alphaPart 488 49 = 4860939369412748131251304 := by
  rw [alpha_special_eq_488]
  decide +kernel

def alphaValues488 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4394361256572561508216520 else (if b < 2 then 4394383498679050011938982 else 5124078050021909014512129)) else (if b < 4 then 4213386112926457071814926 else (if b < 5 then 6518655757017709145132094 else 4904148298134488445148061))) else (if b < 9 then (if b < 7 then 4011154646993553569376025 else (if b < 8 then 6380727881269415428148805 else 2892451286835174908473101)) else (if b < 10 then 4788522227343504150215083 else (if b < 11 then 4059349517758000047844022 else 5227293155310149066571320)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5163227508563936619550636 else (if b < 14 then 5902038369308415772445405 else 4139258249127391003650736)) else (if b < 16 then 4497197916108348525127119 else (if b < 17 then 4641870944782873465512121 else 4818641618781142229528009))) else (if b < 21 then (if b < 19 then 4522248394280977347590401 else (if b < 20 then 4665906658487869630445752 else 6736862086507014114784967)) else (if b < 23 then (if b < 22 then 3511708081100235805267349 else 4807196847782664777958662) else (if b < 24 then 3417881226183407579231084 else 4510746082689330663298553))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4244172552853339256524258 else (if b < 27 then 5528056007081155335331464 else 4016627596280297355712485)) else (if b < 29 then 5028556779822540565268671 else (if b < 30 then 4276750960087142140225783 else 3365938643184095776527588))) else (if b < 34 then (if b < 32 then 4440894051223331043501478 else (if b < 33 then 4030701701120955177327425 else 4342781871837552172391002)) else (if b < 35 then 5374928029963337326691488 else (if b < 36 then 6256099689488891583527703 else 4948728812595370117952655)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3932502994548831884138894 else (if b < 39 then 4613585606866992144135329 else 2568941288229049423135805)) else (if b < 41 then 3904645235273737645268111 else (if b < 42 then 5129848001373943345227554 else 5064768976776695991500220))) else (if b < 46 then (if b < 44 then 5412628661851157347672104 else (if b < 45 then 3590121066968362110758934 else 4592969376342505790297834)) else (if b < 48 then (if b < 47 then 4199498193847239691845956 else 5046499141043933253078476) else (if b < 49 then 5441609685279643599674255 else 4860939369412748131251304))))))

theorem alpha_row_488 : alphaRow 488 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 488 380000000000000000000000000 alphaValues488
  · intro b
    fin_cases b
    · exact alpha_part_488_0
    · exact alpha_part_488_1
    · exact alpha_part_488_2
    · exact alpha_part_488_3
    · exact alpha_part_488_4
    · exact alpha_part_488_5
    · exact alpha_part_488_6
    · exact alpha_part_488_7
    · exact alpha_part_488_8
    · exact alpha_part_488_9
    · exact alpha_part_488_10
    · exact alpha_part_488_11
    · exact alpha_part_488_12
    · exact alpha_part_488_13
    · exact alpha_part_488_14
    · exact alpha_part_488_15
    · exact alpha_part_488_16
    · exact alpha_part_488_17
    · exact alpha_part_488_18
    · exact alpha_part_488_19
    · exact alpha_part_488_20
    · exact alpha_part_488_21
    · exact alpha_part_488_22
    · exact alpha_part_488_23
    · exact alpha_part_488_24
    · exact alpha_part_488_25
    · exact alpha_part_488_26
    · exact alpha_part_488_27
    · exact alpha_part_488_28
    · exact alpha_part_488_29
    · exact alpha_part_488_30
    · exact alpha_part_488_31
    · exact alpha_part_488_32
    · exact alpha_part_488_33
    · exact alpha_part_488_34
    · exact alpha_part_488_35
    · exact alpha_part_488_36
    · exact alpha_part_488_37
    · exact alpha_part_488_38
    · exact alpha_part_488_39
    · exact alpha_part_488_40
    · exact alpha_part_488_41
    · exact alpha_part_488_42
    · exact alpha_part_488_43
    · exact alpha_part_488_44
    · exact alpha_part_488_45
    · exact alpha_part_488_46
    · exact alpha_part_488_47
    · exact alpha_part_488_48
    · exact alpha_part_488_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
