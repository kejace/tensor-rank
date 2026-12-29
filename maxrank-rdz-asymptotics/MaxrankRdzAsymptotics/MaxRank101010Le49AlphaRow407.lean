module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized407 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r4 col / rDen col % 65536) + 1255076245464801747794956 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r14 col / rDen col % 65536) + 1168111779656304456434122 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r24 col / rDen col % 65536) + 1254324488182978562477656 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r34 col / rDen col % 65536) + 1203300553789206090086676 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r44 col / rDen col % 65536) + 1236130818378186597828732 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r54 col / rDen col % 65536) + 1247204142285855771056692 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r64 col / rDen col % 65536) + 1310924529841711268215876 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r74 col / rDen col % 65536) + 1212589068418741185110131 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r84 col / rDen col % 65536) + 1219291068442039132194171 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r94 col / rDen col % 65536) + 1200540584829281437232254 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r104 col / rDen col % 65536) + 1294321720837540804149640 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r114 col / rDen col % 65536) + 1305942141490035045300980 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r124 col / rDen col % 65536) + 1321462019130791221258348 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r134 col / rDen col % 65536) + 1173434138152640651832394 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r144 col / rDen col % 65536) + 1059583046841591214447426 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r154 col / rDen col % 65536) + 1190470599476824194850514 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r164 col / rDen col % 65536) + 1192376274976601376412544 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r174 col / rDen col % 65536) + 1169137722325287532415386 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r184 col / rDen col % 65536) + 1252253357060964166519816 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r194 col / rDen col % 65536) + 1011513857324226402978576 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r204 col / rDen col % 65536) + 1220818576620901078235072 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r214 col / rDen col % 65536) + 1517648086540222434275864 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r224 col / rDen col % 65536) + 1204565306503179517767464 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r234 col / rDen col % 65536) + 1350390758276064252602563 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r244 col / rDen col % 65536) + 1270361504951891141868059 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r254 col / rDen col % 65536) + 1213946937396056001613129 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r264 col / rDen col % 65536) + 1188590155952530398601216 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r274 col / rDen col % 65536) + 1109032190195972166250435 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r284 col / rDen col % 65536) + 1191156127665126580466096 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r294 col / rDen col % 65536) + 1203878391216534218643228 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r304 col / rDen col % 65536) + 1126407808160480128428180 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r314 col / rDen col % 65536) + 1203863023694632138483192 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r324 col / rDen col % 65536) + 1179786413442746778157926 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r334 col / rDen col % 65536) + 1162049764945232073523456 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r344 col / rDen col % 65536) + 1208140904555069245082272 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r354 col / rDen col % 65536) + 1158537197864707364941200 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r364 col / rDen col % 65536) + 1416189963787026848958714 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r374 col / rDen col % 65536) + 1266641070320617806355285 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r384 col / rDen col % 65536) + 1040426987566760544822651 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r394 col / rDen col % 65536) + 1499540602604546181312400 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r404 col / rDen col % 65536) + 1173121879532308622282824 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r414 col / rDen col % 65536) + 1242168889525485633325251 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r424 col / rDen col % 65536) + 1334969025801341996549304 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r434 col / rDen col % 65536) + 1189283512912851652047071 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r444 col / rDen col % 65536) + 1239597745307417139659899 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r454 col / rDen col % 65536) + 1310421268653577058036541 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r464 col / rDen col % 65536) + 1274902720861213410279042 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r474 col / rDen col % 65536) + 1323571576004705710200464 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r484 col / rDen col % 65536) + 1283813973813019533076336 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 180394936671700932082935872 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_407 (col : Nat) : specialized407 col = jrNat 407 col := by
  rfl

