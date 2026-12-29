module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized480 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177397505196465519694848970 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_480 (col : Nat) : specialized480 col = jrNat 480 col := by
  rfl

def alphaSpecial480 (b : Nat) : Nat :=
  sumNat (fun j => (specialized480 (20*b+j) - if 480 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_480 (b : Nat) : alphaPart 480 b = alphaSpecial480 b := by
  unfold alphaPart alphaSpecial480
  simp only [specialized_correct_480]

theorem alpha_part_480_0 : alphaPart 480 0 = 5126606514235238665386252 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_1 : alphaPart 480 1 = 4992457183739970915529582 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_2 : alphaPart 480 2 = 8464282746415450032725158 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_3 : alphaPart 480 3 = 6479828484843032912177971 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_4 : alphaPart 480 4 = 7072579297171223287802304 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_5 : alphaPart 480 5 = 7686566775382868139007643 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_6 : alphaPart 480 6 = 4978354793211389054380610 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_7 : alphaPart 480 7 = 7482021588668179230359913 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_8 : alphaPart 480 8 = 5036803134179635665193057 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_9 : alphaPart 480 9 = 8101636013818210952671383 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_10 : alphaPart 480 10 = 6238571693441255856019853 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_11 : alphaPart 480 11 = 7552696753251024108266620 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_12 : alphaPart 480 12 = 7080985623396217718325654 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_13 : alphaPart 480 13 = 4849902340420687914889125 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_14 : alphaPart 480 14 = 4822253126987925295428041 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_15 : alphaPart 480 15 = 6396573777525869329497734 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_16 : alphaPart 480 16 = 6632563538467095729640689 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_17 : alphaPart 480 17 = 5848345124083063271997491 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_18 : alphaPart 480 18 = 6344747989217922312590365 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_19 : alphaPart 480 19 = 4614538721996163573830725 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_20 : alphaPart 480 20 = 5888685054843853218218554 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_21 : alphaPart 480 21 = 4444372562106411156888819 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_22 : alphaPart 480 22 = 7018709391632974420088508 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_23 : alphaPart 480 23 = 5412733823551674228889041 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_24 : alphaPart 480 24 = 7262194442576027585840383 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_25 : alphaPart 480 25 = 5762618319299140269733438 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_26 : alphaPart 480 26 = 6098532246519467424605309 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_27 : alphaPart 480 27 = 8567938701484860985369574 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_28 : alphaPart 480 28 = 5998403391650841262167275 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_29 : alphaPart 480 29 = 5001892618601397781626526 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_30 : alphaPart 480 30 = 6135696352529424416629433 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_31 : alphaPart 480 31 = 7595956506997003046303891 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_32 : alphaPart 480 32 = 5828719135042402167431562 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_33 : alphaPart 480 33 = 6922131201550420246978079 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_34 : alphaPart 480 34 = 5342256778910252464039768 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_35 : alphaPart 480 35 = 6738142792093438736790266 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_36 : alphaPart 480 36 = 7400606145056977932861897 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_37 : alphaPart 480 37 = 5538277046204728005496349 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_38 : alphaPart 480 38 = 5565150206788735182269466 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_39 : alphaPart 480 39 = 4991637673480520673485742 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_40 : alphaPart 480 40 = 6940747856218403147171857 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_41 : alphaPart 480 41 = 4231302361692380663872582 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_42 : alphaPart 480 42 = 8557316628017082156772104 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_43 : alphaPart 480 43 = 5700885857452100857138072 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_44 : alphaPart 480 44 = 6326687632804401051123555 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_45 : alphaPart 480 45 = 4644692266568407157952509 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_46 : alphaPart 480 46 = 6564315470656320462643882 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_47 : alphaPart 480 47 = 4913582670297410569760003 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_48 : alphaPart 480 48 = 7023069160663356544567254 := by
  rw [alpha_special_eq_480]
  decide +kernel
theorem alpha_part_480_49 : alphaPart 480 49 = 5898457910319369084185627 := by
  rw [alpha_special_eq_480]
  decide +kernel

def alphaValues480 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5126606514235238665386252 else (if b < 2 then 4992457183739970915529582 else 8464282746415450032725158)) else (if b < 4 then 6479828484843032912177971 else (if b < 5 then 7072579297171223287802304 else 7686566775382868139007643))) else (if b < 9 then (if b < 7 then 4978354793211389054380610 else (if b < 8 then 7482021588668179230359913 else 5036803134179635665193057)) else (if b < 10 then 8101636013818210952671383 else (if b < 11 then 6238571693441255856019853 else 7552696753251024108266620)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7080985623396217718325654 else (if b < 14 then 4849902340420687914889125 else 4822253126987925295428041)) else (if b < 16 then 6396573777525869329497734 else (if b < 17 then 6632563538467095729640689 else 5848345124083063271997491))) else (if b < 21 then (if b < 19 then 6344747989217922312590365 else (if b < 20 then 4614538721996163573830725 else 5888685054843853218218554)) else (if b < 23 then (if b < 22 then 4444372562106411156888819 else 7018709391632974420088508) else (if b < 24 then 5412733823551674228889041 else 7262194442576027585840383))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5762618319299140269733438 else (if b < 27 then 6098532246519467424605309 else 8567938701484860985369574)) else (if b < 29 then 5998403391650841262167275 else (if b < 30 then 5001892618601397781626526 else 6135696352529424416629433))) else (if b < 34 then (if b < 32 then 7595956506997003046303891 else (if b < 33 then 5828719135042402167431562 else 6922131201550420246978079)) else (if b < 35 then 5342256778910252464039768 else (if b < 36 then 6738142792093438736790266 else 7400606145056977932861897)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5538277046204728005496349 else (if b < 39 then 5565150206788735182269466 else 4991637673480520673485742)) else (if b < 41 then 6940747856218403147171857 else (if b < 42 then 4231302361692380663872582 else 8557316628017082156772104))) else (if b < 46 then (if b < 44 then 5700885857452100857138072 else (if b < 45 then 6326687632804401051123555 else 4644692266568407157952509)) else (if b < 48 then (if b < 47 then 6564315470656320462643882 else 4913582670297410569760003) else (if b < 49 then 7023069160663356544567254 else 5898457910319369084185627))))))

