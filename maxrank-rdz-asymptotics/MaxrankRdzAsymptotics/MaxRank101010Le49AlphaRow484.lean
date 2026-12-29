module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized484 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r4 col / rDen col % 65536) + 1150942204261911926991886 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r14 col / rDen col % 65536) + 1464454042609885807368844 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r24 col / rDen col % 65536) + 1175357270682332133212488 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r34 col / rDen col % 65536) + 1175753235279380880069676 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r44 col / rDen col % 65536) + 1189569343931761138791527 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r54 col / rDen col % 65536) + 1174987931793887809163587 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r64 col / rDen col % 65536) + 1114079097483868605728692 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r74 col / rDen col % 65536) + 1212947200854271099669528 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r84 col / rDen col % 65536) + 1164592676367393516077087 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r94 col / rDen col % 65536) + 1294403541197388642514504 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r104 col / rDen col % 65536) + 1456975000734521705425696 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r114 col / rDen col % 65536) + 1211225366379632709264968 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r124 col / rDen col % 65536) + 1302091508968443752873740 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r134 col / rDen col % 65536) + 1279998806944851361112170 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r144 col / rDen col % 65536) + 1180260182663500750237426 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r154 col / rDen col % 65536) + 1140682386248801746967180 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r164 col / rDen col % 65536) + 1200190574115875242270816 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r174 col / rDen col % 65536) + 1137418718391933174125236 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r184 col / rDen col % 65536) + 1196921316740431492148476 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r194 col / rDen col % 65536) + 1355578428977660188378276 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r204 col / rDen col % 65536) + 1232343716357619276334288 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r214 col / rDen col % 65536) + 1253673658052797459152346 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r224 col / rDen col % 65536) + 1242555824873025443715528 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r234 col / rDen col % 65536) + 1234959500158386625787583 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r244 col / rDen col % 65536) + 1224313109626815925275738 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r254 col / rDen col % 65536) + 1232020787675153630407411 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r264 col / rDen col % 65536) + 1150873391964695144795536 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r274 col / rDen col % 65536) + 988736414042927582684746 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r284 col / rDen col % 65536) + 1538333515824128088890896 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r294 col / rDen col % 65536) + 1213249716132463244985652 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r304 col / rDen col % 65536) + 1364728169639546717274036 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r314 col / rDen col % 65536) + 1157048566654935665345932 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r324 col / rDen col % 65536) + 1112954228127468788830296 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r334 col / rDen col % 65536) + 1162041597878182055245696 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r344 col / rDen col % 65536) + 1207260884234216570352160 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r354 col / rDen col % 65536) + 1112661843704353096754533 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r364 col / rDen col % 65536) + 1093972783286280518426101 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r374 col / rDen col % 65536) + 1182422475278378691978112 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r384 col / rDen col % 65536) + 1413570467594412347174859 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r394 col / rDen col % 65536) + 1029416753375425494591808 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r404 col / rDen col % 65536) + 1317584998607897800862746 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r414 col / rDen col % 65536) + 1207928051077928134205049 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r424 col / rDen col % 65536) + 1232596281983375480001836 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r434 col / rDen col % 65536) + 1272393095473560218312436 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r444 col / rDen col % 65536) + 1183560933570064406659423 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r454 col / rDen col % 65536) + 1366342482394666574467022 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r464 col / rDen col % 65536) + 1176217360725100487317198 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r474 col / rDen col % 65536) + 1335196087198023388881144 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r484 col / rDen col % 65536) + 1268517774851815734211648 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179450220271520486131932646 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_484 (col : Nat) : specialized484 col = jrNat 484 col := by
  rfl

