module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized879 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r8 col / rDen col % 65536) + 1230638604621703439837254 * (r497 col / rDen col % 65536) + 1219992191377619715521590 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r18 col / rDen col % 65536) + 1044709449520634864129926 * (r507 col / rDen col % 65536) + 1132773772683294061784551 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r28 col / rDen col % 65536) + 1150578951231591663867416 * (r517 col / rDen col % 65536) + 1526239874032644404730328 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r38 col / rDen col % 65536) + 1068622205137379048062422 * (r527 col / rDen col % 65536) + 1328142764268844202389082 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r48 col / rDen col % 65536) + 1150470064270728793158079 * (r537 col / rDen col % 65536) + 1319321375085340442489044 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r58 col / rDen col % 65536) + 1051826722762927783240858 * (r547 col / rDen col % 65536) + 1139754449653020958926338 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r68 col / rDen col % 65536) + 1176297688861862679589026 * (r557 col / rDen col % 65536) + 1257145915116117056426526 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r78 col / rDen col % 65536) + 1247115222903149863907062 * (r567 col / rDen col % 65536) + 1199461881174064954755520 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r88 col / rDen col % 65536) + 1269313526305254699482616 * (r577 col / rDen col % 65536) + 1188775699390109316404286 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r98 col / rDen col % 65536) + 1189530267725028841253006 * (r587 col / rDen col % 65536) + 1265895993934612397983758 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r108 col / rDen col % 65536) + 1210298874017021945180264 * (r597 col / rDen col % 65536) + 1212236853276076209600596 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r118 col / rDen col % 65536) + 1218701075078807090030466 * (r607 col / rDen col % 65536) + 1191532954053959888452376 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r128 col / rDen col % 65536) + 1273519559750374769498756 * (r617 col / rDen col % 65536) + 1004308850578830877696866 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r138 col / rDen col % 65536) + 1224031980880429904471440 * (r627 col / rDen col % 65536) + 1170062733938310875902288 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r148 col / rDen col % 65536) + 1249823052673596024114901 * (r637 col / rDen col % 65536) + 1153935533695335857686609 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r158 col / rDen col % 65536) + 1189899750217737421880736 * (r647 col / rDen col % 65536) + 1099607640394686512837016 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r168 col / rDen col % 65536) + 1319659191277934650402158 * (r657 col / rDen col % 65536) + 1328249160621591738277339 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r178 col / rDen col % 65536) + 1176163843528748545028944 * (r667 col / rDen col % 65536) + 1395559264323499549908052 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r188 col / rDen col % 65536) + 1213372258532463705536506 * (r677 col / rDen col % 65536) + 1135695359813951844399358 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r198 col / rDen col % 65536) + 1269465963567862494416224 * (r687 col / rDen col % 65536) + 1234876566692687649435084 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r208 col / rDen col % 65536) + 1202692411618302520655035 * (r697 col / rDen col % 65536) + 1188724512799346757890689 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r218 col / rDen col % 65536) + 1195840998635552518331441 * (r707 col / rDen col % 65536) + 1205308080028829499424361 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r228 col / rDen col % 65536) + 1149718057569423613839748 * (r717 col / rDen col % 65536) + 1178125414396283521586290 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r238 col / rDen col % 65536) + 1128865091702412850381948 * (r727 col / rDen col % 65536) + 1273540512861735000146986 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r248 col / rDen col % 65536) + 1127683333202708049260062 * (r737 col / rDen col % 65536) + 1121460483202038918612958 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r258 col / rDen col % 65536) + 1217455591527320218887066 * (r747 col / rDen col % 65536) + 1210747708199556001697971 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r268 col / rDen col % 65536) + 1201158033354076576612006 * (r757 col / rDen col % 65536) + 1204205068500675323692606 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r278 col / rDen col % 65536) + 1549727373943823076586244 * (r767 col / rDen col % 65536) + 1026922582486739896814792 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r288 col / rDen col % 65536) + 1244568366469061742405553 * (r777 col / rDen col % 65536) + 1232321122348191282588853 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r298 col / rDen col % 65536) + 1201637417527880334150580 * (r787 col / rDen col % 65536) + 1182978839127822321777994 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r308 col / rDen col % 65536) + 1183225986058500345843273 * (r797 col / rDen col % 65536) + 1195135816010973645829524 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r318 col / rDen col % 65536) + 1082280682955661318428212 * (r807 col / rDen col % 65536) + 1136359093360609223281504 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r328 col / rDen col % 65536) + 1250952882260676683446816 * (r817 col / rDen col % 65536) + 1190355033886704605114736 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r338 col / rDen col % 65536) + 1116696050929049620147735 * (r827 col / rDen col % 65536) + 1332821736050625374007928 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r348 col / rDen col % 65536) + 1321121813967299992052299 * (r837 col / rDen col % 65536) + 1310199988374513518644009 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r358 col / rDen col % 65536) + 1575295333386544369015468 * (r847 col / rDen col % 65536) + 1324277192246372640378168 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r368 col / rDen col % 65536) + 1237235863075489522038192 * (r857 col / rDen col % 65536) + 1225582351734886001100825 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r378 col / rDen col % 65536) + 1211877993881555777938690 * (r867 col / rDen col % 65536) + 1291098629682647915597458 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r388 col / rDen col % 65536) + 1037200927274785530651604 * (r877 col / rDen col % 65536) + 1154293915963341883525996 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r398 col / rDen col % 65536) + 1335934202907821065201644 * (r887 col / rDen col % 65536) + 1178023812263533744321522 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r408 col / rDen col % 65536) + 1234207015200260008265416 * (r897 col / rDen col % 65536) + 1112619112599166446394996 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r418 col / rDen col % 65536) + 1115497652715039960906467 * (r907 col / rDen col % 65536) + 1190673394181680953934324 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r428 col / rDen col % 65536) + 1202552568161191947024301 * (r917 col / rDen col % 65536) + 1190949644508102578197861 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r438 col / rDen col % 65536) + 1280166214872502152759976 * (r927 col / rDen col % 65536) + 1490024245385511419075176 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r448 col / rDen col % 65536) + 1127971943930756673227488 * (r937 col / rDen col % 65536) + 1332292985138776939260556 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r458 col / rDen col % 65536) + 1179451315714160086953222 * (r947 col / rDen col % 65536) + 1240570337274635040786305 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r468 col / rDen col % 65536) + 1199142058874600390859840 * (r957 col / rDen col % 65536) + 1178269277565726375112696 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r478 col / rDen col % 65536) + 1291030760310178742224151 * (r967 col / rDen col % 65536) + 1266239784239947604320520 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r488 col / rDen col % 65536) + 1213161762810551198210254 * (r977 col / rDen col % 65536) + 1155180259701832292613794 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178347834456741289190474394 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_879 (col : Nat) : specialized879 col = jrNat 879 col := by
  rfl

