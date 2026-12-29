module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized182 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176055092369948874964908735 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_182 (col : Nat) : specialized182 col = jrNat 182 col := by
  rfl

def alphaSpecial182 (b : Nat) : Nat :=
  sumNat (fun j => (specialized182 (20*b+j) - if 182 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_182 (b : Nat) : alphaPart 182 b = alphaSpecial182 b := by
  unfold alphaPart alphaSpecial182
  simp only [specialized_correct_182]

theorem alpha_part_182_0 : alphaPart 182 0 = 5776205377465453196471292 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_1 : alphaPart 182 1 = 6271079240777943264986096 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_2 : alphaPart 182 2 = 5127039097413305472367391 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_3 : alphaPart 182 3 = 5518951245165052272992545 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_4 : alphaPart 182 4 = 4156983486260990737296745 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_5 : alphaPart 182 5 = 6750430841522450109260121 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_6 : alphaPart 182 6 = 5909706177062176740760119 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_7 : alphaPart 182 7 = 5268214175982614726680591 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_8 : alphaPart 182 8 = 4379058749988989929322691 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_9 : alphaPart 182 9 = 5048787614495065734435769 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_10 : alphaPart 182 10 = 4378366913427660969076942 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_11 : alphaPart 182 11 = 5645301284783430604311830 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_12 : alphaPart 182 12 = 6653463882723238303962365 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_13 : alphaPart 182 13 = 4652407389796653332346298 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_14 : alphaPart 182 14 = 6384674424174867896272254 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_15 : alphaPart 182 15 = 5535640189193943179565564 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_16 : alphaPart 182 16 = 4189325843278562067719022 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_17 : alphaPart 182 17 = 6122573411502678111113041 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_18 : alphaPart 182 18 = 4186839986169492762402821 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_19 : alphaPart 182 19 = 4306922465609398078231239 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_20 : alphaPart 182 20 = 6347802035309168540582602 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_21 : alphaPart 182 21 = 6081205990876371120822230 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_22 : alphaPart 182 22 = 4013541474140577454368377 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_23 : alphaPart 182 23 = 6544621969110341763992613 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_24 : alphaPart 182 24 = 3741993147770068581742727 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_25 : alphaPart 182 25 = 5645630143536668252813117 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_26 : alphaPart 182 26 = 4850672845533123191944803 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_27 : alphaPart 182 27 = 5985394365780383907691969 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_28 : alphaPart 182 28 = 4769294692647127190256766 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_29 : alphaPart 182 29 = 5852623958441042112420825 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_30 : alphaPart 182 30 = 5202106384551033433087062 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_31 : alphaPart 182 31 = 4370493124469515481898738 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_32 : alphaPart 182 32 = 4391013813562142519669444 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_33 : alphaPart 182 33 = 6603849365806697819000072 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_34 : alphaPart 182 34 = 6584047970924084663118018 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_35 : alphaPart 182 35 = 6853529975954977309303280 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_36 : alphaPart 182 36 = 6761022246329893539191614 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_37 : alphaPart 182 37 = 4594071459544880858272013 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_38 : alphaPart 182 38 = 5653576850893648745495717 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_39 : alphaPart 182 39 = 5650215616420226447347153 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_40 : alphaPart 182 40 = 6290396765125686524258917 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_41 : alphaPart 182 41 = 4559684878678278422701147 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_42 : alphaPart 182 42 = 5792592495983724365932182 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_43 : alphaPart 182 43 = 5552950256659649456800803 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_44 : alphaPart 182 44 = 6489384764152627609815011 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_45 : alphaPart 182 45 = 6255544616152318051217105 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_46 : alphaPart 182 46 = 4755317155549497475224255 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_47 : alphaPart 182 47 = 4989444953434591229869542 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_48 : alphaPart 182 48 = 4751769580959072061907639 := by
  rw [alpha_special_eq_182]
  decide +kernel
theorem alpha_part_182_49 : alphaPart 182 49 = 4938117726950388464565900 := by
  rw [alpha_special_eq_182]
  decide +kernel

def alphaValues182 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5776205377465453196471292 else (if b < 2 then 6271079240777943264986096 else 5127039097413305472367391)) else (if b < 4 then 5518951245165052272992545 else (if b < 5 then 4156983486260990737296745 else 6750430841522450109260121))) else (if b < 9 then (if b < 7 then 5909706177062176740760119 else (if b < 8 then 5268214175982614726680591 else 4379058749988989929322691)) else (if b < 10 then 5048787614495065734435769 else (if b < 11 then 4378366913427660969076942 else 5645301284783430604311830)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6653463882723238303962365 else (if b < 14 then 4652407389796653332346298 else 6384674424174867896272254)) else (if b < 16 then 5535640189193943179565564 else (if b < 17 then 4189325843278562067719022 else 6122573411502678111113041))) else (if b < 21 then (if b < 19 then 4186839986169492762402821 else (if b < 20 then 4306922465609398078231239 else 6347802035309168540582602)) else (if b < 23 then (if b < 22 then 6081205990876371120822230 else 4013541474140577454368377) else (if b < 24 then 6544621969110341763992613 else 3741993147770068581742727))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5645630143536668252813117 else (if b < 27 then 4850672845533123191944803 else 5985394365780383907691969)) else (if b < 29 then 4769294692647127190256766 else (if b < 30 then 5852623958441042112420825 else 5202106384551033433087062))) else (if b < 34 then (if b < 32 then 4370493124469515481898738 else (if b < 33 then 4391013813562142519669444 else 6603849365806697819000072)) else (if b < 35 then 6584047970924084663118018 else (if b < 36 then 6853529975954977309303280 else 6761022246329893539191614)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4594071459544880858272013 else (if b < 39 then 5653576850893648745495717 else 5650215616420226447347153)) else (if b < 41 then 6290396765125686524258917 else (if b < 42 then 4559684878678278422701147 else 5792592495983724365932182))) else (if b < 46 then (if b < 44 then 5552950256659649456800803 else (if b < 45 then 6489384764152627609815011 else 6255544616152318051217105)) else (if b < 48 then (if b < 47 then 4755317155549497475224255 else 4989444953434591229869542) else (if b < 49 then 4751769580959072061907639 else 4938117726950388464565900))))))