def alphaSpecial484 (b : Nat) : Nat :=
  sumNat (fun j => (specialized484 (20*b+j) - if 484 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_484 (b : Nat) : alphaPart 484 b = alphaSpecial484 b := by
  unfold alphaPart alphaSpecial484
  simp only [specialized_correct_484]

theorem alpha_part_484_0 : alphaPart 484 0 = 4155193504571904745541665 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_1 : alphaPart 484 1 = 5050700288540330813022535 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_2 : alphaPart 484 2 = 3779229635784558355494673 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_3 : alphaPart 484 3 = 3783251554824928391782243 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_4 : alphaPart 484 4 = 6435584876493718076107670 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_5 : alphaPart 484 5 = 4335079661763997530866788 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_6 : alphaPart 484 6 = 3821316737498043617595466 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_7 : alphaPart 484 7 = 4588683595122601768932327 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_8 : alphaPart 484 8 = 4585623021850473237443889 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_9 : alphaPart 484 9 = 4349141034573651572492108 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_10 : alphaPart 484 10 = 7242611628957121327124924 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_11 : alphaPart 484 11 = 4681840012219630509638667 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_12 : alphaPart 484 12 = 4190225978211060369505904 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_13 : alphaPart 484 13 = 4430035833770284954175041 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_14 : alphaPart 484 14 = 5460850271351745877417780 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_15 : alphaPart 484 15 = 6146249160997036691529171 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_16 : alphaPart 484 16 = 5750757009665199284140964 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_17 : alphaPart 484 17 = 4504830648107833900788674 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_18 : alphaPart 484 18 = 3258071708187290374438849 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_19 : alphaPart 484 19 = 3948231293552901990208628 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_20 : alphaPart 484 20 = 7017728337046161685630370 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_21 : alphaPart 484 21 = 3890406800928466983746990 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_22 : alphaPart 484 22 = 5351958521218360324927831 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_23 : alphaPart 484 23 = 4532949603657163466276574 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_24 : alphaPart 484 24 = 5801829824029730943116221 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_25 : alphaPart 484 25 = 5011962864365099707955787 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_26 : alphaPart 484 26 = 5158919371969311410998821 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_27 : alphaPart 484 27 = 4465921186468812735374451 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_28 : alphaPart 484 28 = 4985389407567448523615311 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_29 : alphaPart 484 29 = 5943640190043705050541452 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_30 : alphaPart 484 30 = 3823207659270348807051130 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_31 : alphaPart 484 31 = 5067620058288313580529961 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_32 : alphaPart 484 32 = 6046961982101450035464843 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_33 : alphaPart 484 33 = 4569620211092379378908098 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_34 : alphaPart 484 34 = 4391638313615299357414265 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_35 : alphaPart 484 35 = 5484392309281989677535971 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_36 : alphaPart 484 36 = 3552332203646050676602444 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_37 : alphaPart 484 37 = 4389783912597114022166309 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_38 : alphaPart 484 38 = 4318894537180489015061551 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_39 : alphaPart 484 39 = 3419145049632732593696232 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_40 : alphaPart 484 40 = 6106756551103858643861112 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_41 : alphaPart 484 41 = 5414726323690038971776501 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_42 : alphaPart 484 42 = 4448136236312824097305364 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_43 : alphaPart 484 43 = 4735081387247528292054067 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_44 : alphaPart 484 44 = 4569656170397748883492112 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_45 : alphaPart 484 45 = 5962624096297252956730546 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_46 : alphaPart 484 46 = 6089602381852166338683884 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_47 : alphaPart 484 47 = 4903003689021747384430317 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_48 : alphaPart 484 48 = 5042863820832543942650292 := by
  rw [alpha_special_eq_484]
  decide +kernel
theorem alpha_part_484_49 : alphaPart 484 49 = 5023993441182439177186277 := by
  rw [alpha_special_eq_484]
  decide +kernel

def alphaValues484 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4155193504571904745541665 else (if b < 2 then 5050700288540330813022535 else 3779229635784558355494673)) else (if b < 4 then 3783251554824928391782243 else (if b < 5 then 6435584876493718076107670 else 4335079661763997530866788))) else (if b < 9 then (if b < 7 then 3821316737498043617595466 else (if b < 8 then 4588683595122601768932327 else 4585623021850473237443889)) else (if b < 10 then 4349141034573651572492108 else (if b < 11 then 7242611628957121327124924 else 4681840012219630509638667)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4190225978211060369505904 else (if b < 14 then 4430035833770284954175041 else 5460850271351745877417780)) else (if b < 16 then 6146249160997036691529171 else (if b < 17 then 5750757009665199284140964 else 4504830648107833900788674))) else (if b < 21 then (if b < 19 then 3258071708187290374438849 else (if b < 20 then 3948231293552901990208628 else 7017728337046161685630370)) else (if b < 23 then (if b < 22 then 3890406800928466983746990 else 5351958521218360324927831) else (if b < 24 then 4532949603657163466276574 else 5801829824029730943116221))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5011962864365099707955787 else (if b < 27 then 5158919371969311410998821 else 4465921186468812735374451)) else (if b < 29 then 4985389407567448523615311 else (if b < 30 then 5943640190043705050541452 else 3823207659270348807051130))) else (if b < 34 then (if b < 32 then 5067620058288313580529961 else (if b < 33 then 6046961982101450035464843 else 4569620211092379378908098)) else (if b < 35 then 4391638313615299357414265 else (if b < 36 then 5484392309281989677535971 else 3552332203646050676602444)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4389783912597114022166309 else (if b < 39 then 4318894537180489015061551 else 3419145049632732593696232)) else (if b < 41 then 6106756551103858643861112 else (if b < 42 then 5414726323690038971776501 else 4448136236312824097305364))) else (if b < 46 then (if b < 44 then 4735081387247528292054067 else (if b < 45 then 4569656170397748883492112 else 5962624096297252956730546)) else (if b < 48 then (if b < 47 then 6089602381852166338683884 else 4903003689021747384430317) else (if b < 49 then 5042863820832543942650292 else 5023993441182439177186277))))))

