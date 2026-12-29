module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized479 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r4 col / rDen col % 65536) + 1151576549355940997784141 * (r497 col / rDen col % 65536) + 1179696573121741015499221 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r14 col / rDen col % 65536) + 1050308281251923348589946 * (r507 col / rDen col % 65536) + 1135370118568407020675737 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r24 col / rDen col % 65536) + 1190426548249556827112536 * (r517 col / rDen col % 65536) + 1309532398224711627604504 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r34 col / rDen col % 65536) + 1352386524677816715457301 * (r527 col / rDen col % 65536) + 1087026273410522694756051 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r44 col / rDen col % 65536) + 1232912043455578605217299 * (r537 col / rDen col % 65536) + 1163627072057811657367364 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r54 col / rDen col % 65536) + 1306121946374757328938373 * (r547 col / rDen col % 65536) + 1251721668716847489500953 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r64 col / rDen col % 65536) + 1192384903428934050658792 * (r557 col / rDen col % 65536) + 1233371123092172022592792 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r74 col / rDen col % 65536) + 1210511192239614739221067 * (r567 col / rDen col % 65536) + 1208532939191364507363040 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r84 col / rDen col % 65536) + 1155609021386771841855432 * (r577 col / rDen col % 65536) + 1226716524927910612983090 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r94 col / rDen col % 65536) + 1255416173167951260995236 * (r587 col / rDen col % 65536) + 1072370615555159265902500 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r104 col / rDen col % 65536) + 1228648063036093670291984 * (r597 col / rDen col % 65536) + 1256484759547324964877896 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r114 col / rDen col % 65536) + 1226254903249369459477596 * (r607 col / rDen col % 65536) + 1178092618062696174813776 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r124 col / rDen col % 65536) + 1118815909530139775997014 * (r617 col / rDen col % 65536) + 1494371694754054696425435 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r134 col / rDen col % 65536) + 1182295439864134644955279 * (r627 col / rDen col % 65536) + 1277436853730184938093875 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r144 col / rDen col % 65536) + 1121164408252422935362426 * (r637 col / rDen col % 65536) + 1326929526528740735077426 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r154 col / rDen col % 65536) + 1199423392705033926928992 * (r647 col / rDen col % 65536) + 1154327679228510132253800 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r164 col / rDen col % 65536) + 1183433751632641515760248 * (r657 col / rDen col % 65536) + 1181456244046784630888524 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r174 col / rDen col % 65536) + 1251540825575776220915296 * (r667 col / rDen col % 65536) + 966163132224549094245016 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r184 col / rDen col % 65536) + 1207707256643660486816476 * (r677 col / rDen col % 65536) + 1228994896983980602455796 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r194 col / rDen col % 65536) + 1501212014998160149127776 * (r687 col / rDen col % 65536) + 1334215332250498845927276 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r204 col / rDen col % 65536) + 1213744517044898047607152 * (r697 col / rDen col % 65536) + 1224542314683817528733008 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r214 col / rDen col % 65536) + 1095521701804958741731518 * (r707 col / rDen col % 65536) + 1177571430674285753500494 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r224 col / rDen col % 65536) + 1177671746791268997887212 * (r717 col / rDen col % 65536) + 1192667172531359981220358 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r234 col / rDen col % 65536) + 1312438392473490327558950 * (r727 col / rDen col % 65536) + 1125383821972194183266321 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r244 col / rDen col % 65536) + 1263460377631145595647353 * (r737 col / rDen col % 65536) + 1267637506980300693283225 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r254 col / rDen col % 65536) + 1213193389002476075149750 * (r747 col / rDen col % 65536) + 1209837337065820727262373 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r264 col / rDen col % 65536) + 1162872001207821489817936 * (r757 col / rDen col % 65536) + 1180937328781682471061136 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r274 col / rDen col % 65536) + 1354256292713824633789169 * (r767 col / rDen col % 65536) + 1131312862099090696298642 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r284 col / rDen col % 65536) + 1275785483633391270629296 * (r777 col / rDen col % 65536) + 1252811630770928802077296 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r294 col / rDen col % 65536) + 1207538473685124321003484 * (r787 col / rDen col % 65536) + 1203986816890457182688062 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r304 col / rDen col % 65536) + 1504366384269376707854990 * (r797 col / rDen col % 65536) + 1367453167364062585732952 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r314 col / rDen col % 65536) + 1345388261720503066629168 * (r807 col / rDen col % 65536) + 1287117789251157513316992 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r324 col / rDen col % 65536) + 1253575648784592155473516 * (r817 col / rDen col % 65536) + 1189196094097354647257786 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r334 col / rDen col % 65536) + 1332354831376448127216256 * (r827 col / rDen col % 65536) + 1043118719098601043260416 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r344 col / rDen col % 65536) + 1192840939303670316784864 * (r837 col / rDen col % 65536) + 1194406737249049065886624 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r354 col / rDen col % 65536) + 1309212486131122502887942 * (r847 col / rDen col % 65536) + 1240501057740313519591292 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r364 col / rDen col % 65536) + 1301424751912260233743472 * (r857 col / rDen col % 65536) + 1263348605614058749701245 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r374 col / rDen col % 65536) + 1207445053932862233928162 * (r867 col / rDen col % 65536) + 1167709188711010410273394 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r384 col / rDen col % 65536) + 1570564770808825420435522 * (r877 col / rDen col % 65536) + 1323976259122809245395166 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r394 col / rDen col % 65536) + 838304588301448067929024 * (r887 col / rDen col % 65536) + 1299100497203221718825632 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r404 col / rDen col % 65536) + 1220147516561968558413220 * (r897 col / rDen col % 65536) + 1166177656203481721600218 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r414 col / rDen col % 65536) + 1284318594484172502065607 * (r907 col / rDen col % 65536) + 1223654793190321181190244 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r424 col / rDen col % 65536) + 1198563105377521424473426 * (r917 col / rDen col % 65536) + 1179697102206236425079810 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r434 col / rDen col % 65536) + 1229035455397766424581641 * (r927 col / rDen col % 65536) + 1288273876865069235276001 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r444 col / rDen col % 65536) + 1242865395806912762989152 * (r937 col / rDen col % 65536) + 1157204647792252704153916 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r454 col / rDen col % 65536) + 1324539921564810834374798 * (r947 col / rDen col % 65536) + 1084799812158740623474029 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r464 col / rDen col % 65536) + 1237863786559962864871952 * (r957 col / rDen col % 65536) + 1299600359195282453512606 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r474 col / rDen col % 65536) + 1146675960317515547128376 * (r967 col / rDen col % 65536) + 1165471842260021463424064 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r484 col / rDen col % 65536) + 1214508607881264296686768 * (r977 col / rDen col % 65536) + 1138091517220357687941328 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179047230305588453630085186 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_479 (col : Nat) : specialized479 col = jrNat 479 col := by
  rfl