theorem alpha_row_182 : alphaRow 182 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 182 380000000000000000000000000 alphaValues182
  · intro b
    fin_cases b
    · exact alpha_part_182_0
    · exact alpha_part_182_1
    · exact alpha_part_182_2
    · exact alpha_part_182_3
    · exact alpha_part_182_4
    · exact alpha_part_182_5
    · exact alpha_part_182_6
    · exact alpha_part_182_7
    · exact alpha_part_182_8
    · exact alpha_part_182_9
    · exact alpha_part_182_10
    · exact alpha_part_182_11
    · exact alpha_part_182_12
    · exact alpha_part_182_13
    · exact alpha_part_182_14
    · exact alpha_part_182_15
    · exact alpha_part_182_16
    · exact alpha_part_182_17
    · exact alpha_part_182_18
    · exact alpha_part_182_19
    · exact alpha_part_182_20
    · exact alpha_part_182_21
    · exact alpha_part_182_22
    · exact alpha_part_182_23
    · exact alpha_part_182_24
    · exact alpha_part_182_25
    · exact alpha_part_182_26
    · exact alpha_part_182_27
    · exact alpha_part_182_28
    · exact alpha_part_182_29
    · exact alpha_part_182_30
    · exact alpha_part_182_31
    · exact alpha_part_182_32
    · exact alpha_part_182_33
    · exact alpha_part_182_34
    · exact alpha_part_182_35
    · exact alpha_part_182_36
    · exact alpha_part_182_37
    · exact alpha_part_182_38
    · exact alpha_part_182_39
    · exact alpha_part_182_40
    · exact alpha_part_182_41
    · exact alpha_part_182_42
    · exact alpha_part_182_43
    · exact alpha_part_182_44
    · exact alpha_part_182_45
    · exact alpha_part_182_46
    · exact alpha_part_182_47
    · exact alpha_part_182_48
    · exact alpha_part_182_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