def alphaSpecial879 (b : Nat) : Nat :=
  sumNat (fun j => (specialized879 (20*b+j) - if 879 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_879 (b : Nat) : alphaPart 879 b = alphaSpecial879 b := by
  unfold alphaPart alphaSpecial879
  simp only [specialized_correct_879]

theorem alpha_part_879_0 : alphaPart 879 0 = 7046559326124615736256578 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_1 : alphaPart 879 1 = 5983317329694018962478202 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_2 : alphaPart 879 2 = 6436912960924279651933315 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_3 : alphaPart 879 3 = 4960662640049788735389131 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_4 : alphaPart 879 4 = 5281945307374900505064547 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_5 : alphaPart 879 5 = 5447467288914256782455921 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_6 : alphaPart 879 6 = 5217844891783813201284765 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_7 : alphaPart 879 7 = 6074257330031492312901992 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_8 : alphaPart 879 8 = 6431452353544406846349179 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_9 : alphaPart 879 9 = 2824676306258687814850365 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_10 : alphaPart 879 10 = 5126661785785292101281149 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_11 : alphaPart 879 11 = 4779171648006597385958277 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_12 : alphaPart 879 12 = 3659962150648277976415595 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_13 : alphaPart 879 13 = 7005252964634963685433436 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_14 : alphaPart 879 14 = 5778478741139521223778815 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_15 : alphaPart 879 15 = 6071399328342750990769714 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_16 : alphaPart 879 16 = 6604062409111885332457788 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_17 : alphaPart 879 17 = 6311983446238318228724581 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_18 : alphaPart 879 18 = 5266345778459634172205440 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_19 : alphaPart 879 19 = 6782764231617337715824120 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_20 : alphaPart 879 20 = 5357347137757491386778323 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_21 : alphaPart 879 21 = 6832677497204642170039202 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_22 : alphaPart 879 22 = 5346945836618247704069951 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_23 : alphaPart 879 23 = 5591759876521415727237966 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_24 : alphaPart 879 24 = 4580539193246140938884770 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_25 : alphaPart 879 25 = 5764798732254829498924232 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_26 : alphaPart 879 26 = 5239139406490283258144824 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_27 : alphaPart 879 27 = 5877406262435250064719542 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_28 : alphaPart 879 28 = 6633632138267743577883933 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_29 : alphaPart 879 29 = 5190852334004468815303465 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_30 : alphaPart 879 30 = 5272960726189914070609563 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_31 : alphaPart 879 31 = 6133228945435741428150569 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_32 : alphaPart 879 32 = 4385617207634521688424857 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_33 : alphaPart 879 33 = 6592815391261786202951682 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_34 : alphaPart 879 34 = 7260506842280278569269279 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_35 : alphaPart 879 35 = 5240803057350528319810729 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_36 : alphaPart 879 36 = 5034839857025316945632783 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_37 : alphaPart 879 37 = 5807600247223503685102942 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_38 : alphaPart 879 38 = 6449169475520656269083637 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_39 : alphaPart 879 39 = 6534456368834696901615946 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_40 : alphaPart 879 40 = 5866350563217719138220513 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_41 : alphaPart 879 41 = 5245359976742080061696264 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_42 : alphaPart 879 42 = 7299410855397167427421354 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_43 : alphaPart 879 43 = 7104053149866381839936186 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_44 : alphaPart 879 44 = 6148006881947879452495113 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_45 : alphaPart 879 45 = 8404767741749171911812442 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_46 : alphaPart 879 46 = 7742511904545111231961092 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_47 : alphaPart 879 47 = 5673045120710656143089703 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_48 : alphaPart 879 48 = 5618788689658706617475824 := by
  rw [alpha_special_eq_879]
  decide +kernel
theorem alpha_part_879_49 : alphaPart 879 49 = 7104694042078561487931712 := by
  rw [alpha_special_eq_879]
  decide +kernel

def alphaValues879 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7046559326124615736256578 else (if b < 2 then 5983317329694018962478202 else 6436912960924279651933315)) else (if b < 4 then 4960662640049788735389131 else (if b < 5 then 5281945307374900505064547 else 5447467288914256782455921))) else (if b < 9 then (if b < 7 then 5217844891783813201284765 else (if b < 8 then 6074257330031492312901992 else 6431452353544406846349179)) else (if b < 10 then 2824676306258687814850365 else (if b < 11 then 5126661785785292101281149 else 4779171648006597385958277)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3659962150648277976415595 else (if b < 14 then 7005252964634963685433436 else 5778478741139521223778815)) else (if b < 16 then 6071399328342750990769714 else (if b < 17 then 6604062409111885332457788 else 6311983446238318228724581))) else (if b < 21 then (if b < 19 then 5266345778459634172205440 else (if b < 20 then 6782764231617337715824120 else 5357347137757491386778323)) else (if b < 23 then (if b < 22 then 6832677497204642170039202 else 5346945836618247704069951) else (if b < 24 then 5591759876521415727237966 else 4580539193246140938884770))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5764798732254829498924232 else (if b < 27 then 5239139406490283258144824 else 5877406262435250064719542)) else (if b < 29 then 6633632138267743577883933 else (if b < 30 then 5190852334004468815303465 else 5272960726189914070609563))) else (if b < 34 then (if b < 32 then 6133228945435741428150569 else (if b < 33 then 4385617207634521688424857 else 6592815391261786202951682)) else (if b < 35 then 7260506842280278569269279 else (if b < 36 then 5240803057350528319810729 else 5034839857025316945632783)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5807600247223503685102942 else (if b < 39 then 6449169475520656269083637 else 6534456368834696901615946)) else (if b < 41 then 5866350563217719138220513 else (if b < 42 then 5245359976742080061696264 else 7299410855397167427421354))) else (if b < 46 then (if b < 44 then 7104053149866381839936186 else (if b < 45 then 6148006881947879452495113 else 8404767741749171911812442)) else (if b < 48 then (if b < 47 then 7742511904545111231961092 else 5673045120710656143089703) else (if b < 49 then 5618788689658706617475824 else 7104694042078561487931712))))))

