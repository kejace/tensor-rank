module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized489 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1271327754323725416581827 * (r4 col / rDen col % 65536) + 1151576549355940997784141 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r989 col / rDen col % 65536))) + (1154773385804465368407346 * (r14 col / rDen col % 65536) + 1050308281251923348589946 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r999 col / rDen col % 65536))) + (1235756885722926014205366 * (r24 col / rDen col % 65536) + 1190426548249556827112536 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1009 col / rDen col % 65536))) + (1588815885902775702974486 * (r34 col / rDen col % 65536) + 1352386524677816715457301 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1019 col / rDen col % 65536))) + (1195888294869442417818636 * (r44 col / rDen col % 65536) + 1232912043455578605217299 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1029 col / rDen col % 65536))) + (1254807617127735617251357 * (r54 col / rDen col % 65536) + 1306121946374757328938373 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1039 col / rDen col % 65536))) + (1199890913913825181705166 * (r64 col / rDen col % 65536) + 1192384903428934050658792 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1049 col / rDen col % 65536))) + (1232628201866121935448784 * (r74 col / rDen col % 65536) + 1210511192239614739221067 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1059 col / rDen col % 65536))) + (1105102549270027554859440 * (r84 col / rDen col % 65536) + 1155609021386771841855432 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1069 col / rDen col % 65536))) + (1192570199401673619296616 * (r94 col / rDen col % 65536) + 1255416173167951260995236 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1079 col / rDen col % 65536))) + (1224080459630311085774018 * (r104 col / rDen col % 65536) + 1228648063036093670291984 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1089 col / rDen col % 65536))) + (1269309523837594051721266 * (r114 col / rDen col % 65536) + 1226254903249369459477596 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1099 col / rDen col % 65536))) + (1242773966246322666031118 * (r124 col / rDen col % 65536) + 1118815909530139775997014 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1109 col / rDen col % 65536))) + (1203385488411722062949329 * (r134 col / rDen col % 65536) + 1182295439864134644955279 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1119 col / rDen col % 65536))) + (1155978454616651518044526 * (r144 col / rDen col % 65536) + 1121164408252422935362426 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1129 col / rDen col % 65536))) + (1201405028819924057156720 * (r154 col / rDen col % 65536) + 1199423392705033926928992 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1139 col / rDen col % 65536))) + (1500162692934942771927402 * (r164 col / rDen col % 65536) + 1183433751632641515760248 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1149 col / rDen col % 65536))) + (1250455991531419054704240 * (r174 col / rDen col % 65536) + 1251540825575776220915296 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1159 col / rDen col % 65536))) + (1198658138659889077678621 * (r184 col / rDen col % 65536) + 1207707256643660486816476 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1169 col / rDen col % 65536))) + (1141141669409469496966600 * (r194 col / rDen col % 65536) + 1501212014998160149127776 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1179 col / rDen col % 65536))) + (1193516163632076867202885 * (r204 col / rDen col % 65536) + 1213744517044898047607152 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1189 col / rDen col % 65536))) + (1245616767130697360914765 * (r214 col / rDen col % 65536) + 1095521701804958741731518 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1199 col / rDen col % 65536))) + (1349143554437404135316518 * (r224 col / rDen col % 65536) + 1177671746791268997887212 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1209 col / rDen col % 65536))) + (1300904694420327439776486 * (r234 col / rDen col % 65536) + 1312438392473490327558950 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1219 col / rDen col % 65536))) + (1380244769121141384944608 * (r244 col / rDen col % 65536) + 1263460377631145595647353 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1229 col / rDen col % 65536))) + (1205309819222468825035466 * (r254 col / rDen col % 65536) + 1213193389002476075149750 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1239 col / rDen col % 65536))) + (1236560212420742031501934 * (r264 col / rDen col % 65536) + 1162872001207821489817936 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1249 col / rDen col % 65536))) + (1162603162902020268486304 * (r274 col / rDen col % 65536) + 1354256292713824633789169 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1259 col / rDen col % 65536))) + (1243466939118163488994948 * (r284 col / rDen col % 65536) + 1275785483633391270629296 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1269 col / rDen col % 65536))) + (1169504123776376165946298 * (r294 col / rDen col % 65536) + 1207538473685124321003484 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1279 col / rDen col % 65536))) + (1045750885154804797284046 * (r304 col / rDen col % 65536) + 1504366384269376707854990 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1289 col / rDen col % 65536))) + (1268366011961356436623100 * (r314 col / rDen col % 65536) + 1345388261720503066629168 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1299 col / rDen col % 65536))) + (1143036032822249836750594 * (r324 col / rDen col % 65536) + 1253575648784592155473516 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1309 col / rDen col % 65536))) + (1500892957029207109089763 * (r334 col / rDen col % 65536) + 1332354831376448127216256 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1319 col / rDen col % 65536))) + (1479223836457601287070164 * (r344 col / rDen col % 65536) + 1192840939303670316784864 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1329 col / rDen col % 65536))) + (1280106326556065108628712 * (r354 col / rDen col % 65536) + 1309212486131122502887942 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1339 col / rDen col % 65536))) + (1173744375268774364183568 * (r364 col / rDen col % 65536) + 1301424751912260233743472 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1349 col / rDen col % 65536))) + (1216455128521875604969434 * (r374 col / rDen col % 65536) + 1207445053932862233928162 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1359 col / rDen col % 65536))) + (1403207799146689361091322 * (r384 col / rDen col % 65536) + 1570564770808825420435522 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1369 col / rDen col % 65536))) + (1071294644807855786840068 * (r394 col / rDen col % 65536) + 838304588301448067929024 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1379 col / rDen col % 65536))) + (1206186074377529470173616 * (r404 col / rDen col % 65536) + 1220147516561968558413220 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1389 col / rDen col % 65536))) + (1493076409545637987632824 * (r414 col / rDen col % 65536) + 1284318594484172502065607 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1399 col / rDen col % 65536))) + (1220612913672939903598801 * (r424 col / rDen col % 65536) + 1198563105377521424473426 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1409 col / rDen col % 65536))) + (1178013924683908769335612 * (r434 col / rDen col % 65536) + 1229035455397766424581641 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1419 col / rDen col % 65536))) + (1209868319517126046167776 * (r444 col / rDen col % 65536) + 1242865395806912762989152 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1429 col / rDen col % 65536))) + (1175906475339238473138322 * (r454 col / rDen col % 65536) + 1324539921564810834374798 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1439 col / rDen col % 65536))) + (1223549746521713230090976 * (r464 col / rDen col % 65536) + 1237863786559962864871952 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1449 col / rDen col % 65536))) + (1213338544891403598539401 * (r474 col / rDen col % 65536) + 1146675960317515547128376 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1459 col / rDen col % 65536))) + (1210080868458415217901415 * (r484 col / rDen col % 65536) + 1214508607881264296686768 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 181594582372527114420056264 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_489 (col : Nat) : specialized489 col = jrNat 489 col := by
  rfl

def alphaSpecial489 (b : Nat) : Nat :=
  sumNat (fun j => (specialized489 (20*b+j) - if 489 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_489 (b : Nat) : alphaPart 489 b = alphaSpecial489 b := by
  unfold alphaPart alphaSpecial489
  simp only [specialized_correct_489]

theorem alpha_part_489_0 : alphaPart 489 0 = 6000356190904433670206494 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_1 : alphaPart 489 1 = 5645552022268253670742020 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_2 : alphaPart 489 2 = 7167827951421182418165372 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_3 : alphaPart 489 3 = 6170627416459418095806422 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_4 : alphaPart 489 4 = 4998022356528394252427189 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_5 : alphaPart 489 5 = 5539152322608296589709688 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_6 : alphaPart 489 6 = 4989535404604430592679591 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_7 : alphaPart 489 7 = 6992716678043009420423388 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_8 : alphaPart 489 8 = 5979283024921474483210536 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_9 : alphaPart 489 9 = 5248727146638250049618969 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_10 : alphaPart 489 10 = 4252733840480603899731541 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_11 : alphaPart 489 11 = 4666353450327293081797295 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_12 : alphaPart 489 12 = 6376426694363337303206259 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_13 : alphaPart 489 13 = 6547692814313267837395523 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_14 : alphaPart 489 14 = 7048605910079245308774271 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_15 : alphaPart 489 15 = 6585685112116821720199197 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_16 : alphaPart 489 16 = 5587116801820159060256446 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_17 : alphaPart 489 17 = 4331657309805823133198380 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_18 : alphaPart 489 18 = 6751267468820706220139334 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_19 : alphaPart 489 19 = 5444034177952193817372501 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_20 : alphaPart 489 20 = 5535331431433879153130469 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_21 : alphaPart 489 21 = 6726879488690346289985674 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_22 : alphaPart 489 22 = 5524702048930432343727050 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_23 : alphaPart 489 23 = 6361711571811447482565453 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_24 : alphaPart 489 24 = 7092448316386340868717095 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_25 : alphaPart 489 25 = 6586930165070221964647537 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_26 : alphaPart 489 26 = 6233907905114654382189136 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_27 : alphaPart 489 27 = 4717776074048905775934804 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_28 : alphaPart 489 28 = 6065765212018388521949442 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_29 : alphaPart 489 29 = 4594790646792134715376921 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_30 : alphaPart 489 30 = 4282106892812892135746372 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_31 : alphaPart 489 31 = 5409987839592223912071784 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_32 : alphaPart 489 32 = 6017711917604062642249386 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_33 : alphaPart 489 33 = 4605948454856591464477472 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_34 : alphaPart 489 34 = 5395727083136600557692286 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_35 : alphaPart 489 35 = 6167649574470981373437773 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_36 : alphaPart 489 36 = 6620330018847462132611393 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_37 : alphaPart 489 37 = 5700316056478787285649113 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_38 : alphaPart 489 38 = 7597743022703023972999736 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_39 : alphaPart 489 39 = 5693306827941284563039368 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_40 : alphaPart 489 40 = 4516083626654412008211114 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_41 : alphaPart 489 41 = 5997066096692140016960438 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_42 : alphaPart 489 42 = 4754598774207045025432225 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_43 : alphaPart 489 43 = 6997126005986048385943925 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_44 : alphaPart 489 44 = 5546829089410242936776371 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_45 : alphaPart 489 45 = 6823779067590305864032438 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_46 : alphaPart 489 46 = 5714875933196850859401547 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_47 : alphaPart 489 47 = 6299166845672373302081111 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_48 : alphaPart 489 48 = 5799754947090744786055694 := by
  rw [alpha_special_eq_489]
  decide +kernel
theorem alpha_part_489_49 : alphaPart 489 49 = 5733833861659896935348966 := by
  rw [alpha_special_eq_489]
  decide +kernel

def alphaValues489 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6000356190904433670206494 else (if b < 2 then 5645552022268253670742020 else 7167827951421182418165372)) else (if b < 4 then 6170627416459418095806422 else (if b < 5 then 4998022356528394252427189 else 5539152322608296589709688))) else (if b < 9 then (if b < 7 then 4989535404604430592679591 else (if b < 8 then 6992716678043009420423388 else 5979283024921474483210536)) else (if b < 10 then 5248727146638250049618969 else (if b < 11 then 4252733840480603899731541 else 4666353450327293081797295)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6376426694363337303206259 else (if b < 14 then 6547692814313267837395523 else 7048605910079245308774271)) else (if b < 16 then 6585685112116821720199197 else (if b < 17 then 5587116801820159060256446 else 4331657309805823133198380))) else (if b < 21 then (if b < 19 then 6751267468820706220139334 else (if b < 20 then 5444034177952193817372501 else 5535331431433879153130469)) else (if b < 23 then (if b < 22 then 6726879488690346289985674 else 5524702048930432343727050) else (if b < 24 then 6361711571811447482565453 else 7092448316386340868717095))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6586930165070221964647537 else (if b < 27 then 6233907905114654382189136 else 4717776074048905775934804)) else (if b < 29 then 6065765212018388521949442 else (if b < 30 then 4594790646792134715376921 else 4282106892812892135746372))) else (if b < 34 then (if b < 32 then 5409987839592223912071784 else (if b < 33 then 6017711917604062642249386 else 4605948454856591464477472)) else (if b < 35 then 5395727083136600557692286 else (if b < 36 then 6167649574470981373437773 else 6620330018847462132611393)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5700316056478787285649113 else (if b < 39 then 7597743022703023972999736 else 5693306827941284563039368)) else (if b < 41 then 4516083626654412008211114 else (if b < 42 then 5997066096692140016960438 else 4754598774207045025432225))) else (if b < 46 then (if b < 44 then 6997126005986048385943925 else (if b < 45 then 5546829089410242936776371 else 6823779067590305864032438)) else (if b < 48 then (if b < 47 then 5714875933196850859401547 else 6299166845672373302081111) else (if b < 49 then 5799754947090744786055694 else 5733833861659896935348966))))))