def alphaSpecial407 (b : Nat) : Nat :=
  sumNat (fun j => (specialized407 (20*b+j) - if 407 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_407 (b : Nat) : alphaPart 407 b = alphaSpecial407 b := by
  unfold alphaPart alphaSpecial407
  simp only [specialized_correct_407]

theorem alpha_part_407_0 : alphaPart 407 0 = 6139910027378154638983257 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_1 : alphaPart 407 1 = 5608315557366385055648950 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_2 : alphaPart 407 2 = 5033389111416757608472790 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_3 : alphaPart 407 3 = 8065931905412988861703116 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_4 : alphaPart 407 4 = 4962378318377257266280551 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_5 : alphaPart 407 5 = 5391948546614327159835925 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_6 : alphaPart 407 6 = 5633521275701479369451621 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_7 : alphaPart 407 7 = 5896776303880160196619752 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_8 : alphaPart 407 8 = 6494648937850077659291474 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_9 : alphaPart 407 9 = 7895269139409844252038021 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_10 : alphaPart 407 10 = 4841986112386392398798115 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_11 : alphaPart 407 11 = 8423047477003544974334973 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_12 : alphaPart 407 12 = 6597719526723480507004131 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_13 : alphaPart 407 13 = 5078695912378479782178956 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_14 : alphaPart 407 14 = 5758291948133479316584708 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_15 : alphaPart 407 15 = 6228517561876164509382691 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_16 : alphaPart 407 16 = 4744264021130181488435855 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_17 : alphaPart 407 17 = 4445874248523354974854630 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_18 : alphaPart 407 18 = 5806846743086294904244758 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_19 : alphaPart 407 19 = 5593610385360863379958657 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_20 : alphaPart 407 20 = 5263453570232545863593304 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_21 : alphaPart 407 21 = 6422840371522652441944928 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_22 : alphaPart 407 22 = 6426363998242463922416946 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_23 : alphaPart 407 23 = 4886345467618203094593038 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_24 : alphaPart 407 24 = 6032622362110689796595345 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_25 : alphaPart 407 25 = 7228997431834222945346733 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_26 : alphaPart 407 26 = 6128924046631299498790364 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_27 : alphaPart 407 27 = 6852598022495045303641132 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_28 : alphaPart 407 28 = 5687377931940241734836908 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_29 : alphaPart 407 29 = 6020554152618687145585553 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_30 : alphaPart 407 30 = 5957657740557953003304930 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_31 : alphaPart 407 31 = 4096663033824841572187958 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_32 : alphaPart 407 32 = 5870452649445583859793146 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_33 : alphaPart 407 33 = 7396337448598650883936938 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_34 : alphaPart 407 34 = 6126437912946517038258918 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_35 : alphaPart 407 35 = 6841724860743227798343259 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_36 : alphaPart 407 36 = 4302016773791615698234309 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_37 : alphaPart 407 37 = 6173547643377171962919566 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_38 : alphaPart 407 38 = 5120799694964642102760810 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_39 : alphaPart 407 39 = 5023212555106694206686531 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_40 : alphaPart 407 40 = 8127201652930379175408842 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_41 : alphaPart 407 41 = 5494368096607237773000141 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_42 : alphaPart 407 42 = 5949114040258443646222467 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_43 : alphaPart 407 43 = 6071903650554972383764066 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_44 : alphaPart 407 44 = 5575710513898308117889668 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_45 : alphaPart 407 45 = 4138627101295355764915046 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_46 : alphaPart 407 46 = 7791003496856511540312556 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_47 : alphaPart 407 47 = 4777639318429163914205477 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_48 : alphaPart 407 48 = 5158824632017303794190609 := by
  rw [alpha_special_eq_407]
  decide +kernel
theorem alpha_part_407_49 : alphaPart 407 49 = 6435500678912771540648259 := by
  rw [alpha_special_eq_407]
  decide +kernel

def alphaValues407 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6139910027378154638983257 else (if b < 2 then 5608315557366385055648950 else 5033389111416757608472790)) else (if b < 4 then 8065931905412988861703116 else (if b < 5 then 4962378318377257266280551 else 5391948546614327159835925))) else (if b < 9 then (if b < 7 then 5633521275701479369451621 else (if b < 8 then 5896776303880160196619752 else 6494648937850077659291474)) else (if b < 10 then 7895269139409844252038021 else (if b < 11 then 4841986112386392398798115 else 8423047477003544974334973)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6597719526723480507004131 else (if b < 14 then 5078695912378479782178956 else 5758291948133479316584708)) else (if b < 16 then 6228517561876164509382691 else (if b < 17 then 4744264021130181488435855 else 4445874248523354974854630))) else (if b < 21 then (if b < 19 then 5806846743086294904244758 else (if b < 20 then 5593610385360863379958657 else 5263453570232545863593304)) else (if b < 23 then (if b < 22 then 6422840371522652441944928 else 6426363998242463922416946) else (if b < 24 then 4886345467618203094593038 else 6032622362110689796595345))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7228997431834222945346733 else (if b < 27 then 6128924046631299498790364 else 6852598022495045303641132)) else (if b < 29 then 5687377931940241734836908 else (if b < 30 then 6020554152618687145585553 else 5957657740557953003304930))) else (if b < 34 then (if b < 32 then 4096663033824841572187958 else (if b < 33 then 5870452649445583859793146 else 7396337448598650883936938)) else (if b < 35 then 6126437912946517038258918 else (if b < 36 then 6841724860743227798343259 else 4302016773791615698234309)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6173547643377171962919566 else (if b < 39 then 5120799694964642102760810 else 5023212555106694206686531)) else (if b < 41 then 8127201652930379175408842 else (if b < 42 then 5494368096607237773000141 else 5949114040258443646222467))) else (if b < 46 then (if b < 44 then 6071903650554972383764066 else (if b < 45 then 5575710513898308117889668 else 4138627101295355764915046)) else (if b < 48 then (if b < 47 then 7791003496856511540312556 else 4777639318429163914205477) else (if b < 49 then 5158824632017303794190609 else 6435500678912771540648259))))))

