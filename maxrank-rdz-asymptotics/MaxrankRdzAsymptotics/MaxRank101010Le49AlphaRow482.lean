module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized482 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178757199989477054429710448 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_482 (col : Nat) : specialized482 col = jrNat 482 col := by
  rfl

def alphaSpecial482 (b : Nat) : Nat :=
  sumNat (fun j => (specialized482 (20*b+j) - if 482 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_482 (b : Nat) : alphaPart 482 b = alphaSpecial482 b := by
  unfold alphaPart alphaSpecial482
  simp only [specialized_correct_482]

theorem alpha_part_482_0 : alphaPart 482 0 = 4359410567891451043153282 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_1 : alphaPart 482 1 = 6772615530121208619272320 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_2 : alphaPart 482 2 = 3594844223462213306961829 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_3 : alphaPart 482 3 = 4634766158753182438671568 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_4 : alphaPart 482 4 = 4830888333463207079050070 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_5 : alphaPart 482 5 = 6150633244276677644188783 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_6 : alphaPart 482 6 = 4091383277326532548233960 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_7 : alphaPart 482 7 = 5546417509803826012575541 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_8 : alphaPart 482 8 = 3811025196234359346445410 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_9 : alphaPart 482 9 = 5211521526019824847964899 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_10 : alphaPart 482 10 = 4778222445294062440301295 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_11 : alphaPart 482 11 = 3906895428596851017761729 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_12 : alphaPart 482 12 = 5803959999351193751877360 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_13 : alphaPart 482 13 = 4706516835812963280284725 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_14 : alphaPart 482 14 = 6286959794787049937145716 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_15 : alphaPart 482 15 = 6462570944447568004995310 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_16 : alphaPart 482 16 = 5753064316144560176450681 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_17 : alphaPart 482 17 = 5797624592574645180415033 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_18 : alphaPart 482 18 = 4142634337325632147754616 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_19 : alphaPart 482 19 = 5730618959695451642186814 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_20 : alphaPart 482 20 = 4379160638116721268978151 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_21 : alphaPart 482 21 = 4175334926372231246034404 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_22 : alphaPart 482 22 = 3581023272460203960021056 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_23 : alphaPart 482 23 = 5403664994962091248373755 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_24 : alphaPart 482 24 = 4346033633402694134005704 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_25 : alphaPart 482 25 = 4317266998626772011668310 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_26 : alphaPart 482 26 = 4298895723764442228592150 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_27 : alphaPart 482 27 = 5574790933144057316011783 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_28 : alphaPart 482 28 = 5718456847696741891364320 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_29 : alphaPart 482 29 = 4447078382833305449587954 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_30 : alphaPart 482 30 = 4692313054330115264935673 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_31 : alphaPart 482 31 = 5089349646377796479403736 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_32 : alphaPart 482 32 = 4778226398820746722606107 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_33 : alphaPart 482 33 = 4765956240489490441309452 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_34 : alphaPart 482 34 = 4864392079995620849076260 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_35 : alphaPart 482 35 = 4106023988929545856158547 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_36 : alphaPart 482 36 = 5079425124320537922612529 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_37 : alphaPart 482 37 = 5222994163338996623520436 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_38 : alphaPart 482 38 = 4723814577990108141488132 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_39 : alphaPart 482 39 = 5460103530621782058027958 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_40 : alphaPart 482 40 = 5559197940275986057783317 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_41 : alphaPart 482 41 = 5400353303149666335417180 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_42 : alphaPart 482 42 = 5496656225969585230190095 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_43 : alphaPart 482 43 = 5869163093721089490361796 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_44 : alphaPart 482 44 = 3393393661161449033509707 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_45 : alphaPart 482 45 = 6081350894566353727038284 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_46 : alphaPart 482 46 = 4071323796306388804143037 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_47 : alphaPart 482 47 = 4250076907610961168096470 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_48 : alphaPart 482 48 = 6070961985766628420341820 := by
  rw [alpha_special_eq_482]
  decide +kernel
theorem alpha_part_482_49 : alphaPart 482 49 = 4760378241163196726714314 := by
  rw [alpha_special_eq_482]
  decide +kernel

def alphaValues482 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4359410567891451043153282 else (if b < 2 then 6772615530121208619272320 else 3594844223462213306961829)) else (if b < 4 then 4634766158753182438671568 else (if b < 5 then 4830888333463207079050070 else 6150633244276677644188783))) else (if b < 9 then (if b < 7 then 4091383277326532548233960 else (if b < 8 then 5546417509803826012575541 else 3811025196234359346445410)) else (if b < 10 then 5211521526019824847964899 else (if b < 11 then 4778222445294062440301295 else 3906895428596851017761729)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5803959999351193751877360 else (if b < 14 then 4706516835812963280284725 else 6286959794787049937145716)) else (if b < 16 then 6462570944447568004995310 else (if b < 17 then 5753064316144560176450681 else 5797624592574645180415033))) else (if b < 21 then (if b < 19 then 4142634337325632147754616 else (if b < 20 then 5730618959695451642186814 else 4379160638116721268978151)) else (if b < 23 then (if b < 22 then 4175334926372231246034404 else 3581023272460203960021056) else (if b < 24 then 5403664994962091248373755 else 4346033633402694134005704))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4317266998626772011668310 else (if b < 27 then 4298895723764442228592150 else 5574790933144057316011783)) else (if b < 29 then 5718456847696741891364320 else (if b < 30 then 4447078382833305449587954 else 4692313054330115264935673))) else (if b < 34 then (if b < 32 then 5089349646377796479403736 else (if b < 33 then 4778226398820746722606107 else 4765956240489490441309452)) else (if b < 35 then 4864392079995620849076260 else (if b < 36 then 4106023988929545856158547 else 5079425124320537922612529)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5222994163338996623520436 else (if b < 39 then 4723814577990108141488132 else 5460103530621782058027958)) else (if b < 41 then 5559197940275986057783317 else (if b < 42 then 5400353303149666335417180 else 5496656225969585230190095))) else (if b < 46 then (if b < 44 then 5869163093721089490361796 else (if b < 45 then 3393393661161449033509707 else 6081350894566353727038284)) else (if b < 48 then (if b < 47 then 4071323796306388804143037 else 4250076907610961168096470) else (if b < 49 then 6070961985766628420341820 else 4760378241163196726714314))))))