theorem alpha_row_879 : alphaRow 879 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 879 380000000000000000000000000 alphaValues879
  · intro b
    fin_cases b
    · exact alpha_part_879_0
    · exact alpha_part_879_1
    · exact alpha_part_879_2
    · exact alpha_part_879_3
    · exact alpha_part_879_4
    · exact alpha_part_879_5
    · exact alpha_part_879_6
    · exact alpha_part_879_7
    · exact alpha_part_879_8
    · exact alpha_part_879_9
    · exact alpha_part_879_10
    · exact alpha_part_879_11
    · exact alpha_part_879_12
    · exact alpha_part_879_13
    · exact alpha_part_879_14
    · exact alpha_part_879_15
    · exact alpha_part_879_16
    · exact alpha_part_879_17
    · exact alpha_part_879_18
    · exact alpha_part_879_19
    · exact alpha_part_879_20
    · exact alpha_part_879_21
    · exact alpha_part_879_22
    · exact alpha_part_879_23
    · exact alpha_part_879_24
    · exact alpha_part_879_25
    · exact alpha_part_879_26
    · exact alpha_part_879_27
    · exact alpha_part_879_28
    · exact alpha_part_879_29
    · exact alpha_part_879_30
    · exact alpha_part_879_31
    · exact alpha_part_879_32
    · exact alpha_part_879_33
    · exact alpha_part_879_34
    · exact alpha_part_879_35
    · exact alpha_part_879_36
    · exact alpha_part_879_37
    · exact alpha_part_879_38
    · exact alpha_part_879_39
    · exact alpha_part_879_40
    · exact alpha_part_879_41
    · exact alpha_part_879_42
    · exact alpha_part_879_43
    · exact alpha_part_879_44
    · exact alpha_part_879_45
    · exact alpha_part_879_46
    · exact alpha_part_879_47
    · exact alpha_part_879_48
    · exact alpha_part_879_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
