module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized474 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r4 col / rDen col % 65536) + 1150942204261911926991886 * (r497 col / rDen col % 65536) + 1179696573121741015499221 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r14 col / rDen col % 65536) + 1464454042609885807368844 * (r507 col / rDen col % 65536) + 1135370118568407020675737 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r24 col / rDen col % 65536) + 1175357270682332133212488 * (r517 col / rDen col % 65536) + 1309532398224711627604504 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r34 col / rDen col % 65536) + 1175753235279380880069676 * (r527 col / rDen col % 65536) + 1087026273410522694756051 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r44 col / rDen col % 65536) + 1189569343931761138791527 * (r537 col / rDen col % 65536) + 1163627072057811657367364 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r54 col / rDen col % 65536) + 1174987931793887809163587 * (r547 col / rDen col % 65536) + 1251721668716847489500953 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r64 col / rDen col % 65536) + 1114079097483868605728692 * (r557 col / rDen col % 65536) + 1233371123092172022592792 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r74 col / rDen col % 65536) + 1212947200854271099669528 * (r567 col / rDen col % 65536) + 1208532939191364507363040 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r84 col / rDen col % 65536) + 1164592676367393516077087 * (r577 col / rDen col % 65536) + 1226716524927910612983090 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r94 col / rDen col % 65536) + 1294403541197388642514504 * (r587 col / rDen col % 65536) + 1072370615555159265902500 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r104 col / rDen col % 65536) + 1456975000734521705425696 * (r597 col / rDen col % 65536) + 1256484759547324964877896 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r114 col / rDen col % 65536) + 1211225366379632709264968 * (r607 col / rDen col % 65536) + 1178092618062696174813776 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r124 col / rDen col % 65536) + 1302091508968443752873740 * (r617 col / rDen col % 65536) + 1494371694754054696425435 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r134 col / rDen col % 65536) + 1279998806944851361112170 * (r627 col / rDen col % 65536) + 1277436853730184938093875 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r144 col / rDen col % 65536) + 1180260182663500750237426 * (r637 col / rDen col % 65536) + 1326929526528740735077426 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r154 col / rDen col % 65536) + 1140682386248801746967180 * (r647 col / rDen col % 65536) + 1154327679228510132253800 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r164 col / rDen col % 65536) + 1200190574115875242270816 * (r657 col / rDen col % 65536) + 1181456244046784630888524 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r174 col / rDen col % 65536) + 1137418718391933174125236 * (r667 col / rDen col % 65536) + 966163132224549094245016 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r184 col / rDen col % 65536) + 1196921316740431492148476 * (r677 col / rDen col % 65536) + 1228994896983980602455796 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r194 col / rDen col % 65536) + 1355578428977660188378276 * (r687 col / rDen col % 65536) + 1334215332250498845927276 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r204 col / rDen col % 65536) + 1232343716357619276334288 * (r697 col / rDen col % 65536) + 1224542314683817528733008 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r214 col / rDen col % 65536) + 1253673658052797459152346 * (r707 col / rDen col % 65536) + 1177571430674285753500494 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r224 col / rDen col % 65536) + 1242555824873025443715528 * (r717 col / rDen col % 65536) + 1192667172531359981220358 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r234 col / rDen col % 65536) + 1234959500158386625787583 * (r727 col / rDen col % 65536) + 1125383821972194183266321 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r244 col / rDen col % 65536) + 1224313109626815925275738 * (r737 col / rDen col % 65536) + 1267637506980300693283225 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r254 col / rDen col % 65536) + 1232020787675153630407411 * (r747 col / rDen col % 65536) + 1209837337065820727262373 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r264 col / rDen col % 65536) + 1150873391964695144795536 * (r757 col / rDen col % 65536) + 1180937328781682471061136 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r274 col / rDen col % 65536) + 988736414042927582684746 * (r767 col / rDen col % 65536) + 1131312862099090696298642 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r284 col / rDen col % 65536) + 1538333515824128088890896 * (r777 col / rDen col % 65536) + 1252811630770928802077296 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r294 col / rDen col % 65536) + 1213249716132463244985652 * (r787 col / rDen col % 65536) + 1203986816890457182688062 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r304 col / rDen col % 65536) + 1364728169639546717274036 * (r797 col / rDen col % 65536) + 1367453167364062585732952 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r314 col / rDen col % 65536) + 1157048566654935665345932 * (r807 col / rDen col % 65536) + 1287117789251157513316992 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r324 col / rDen col % 65536) + 1112954228127468788830296 * (r817 col / rDen col % 65536) + 1189196094097354647257786 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r334 col / rDen col % 65536) + 1162041597878182055245696 * (r827 col / rDen col % 65536) + 1043118719098601043260416 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r344 col / rDen col % 65536) + 1207260884234216570352160 * (r837 col / rDen col % 65536) + 1194406737249049065886624 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r354 col / rDen col % 65536) + 1112661843704353096754533 * (r847 col / rDen col % 65536) + 1240501057740313519591292 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r364 col / rDen col % 65536) + 1093972783286280518426101 * (r857 col / rDen col % 65536) + 1263348605614058749701245 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r374 col / rDen col % 65536) + 1182422475278378691978112 * (r867 col / rDen col % 65536) + 1167709188711010410273394 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r384 col / rDen col % 65536) + 1413570467594412347174859 * (r877 col / rDen col % 65536) + 1323976259122809245395166 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r394 col / rDen col % 65536) + 1029416753375425494591808 * (r887 col / rDen col % 65536) + 1299100497203221718825632 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r404 col / rDen col % 65536) + 1317584998607897800862746 * (r897 col / rDen col % 65536) + 1166177656203481721600218 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r414 col / rDen col % 65536) + 1207928051077928134205049 * (r907 col / rDen col % 65536) + 1223654793190321181190244 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r424 col / rDen col % 65536) + 1232596281983375480001836 * (r917 col / rDen col % 65536) + 1179697102206236425079810 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r434 col / rDen col % 65536) + 1272393095473560218312436 * (r927 col / rDen col % 65536) + 1288273876865069235276001 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r444 col / rDen col % 65536) + 1183560933570064406659423 * (r937 col / rDen col % 65536) + 1157204647792252704153916 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r454 col / rDen col % 65536) + 1366342482394666574467022 * (r947 col / rDen col % 65536) + 1084799812158740623474029 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r464 col / rDen col % 65536) + 1176217360725100487317198 * (r957 col / rDen col % 65536) + 1299600359195282453512606 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r474 col / rDen col % 65536) + 1335196087198023388881144 * (r967 col / rDen col % 65536) + 1165471842260021463424064 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r484 col / rDen col % 65536) + 1268517774851815734211648 * (r977 col / rDen col % 65536) + 1138091517220357687941328 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179388973263014817727810777 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_474 (col : Nat) : specialized474 col = jrNat 474 col := by
  rfl