def alphaSpecial479 (b : Nat) : Nat :=
  sumNat (fun j => (specialized479 (20*b+j) - if 479 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_479 (b : Nat) : alphaPart 479 b = alphaSpecial479 b := by
  unfold alphaPart alphaSpecial479
  simp only [specialized_correct_479]

theorem alpha_part_479_0 : alphaPart 479 0 = 6000272841790812997543337 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_1 : alphaPart 479 1 = 5846706279639706008457677 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_2 : alphaPart 479 2 = 5215793345375065302454807 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_3 : alphaPart 479 3 = 6655486748803269516366286 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_4 : alphaPart 479 4 = 6329450673191362059056371 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_5 : alphaPart 479 5 = 4865196727017427438244611 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_6 : alphaPart 479 6 = 6965372504215698763611190 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_7 : alphaPart 479 7 = 7059298855593323244869733 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_8 : alphaPart 479 8 = 6125773572907528783108131 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_9 : alphaPart 479 9 = 5155191650078899134297441 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_10 : alphaPart 479 10 = 6192623729713330838067704 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_11 : alphaPart 479 11 = 5495683942714699652947183 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_12 : alphaPart 479 12 = 7212365801346463526772402 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_13 : alphaPart 479 13 = 5436288350696753417046869 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_14 : alphaPart 479 14 = 3982156569841006757542165 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_15 : alphaPart 479 15 = 4990858007915399892670572 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_16 : alphaPart 479 16 = 6516796630146364885038870 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_17 : alphaPart 479 17 = 5665023295718979476890835 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_18 : alphaPart 479 18 = 6554542209528276483180015 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_19 : alphaPart 479 19 = 6483185335689194107448523 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_20 : alphaPart 479 20 = 4848599226498036538550275 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_21 : alphaPart 479 21 = 5945672945737093427654981 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_22 : alphaPart 479 22 = 4218947015280554808004731 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_23 : alphaPart 479 23 = 5489891528613428881959004 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_24 : alphaPart 479 24 = 3786595306205701409954430 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_25 : alphaPart 479 25 = 6562301447803255268810354 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_26 : alphaPart 479 26 = 6184731126166177057804301 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_27 : alphaPart 479 27 = 5818235598776895345587291 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_28 : alphaPart 479 28 = 5675369260940832998147511 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_29 : alphaPart 479 29 = 6122602608219627148585563 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_30 : alphaPart 479 30 = 5087803843304890249256151 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_31 : alphaPart 479 31 = 7622980719953836523689314 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_32 : alphaPart 479 32 = 6100088926825097554947211 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_33 : alphaPart 479 33 = 6792157844623355954159020 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_34 : alphaPart 479 34 = 5082833458975478324056925 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_35 : alphaPart 479 35 = 6355213550937580601421447 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_36 : alphaPart 479 36 = 5896248918220215729126413 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_37 : alphaPart 479 37 = 5957082172937132953525339 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_38 : alphaPart 479 38 = 6621013127963952264083713 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_39 : alphaPart 479 39 = 5947907579877128450338992 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_40 : alphaPart 479 40 = 7895416483125880672530524 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_41 : alphaPart 479 41 = 6267381363204561199431948 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_42 : alphaPart 479 42 = 5030648296499293853558729 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_43 : alphaPart 479 43 = 5803004538502187497918557 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_44 : alphaPart 479 44 = 6658886932673501770225242 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_45 : alphaPart 479 45 = 5397482850966089042225051 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_46 : alphaPart 479 46 = 7222961889703587274869916 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_47 : alphaPart 479 47 = 6337119542134861075037118 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_48 : alphaPart 479 48 = 6955478848485836306080311 := by
  rw [alpha_special_eq_479]
  decide +kernel
theorem alpha_part_479_49 : alphaPart 479 49 = 5687158497985613545859163 := by
  rw [alpha_special_eq_479]
  decide +kernel

def alphaValues479 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6000272841790812997543337 else (if b < 2 then 5846706279639706008457677 else 5215793345375065302454807)) else (if b < 4 then 6655486748803269516366286 else (if b < 5 then 6329450673191362059056371 else 4865196727017427438244611))) else (if b < 9 then (if b < 7 then 6965372504215698763611190 else (if b < 8 then 7059298855593323244869733 else 6125773572907528783108131)) else (if b < 10 then 5155191650078899134297441 else (if b < 11 then 6192623729713330838067704 else 5495683942714699652947183)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7212365801346463526772402 else (if b < 14 then 5436288350696753417046869 else 3982156569841006757542165)) else (if b < 16 then 4990858007915399892670572 else (if b < 17 then 6516796630146364885038870 else 5665023295718979476890835))) else (if b < 21 then (if b < 19 then 6554542209528276483180015 else (if b < 20 then 6483185335689194107448523 else 4848599226498036538550275)) else (if b < 23 then (if b < 22 then 5945672945737093427654981 else 4218947015280554808004731) else (if b < 24 then 5489891528613428881959004 else 3786595306205701409954430))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6562301447803255268810354 else (if b < 27 then 6184731126166177057804301 else 5818235598776895345587291)) else (if b < 29 then 5675369260940832998147511 else (if b < 30 then 6122602608219627148585563 else 5087803843304890249256151))) else (if b < 34 then (if b < 32 then 7622980719953836523689314 else (if b < 33 then 6100088926825097554947211 else 6792157844623355954159020)) else (if b < 35 then 5082833458975478324056925 else (if b < 36 then 6355213550937580601421447 else 5896248918220215729126413)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5957082172937132953525339 else (if b < 39 then 6621013127963952264083713 else 5947907579877128450338992)) else (if b < 41 then 7895416483125880672530524 else (if b < 42 then 6267381363204561199431948 else 5030648296499293853558729))) else (if b < 46 then (if b < 44 then 5803004538502187497918557 else (if b < 45 then 6658886932673501770225242 else 5397482850966089042225051)) else (if b < 48 then (if b < 47 then 7222961889703587274869916 else 6337119542134861075037118) else (if b < 49 then 6955478848485836306080311 else 5687158497985613545859163))))))