theorem alpha_row_482 : alphaRow 482 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 482 380000000000000000000000000 alphaValues482
  · intro b
    fin_cases b
    · exact alpha_part_482_0
    · exact alpha_part_482_1
    · exact alpha_part_482_2
    · exact alpha_part_482_3
    · exact alpha_part_482_4
    · exact alpha_part_482_5
    · exact alpha_part_482_6
    · exact alpha_part_482_7
    · exact alpha_part_482_8
    · exact alpha_part_482_9
    · exact alpha_part_482_10
    · exact alpha_part_482_11
    · exact alpha_part_482_12
    · exact alpha_part_482_13
    · exact alpha_part_482_14
    · exact alpha_part_482_15
    · exact alpha_part_482_16
    · exact alpha_part_482_17
    · exact alpha_part_482_18
    · exact alpha_part_482_19
    · exact alpha_part_482_20
    · exact alpha_part_482_21
    · exact alpha_part_482_22
    · exact alpha_part_482_23
    · exact alpha_part_482_24
    · exact alpha_part_482_25
    · exact alpha_part_482_26
    · exact alpha_part_482_27
    · exact alpha_part_482_28
    · exact alpha_part_482_29
    · exact alpha_part_482_30
    · exact alpha_part_482_31
    · exact alpha_part_482_32
    · exact alpha_part_482_33
    · exact alpha_part_482_34
    · exact alpha_part_482_35
    · exact alpha_part_482_36
    · exact alpha_part_482_37
    · exact alpha_part_482_38
    · exact alpha_part_482_39
    · exact alpha_part_482_40
    · exact alpha_part_482_41
    · exact alpha_part_482_42
    · exact alpha_part_482_43
    · exact alpha_part_482_44
    · exact alpha_part_482_45
    · exact alpha_part_482_46
    · exact alpha_part_482_47
    · exact alpha_part_482_48
    · exact alpha_part_482_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