def alphaSpecial474 (b : Nat) : Nat :=
  sumNat (fun j => (specialized474 (20*b+j) - if 474 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_474 (b : Nat) : alphaPart 474 b = alphaSpecial474 b := by
  unfold alphaPart alphaSpecial474
  simp only [specialized_correct_474]

theorem alpha_part_474_0 : alphaPart 474 0 = 4942148246310024716803580 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_1 : alphaPart 474 1 = 4793213496806509380571948 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_2 : alphaPart 474 2 = 5632374170102229058461452 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_3 : alphaPart 474 3 = 5808063772001325042532558 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_4 : alphaPart 474 4 = 5548392314508171881758627 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_5 : alphaPart 474 5 = 5518983298908524225244951 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_6 : alphaPart 474 6 = 4246147633237780266616032 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_7 : alphaPart 474 7 = 5211848189638268831784595 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_8 : alphaPart 474 8 = 4792009371610010493406746 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_9 : alphaPart 474 9 = 4832435093676138991905928 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_10 : alphaPart 474 10 = 4818598096024011600668671 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_11 : alphaPart 474 11 = 3920864582326700637003348 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_12 : alphaPart 474 12 = 6132071062610390975862305 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_13 : alphaPart 474 13 = 4283809727713855147908812 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_14 : alphaPart 474 14 = 4563589454905081724886695 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_15 : alphaPart 474 15 = 5285332822836896404592384 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_16 : alphaPart 474 16 = 4242954246247561578673318 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_17 : alphaPart 474 17 = 4435306778990916240451707 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_18 : alphaPart 474 18 = 6612234811072573352762415 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_19 : alphaPart 474 19 = 5340694635994132045206863 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_20 : alphaPart 474 20 = 5096363317082144070638210 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_21 : alphaPart 474 21 = 4911982355253702455562954 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_22 : alphaPart 474 22 = 4604769948720312712897076 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_23 : alphaPart 474 23 = 5188250895790629728888607 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_24 : alphaPart 474 24 = 5543376702513963579393857 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_25 : alphaPart 474 25 = 7260942865517697181795238 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_26 : alphaPart 474 26 = 6359244789702031765999203 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_27 : alphaPart 474 27 = 4409552459580152096457528 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_28 : alphaPart 474 28 = 3880759767758713383122271 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_29 : alphaPart 474 29 = 5345123429788282520901899 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_30 : alphaPart 474 30 = 5678539632748347825286839 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_31 : alphaPart 474 31 = 5314665333902657406310877 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_32 : alphaPart 474 32 = 4350917758330473748404315 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_33 : alphaPart 474 33 = 5605370573295304950191954 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_34 : alphaPart 474 34 = 5367888117023562100937318 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_35 : alphaPart 474 35 = 3914151162303858505605579 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_36 : alphaPart 474 36 = 4286587284189119922876962 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_37 : alphaPart 474 37 = 5910986682483386027190363 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_38 : alphaPart 474 38 = 4418595695636822656429639 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_39 : alphaPart 474 39 = 4661123030605694190672323 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_40 : alphaPart 474 40 = 5470158136909078581019075 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_41 : alphaPart 474 41 = 3991982072054487739523436 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_42 : alphaPart 474 42 = 5707329206705922032637111 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_43 : alphaPart 474 43 = 3258511022195975493669045 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_44 : alphaPart 474 44 = 4824598488668296960705783 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_45 : alphaPart 474 45 = 4307650705828536861950850 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_46 : alphaPart 474 46 = 5080101232400379646734134 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_47 : alphaPart 474 47 = 4415259739626941146159897 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_48 : alphaPart 474 48 = 6192229436188177410807771 := by
  rw [alpha_special_eq_474]
  decide +kernel
theorem alpha_part_474_49 : alphaPart 474 49 = 5051457776139238778044869 := by
  rw [alpha_special_eq_474]
  decide +kernel

def alphaValues474 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4942148246310024716803580 else (if b < 2 then 4793213496806509380571948 else 5632374170102229058461452)) else (if b < 4 then 5808063772001325042532558 else (if b < 5 then 5548392314508171881758627 else 5518983298908524225244951))) else (if b < 9 then (if b < 7 then 4246147633237780266616032 else (if b < 8 then 5211848189638268831784595 else 4792009371610010493406746)) else (if b < 10 then 4832435093676138991905928 else (if b < 11 then 4818598096024011600668671 else 3920864582326700637003348)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6132071062610390975862305 else (if b < 14 then 4283809727713855147908812 else 4563589454905081724886695)) else (if b < 16 then 5285332822836896404592384 else (if b < 17 then 4242954246247561578673318 else 4435306778990916240451707))) else (if b < 21 then (if b < 19 then 6612234811072573352762415 else (if b < 20 then 5340694635994132045206863 else 5096363317082144070638210)) else (if b < 23 then (if b < 22 then 4911982355253702455562954 else 4604769948720312712897076) else (if b < 24 then 5188250895790629728888607 else 5543376702513963579393857))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7260942865517697181795238 else (if b < 27 then 6359244789702031765999203 else 4409552459580152096457528)) else (if b < 29 then 3880759767758713383122271 else (if b < 30 then 5345123429788282520901899 else 5678539632748347825286839))) else (if b < 34 then (if b < 32 then 5314665333902657406310877 else (if b < 33 then 4350917758330473748404315 else 5605370573295304950191954)) else (if b < 35 then 5367888117023562100937318 else (if b < 36 then 3914151162303858505605579 else 4286587284189119922876962)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5910986682483386027190363 else (if b < 39 then 4418595695636822656429639 else 4661123030605694190672323)) else (if b < 41 then 5470158136909078581019075 else (if b < 42 then 3991982072054487739523436 else 5707329206705922032637111))) else (if b < 46 then (if b < 44 then 3258511022195975493669045 else (if b < 45 then 4824598488668296960705783 else 4307650705828536861950850)) else (if b < 48 then (if b < 47 then 5080101232400379646734134 else 4415259739626941146159897) else (if b < 49 then 6192229436188177410807771 else 5051457776139238778044869))))))