theorem alpha_row_489 : alphaRow 489 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 489 380000000000000000000000000 alphaValues489
  · intro b
    fin_cases b
    · exact alpha_part_489_0
    · exact alpha_part_489_1
    · exact alpha_part_489_2
    · exact alpha_part_489_3
    · exact alpha_part_489_4
    · exact alpha_part_489_5
    · exact alpha_part_489_6
    · exact alpha_part_489_7
    · exact alpha_part_489_8
    · exact alpha_part_489_9
    · exact alpha_part_489_10
    · exact alpha_part_489_11
    · exact alpha_part_489_12
    · exact alpha_part_489_13
    · exact alpha_part_489_14
    · exact alpha_part_489_15
    · exact alpha_part_489_16
    · exact alpha_part_489_17
    · exact alpha_part_489_18
    · exact alpha_part_489_19
    · exact alpha_part_489_20
    · exact alpha_part_489_21
    · exact alpha_part_489_22
    · exact alpha_part_489_23
    · exact alpha_part_489_24
    · exact alpha_part_489_25
    · exact alpha_part_489_26
    · exact alpha_part_489_27
    · exact alpha_part_489_28
    · exact alpha_part_489_29
    · exact alpha_part_489_30
    · exact alpha_part_489_31
    · exact alpha_part_489_32
    · exact alpha_part_489_33
    · exact alpha_part_489_34
    · exact alpha_part_489_35
    · exact alpha_part_489_36
    · exact alpha_part_489_37
    · exact alpha_part_489_38
    · exact alpha_part_489_39
    · exact alpha_part_489_40
    · exact alpha_part_489_41
    · exact alpha_part_489_42
    · exact alpha_part_489_43
    · exact alpha_part_489_44
    · exact alpha_part_489_45
    · exact alpha_part_489_46
    · exact alpha_part_489_47
    · exact alpha_part_489_48
    · exact alpha_part_489_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