theorem alpha_row_484 : alphaRow 484 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 484 380000000000000000000000000 alphaValues484
  · intro b
    fin_cases b
    · exact alpha_part_484_0
    · exact alpha_part_484_1
    · exact alpha_part_484_2
    · exact alpha_part_484_3
    · exact alpha_part_484_4
    · exact alpha_part_484_5
    · exact alpha_part_484_6
    · exact alpha_part_484_7
    · exact alpha_part_484_8
    · exact alpha_part_484_9
    · exact alpha_part_484_10
    · exact alpha_part_484_11
    · exact alpha_part_484_12
    · exact alpha_part_484_13
    · exact alpha_part_484_14
    · exact alpha_part_484_15
    · exact alpha_part_484_16
    · exact alpha_part_484_17
    · exact alpha_part_484_18
    · exact alpha_part_484_19
    · exact alpha_part_484_20
    · exact alpha_part_484_21
    · exact alpha_part_484_22
    · exact alpha_part_484_23
    · exact alpha_part_484_24
    · exact alpha_part_484_25
    · exact alpha_part_484_26
    · exact alpha_part_484_27
    · exact alpha_part_484_28
    · exact alpha_part_484_29
    · exact alpha_part_484_30
    · exact alpha_part_484_31
    · exact alpha_part_484_32
    · exact alpha_part_484_33
    · exact alpha_part_484_34
    · exact alpha_part_484_35
    · exact alpha_part_484_36
    · exact alpha_part_484_37
    · exact alpha_part_484_38
    · exact alpha_part_484_39
    · exact alpha_part_484_40
    · exact alpha_part_484_41
    · exact alpha_part_484_42
    · exact alpha_part_484_43
    · exact alpha_part_484_44
    · exact alpha_part_484_45
    · exact alpha_part_484_46
    · exact alpha_part_484_47
    · exact alpha_part_484_48
    · exact alpha_part_484_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