theorem alpha_row_480 : alphaRow 480 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 480 380000000000000000000000000 alphaValues480
  · intro b
    fin_cases b
    · exact alpha_part_480_0
    · exact alpha_part_480_1
    · exact alpha_part_480_2
    · exact alpha_part_480_3
    · exact alpha_part_480_4
    · exact alpha_part_480_5
    · exact alpha_part_480_6
    · exact alpha_part_480_7
    · exact alpha_part_480_8
    · exact alpha_part_480_9
    · exact alpha_part_480_10
    · exact alpha_part_480_11
    · exact alpha_part_480_12
    · exact alpha_part_480_13
    · exact alpha_part_480_14
    · exact alpha_part_480_15
    · exact alpha_part_480_16
    · exact alpha_part_480_17
    · exact alpha_part_480_18
    · exact alpha_part_480_19
    · exact alpha_part_480_20
    · exact alpha_part_480_21
    · exact alpha_part_480_22
    · exact alpha_part_480_23
    · exact alpha_part_480_24
    · exact alpha_part_480_25
    · exact alpha_part_480_26
    · exact alpha_part_480_27
    · exact alpha_part_480_28
    · exact alpha_part_480_29
    · exact alpha_part_480_30
    · exact alpha_part_480_31
    · exact alpha_part_480_32
    · exact alpha_part_480_33
    · exact alpha_part_480_34
    · exact alpha_part_480_35
    · exact alpha_part_480_36
    · exact alpha_part_480_37
    · exact alpha_part_480_38
    · exact alpha_part_480_39
    · exact alpha_part_480_40
    · exact alpha_part_480_41
    · exact alpha_part_480_42
    · exact alpha_part_480_43
    · exact alpha_part_480_44
    · exact alpha_part_480_45
    · exact alpha_part_480_46
    · exact alpha_part_480_47
    · exact alpha_part_480_48
    · exact alpha_part_480_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