theorem alpha_row_474 : alphaRow 474 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 474 380000000000000000000000000 alphaValues474
  · intro b
    fin_cases b
    · exact alpha_part_474_0
    · exact alpha_part_474_1
    · exact alpha_part_474_2
    · exact alpha_part_474_3
    · exact alpha_part_474_4
    · exact alpha_part_474_5
    · exact alpha_part_474_6
    · exact alpha_part_474_7
    · exact alpha_part_474_8
    · exact alpha_part_474_9
    · exact alpha_part_474_10
    · exact alpha_part_474_11
    · exact alpha_part_474_12
    · exact alpha_part_474_13
    · exact alpha_part_474_14
    · exact alpha_part_474_15
    · exact alpha_part_474_16
    · exact alpha_part_474_17
    · exact alpha_part_474_18
    · exact alpha_part_474_19
    · exact alpha_part_474_20
    · exact alpha_part_474_21
    · exact alpha_part_474_22
    · exact alpha_part_474_23
    · exact alpha_part_474_24
    · exact alpha_part_474_25
    · exact alpha_part_474_26
    · exact alpha_part_474_27
    · exact alpha_part_474_28
    · exact alpha_part_474_29
    · exact alpha_part_474_30
    · exact alpha_part_474_31
    · exact alpha_part_474_32
    · exact alpha_part_474_33
    · exact alpha_part_474_34
    · exact alpha_part_474_35
    · exact alpha_part_474_36
    · exact alpha_part_474_37
    · exact alpha_part_474_38
    · exact alpha_part_474_39
    · exact alpha_part_474_40
    · exact alpha_part_474_41
    · exact alpha_part_474_42
    · exact alpha_part_474_43
    · exact alpha_part_474_44
    · exact alpha_part_474_45
    · exact alpha_part_474_46
    · exact alpha_part_474_47
    · exact alpha_part_474_48
    · exact alpha_part_474_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