theorem alpha_row_479 : alphaRow 479 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 479 380000000000000000000000000 alphaValues479
  · intro b
    fin_cases b
    · exact alpha_part_479_0
    · exact alpha_part_479_1
    · exact alpha_part_479_2
    · exact alpha_part_479_3
    · exact alpha_part_479_4
    · exact alpha_part_479_5
    · exact alpha_part_479_6
    · exact alpha_part_479_7
    · exact alpha_part_479_8
    · exact alpha_part_479_9
    · exact alpha_part_479_10
    · exact alpha_part_479_11
    · exact alpha_part_479_12
    · exact alpha_part_479_13
    · exact alpha_part_479_14
    · exact alpha_part_479_15
    · exact alpha_part_479_16
    · exact alpha_part_479_17
    · exact alpha_part_479_18
    · exact alpha_part_479_19
    · exact alpha_part_479_20
    · exact alpha_part_479_21
    · exact alpha_part_479_22
    · exact alpha_part_479_23
    · exact alpha_part_479_24
    · exact alpha_part_479_25
    · exact alpha_part_479_26
    · exact alpha_part_479_27
    · exact alpha_part_479_28
    · exact alpha_part_479_29
    · exact alpha_part_479_30
    · exact alpha_part_479_31
    · exact alpha_part_479_32
    · exact alpha_part_479_33
    · exact alpha_part_479_34
    · exact alpha_part_479_35
    · exact alpha_part_479_36
    · exact alpha_part_479_37
    · exact alpha_part_479_38
    · exact alpha_part_479_39
    · exact alpha_part_479_40
    · exact alpha_part_479_41
    · exact alpha_part_479_42
    · exact alpha_part_479_43
    · exact alpha_part_479_44
    · exact alpha_part_479_45
    · exact alpha_part_479_46
    · exact alpha_part_479_47
    · exact alpha_part_479_48
    · exact alpha_part_479_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