theorem alpha_row_407 : alphaRow 407 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 407 380000000000000000000000000 alphaValues407
  · intro b
    fin_cases b
    · exact alpha_part_407_0
    · exact alpha_part_407_1
    · exact alpha_part_407_2
    · exact alpha_part_407_3
    · exact alpha_part_407_4
    · exact alpha_part_407_5
    · exact alpha_part_407_6
    · exact alpha_part_407_7
    · exact alpha_part_407_8
    · exact alpha_part_407_9
    · exact alpha_part_407_10
    · exact alpha_part_407_11
    · exact alpha_part_407_12
    · exact alpha_part_407_13
    · exact alpha_part_407_14
    · exact alpha_part_407_15
    · exact alpha_part_407_16
    · exact alpha_part_407_17
    · exact alpha_part_407_18
    · exact alpha_part_407_19
    · exact alpha_part_407_20
    · exact alpha_part_407_21
    · exact alpha_part_407_22
    · exact alpha_part_407_23
    · exact alpha_part_407_24
    · exact alpha_part_407_25
    · exact alpha_part_407_26
    · exact alpha_part_407_27
    · exact alpha_part_407_28
    · exact alpha_part_407_29
    · exact alpha_part_407_30
    · exact alpha_part_407_31
    · exact alpha_part_407_32
    · exact alpha_part_407_33
    · exact alpha_part_407_34
    · exact alpha_part_407_35
    · exact alpha_part_407_36
    · exact alpha_part_407_37
    · exact alpha_part_407_38
    · exact alpha_part_407_39
    · exact alpha_part_407_40
    · exact alpha_part_407_41
    · exact alpha_part_407_42
    · exact alpha_part_407_43
    · exact alpha_part_407_44
    · exact alpha_part_407_45
    · exact alpha_part_407_46
    · exact alpha_part_407_47
    · exact alpha_part_407_48
    · exact alpha_part_407_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
