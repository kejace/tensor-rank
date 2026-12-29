module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized679 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r6 col / rDen col % 65536) + 1056417762958009449462182 * (r497 col / rDen col % 65536) + 1131196921582271590012054 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r16 col / rDen col % 65536) + 1380664286338763720713296 * (r507 col / rDen col % 65536) + 1288566087941143123600392 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r26 col / rDen col % 65536) + 1189274767923627428575531 * (r517 col / rDen col % 65536) + 1315796249141615524176355 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r36 col / rDen col % 65536) + 1486633029532191398903990 * (r527 col / rDen col % 65536) + 972956096395654145079930 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r46 col / rDen col % 65536) + 1052044937343087259435516 * (r537 col / rDen col % 65536) + 1505200361603064725563216 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r56 col / rDen col % 65536) + 1360004743228496941994134 * (r547 col / rDen col % 65536) + 1275446482865553633078254 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r66 col / rDen col % 65536) + 1199110186954249164636830 * (r557 col / rDen col % 65536) + 1223432036592778199495330 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r76 col / rDen col % 65536) + 1203424479021681992646814 * (r567 col / rDen col % 65536) + 1210289138866278209000128 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r86 col / rDen col % 65536) + 1021409853613717466209136 * (r577 col / rDen col % 65536) + 1271495992684670791117916 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r96 col / rDen col % 65536) + 1199244776189358246578246 * (r587 col / rDen col % 65536) + 1237361758673044755891654 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r106 col / rDen col % 65536) + 1202777673659508323262876 * (r597 col / rDen col % 65536) + 1194099955339026052252926 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r116 col / rDen col % 65536) + 1136761389351666341711316 * (r607 col / rDen col % 65536) + 1337326170728272691515376 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r126 col / rDen col % 65536) + 1137786956361135291411956 * (r617 col / rDen col % 65536) + 1434276117476182585229466 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r136 col / rDen col % 65536) + 1239238119125461815870415 * (r627 col / rDen col % 65536) + 1130942441031038594990963 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r146 col / rDen col % 65536) + 1270971817893875671165951 * (r637 col / rDen col % 65536) + 1125498973094124286366323 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r156 col / rDen col % 65536) + 1201981277497024321327536 * (r647 col / rDen col % 65536) + 1169024530284906107389716 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r166 col / rDen col % 65536) + 1134593434624255087023148 * (r657 col / rDen col % 65536) + 1128827215292925737213374 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r176 col / rDen col % 65536) + 1255184129192449691705024 * (r667 col / rDen col % 65536) + 945408514056290989128112 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r186 col / rDen col % 65536) + 1204341238233064850438551 * (r677 col / rDen col % 65536) + 1284431411565746096113501 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r196 col / rDen col % 65536) + 1226089774784050863676672 * (r687 col / rDen col % 65536) + 1216283209775526004767392 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r206 col / rDen col % 65536) + 1221326596001831226975673 * (r697 col / rDen col % 65536) + 1249114411263564185120155 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r216 col / rDen col % 65536) + 1181932598596474567850300 * (r707 col / rDen col % 65536) + 1201462634265607393812572 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r226 col / rDen col % 65536) + 1205685558884329472555800 * (r717 col / rDen col % 65536) + 1207240207119596439221164 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r236 col / rDen col % 65536) + 1135174851456145420613198 * (r727 col / rDen col % 65536) + 1268448088628502999818861 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r246 col / rDen col % 65536) + 1237477560430619045967790 * (r737 col / rDen col % 65536) + 1239664509749907931222894 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r256 col / rDen col % 65536) + 1190914253352725716152316 * (r747 col / rDen col % 65536) + 1205078698342794099609346 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r266 col / rDen col % 65536) + 1204705643874385106464933 * (r757 col / rDen col % 65536) + 1206361073539159671615673 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r276 col / rDen col % 65536) + 1194133853357684689970226 * (r767 col / rDen col % 65536) + 1216825389637276176942276 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r286 col / rDen col % 65536) + 1194677468174627613620455 * (r777 col / rDen col % 65536) + 1199573387625006445759555 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r296 col / rDen col % 65536) + 1175294176723256516716570 * (r787 col / rDen col % 65536) + 1089195929378707280394949 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r306 col / rDen col % 65536) + 1234961652399979609263516 * (r797 col / rDen col % 65536) + 1222896113513615680706736 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r316 col / rDen col % 65536) + 1346533954045194284652580 * (r807 col / rDen col % 65536) + 1287774262476190053119968 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r326 col / rDen col % 65536) + 1197857095242020615119768 * (r817 col / rDen col % 65536) + 1213816832587302428141844 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r336 col / rDen col % 65536) + 1475107073577299418955766 * (r827 col / rDen col % 65536) + 851353954610656543675696 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r346 col / rDen col % 65536) + 1087183528222020263250835 * (r837 col / rDen col % 65536) + 1099034647163724372579265 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r356 col / rDen col % 65536) + 1252049427960362112334720 * (r847 col / rDen col % 65536) + 1222503279606594594661120 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r366 col / rDen col % 65536) + 1034431855280806489362352 * (r857 col / rDen col % 65536) + 1106260335340980566147065 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r376 col / rDen col % 65536) + 1205496286705844125654216 * (r867 col / rDen col % 65536) + 1113465887085307345426696 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r386 col / rDen col % 65536) + 1296321347694961359590710 * (r877 col / rDen col % 65536) + 1236729500284227014489386 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r396 col / rDen col % 65536) + 1134259851402643009469848 * (r887 col / rDen col % 65536) + 1227092559783560490934660 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r406 col / rDen col % 65536) + 1210564484219648973094222 * (r897 col / rDen col % 65536) + 1202683456927401351249379 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r416 col / rDen col % 65536) + 1251041885520506211093715 * (r907 col / rDen col % 65536) + 1217153748921026958537268 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r426 col / rDen col % 65536) + 1196536204495710382899676 * (r917 col / rDen col % 65536) + 1173980094891962359074940 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r436 col / rDen col % 65536) + 1242827980650073345759756 * (r927 col / rDen col % 65536) + 1342696050153055750284076 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r446 col / rDen col % 65536) + 1035575532196208626293888 * (r937 col / rDen col % 65536) + 1473097651055026886159056 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r456 col / rDen col % 65536) + 1197625029414183832564466 * (r947 col / rDen col % 65536) + 1221058612630504923373011 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r466 col / rDen col % 65536) + 1201774899385196097734496 * (r957 col / rDen col % 65536) + 1186519048585872411976276 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r476 col / rDen col % 65536) + 1303585990847344535353851 * (r967 col / rDen col % 65536) + 1275004056313879481279208 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r486 col / rDen col % 65536) + 1206396717137641338792370 * (r977 col / rDen col % 65536) + 1241015019685444981805790 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177790943828045428829741993 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_679 (col : Nat) : specialized679 col = jrNat 679 col := by
  rfl

def alphaSpecial679 (b : Nat) : Nat :=
  sumNat (fun j => (specialized679 (20*b+j) - if 679 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_679 (b : Nat) : alphaPart 679 b = alphaSpecial679 b := by
  unfold alphaPart alphaSpecial679
  simp only [specialized_correct_679]

theorem alpha_part_679_0 : alphaPart 679 0 = 6555288852735913721162905 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_1 : alphaPart 679 1 = 7505239029349924664087072 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_2 : alphaPart 679 2 = 5776295150462856591558020 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_3 : alphaPart 679 3 = 5013448428440183909281235 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_4 : alphaPart 679 4 = 5640474212621540041333757 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_5 : alphaPart 679 5 = 7536049149069075950203391 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_6 : alphaPart 679 6 = 5830420289525248466499046 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_7 : alphaPart 679 7 = 7836247409735709286676847 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_8 : alphaPart 679 8 = 4347601093738014956475162 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_9 : alphaPart 679 9 = 6245351075158358395101712 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_10 : alphaPart 679 10 = 6523364990621318281973086 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_11 : alphaPart 679 11 = 5591934496298166777007915 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_12 : alphaPart 679 12 = 5416838465723530648333707 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_13 : alphaPart 679 13 = 5632861632520101179772972 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_14 : alphaPart 679 14 = 6294961300990602867509291 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_15 : alphaPart 679 15 = 4073446614025350643472918 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_16 : alphaPart 679 16 = 5467253969703931484826481 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_17 : alphaPart 679 17 = 5612268747487306054441783 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_18 : alphaPart 679 18 = 7398948880071232487602957 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_19 : alphaPart 679 19 = 5116235639897712591965222 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_20 : alphaPart 679 20 = 6494324476855169311045764 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_21 : alphaPart 679 21 = 4547799549033376298715009 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_22 : alphaPart 679 22 = 7067934599147395610345997 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_23 : alphaPart 679 23 = 4879766703828330184515950 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_24 : alphaPart 679 24 = 6329565895228394505582446 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_25 : alphaPart 679 25 = 5341163107824531541776884 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_26 : alphaPart 679 26 = 5526437097280846843893983 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_27 : alphaPart 679 27 = 5592872635060610273537586 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_28 : alphaPart 679 28 = 6522381616514875659203338 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_29 : alphaPart 679 29 = 5444998644827363864663683 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_30 : alphaPart 679 30 = 5119366427507557610103427 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_31 : alphaPart 679 31 = 5444094049098713415236523 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_32 : alphaPart 679 32 = 5127524378600464315229967 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_33 : alphaPart 679 33 = 5826087030516552073515249 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_34 : alphaPart 679 34 = 7180961038952838159793272 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_35 : alphaPart 679 35 = 7801205343622359564983794 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_36 : alphaPart 679 36 = 5664716340125956844912966 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_37 : alphaPart 679 37 = 5898296969029725968692280 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_38 : alphaPart 679 38 = 5783465886131109250540302 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_39 : alphaPart 679 39 = 5523642355714484941693265 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_40 : alphaPart 679 40 = 6244647538794733102964524 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_41 : alphaPart 679 41 = 6032172654020427097677762 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_42 : alphaPart 679 42 = 4453650274011465715892412 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_43 : alphaPart 679 43 = 6627200889915135189295941 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_44 : alphaPart 679 44 = 6499433294966500397765668 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_45 : alphaPart 679 45 = 5729150965265746552284543 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_46 : alphaPart 679 46 = 6797585979261515670639219 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_47 : alphaPart 679 47 = 5385104855413598803522677 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_48 : alphaPart 679 48 = 6099594438129649476752457 := by
  rw [alpha_special_eq_679]
  decide +kernel
theorem alpha_part_679_49 : alphaPart 679 49 = 5465189102442665211963046 := by
  rw [alpha_special_eq_679]
  decide +kernel

def alphaValues679 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6555288852735913721162905 else (if b < 2 then 7505239029349924664087072 else 5776295150462856591558020)) else (if b < 4 then 5013448428440183909281235 else (if b < 5 then 5640474212621540041333757 else 7536049149069075950203391))) else (if b < 9 then (if b < 7 then 5830420289525248466499046 else (if b < 8 then 7836247409735709286676847 else 4347601093738014956475162)) else (if b < 10 then 6245351075158358395101712 else (if b < 11 then 6523364990621318281973086 else 5591934496298166777007915)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5416838465723530648333707 else (if b < 14 then 5632861632520101179772972 else 6294961300990602867509291)) else (if b < 16 then 4073446614025350643472918 else (if b < 17 then 5467253969703931484826481 else 5612268747487306054441783))) else (if b < 21 then (if b < 19 then 7398948880071232487602957 else (if b < 20 then 5116235639897712591965222 else 6494324476855169311045764)) else (if b < 23 then (if b < 22 then 4547799549033376298715009 else 7067934599147395610345997) else (if b < 24 then 4879766703828330184515950 else 6329565895228394505582446))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5341163107824531541776884 else (if b < 27 then 5526437097280846843893983 else 5592872635060610273537586)) else (if b < 29 then 6522381616514875659203338 else (if b < 30 then 5444998644827363864663683 else 5119366427507557610103427))) else (if b < 34 then (if b < 32 then 5444094049098713415236523 else (if b < 33 then 5127524378600464315229967 else 5826087030516552073515249)) else (if b < 35 then 7180961038952838159793272 else (if b < 36 then 7801205343622359564983794 else 5664716340125956844912966)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5898296969029725968692280 else (if b < 39 then 5783465886131109250540302 else 5523642355714484941693265)) else (if b < 41 then 6244647538794733102964524 else (if b < 42 then 6032172654020427097677762 else 4453650274011465715892412))) else (if b < 46 then (if b < 44 then 6627200889915135189295941 else (if b < 45 then 6499433294966500397765668 else 5729150965265746552284543)) else (if b < 48 then (if b < 47 then 6797585979261515670639219 else 5385104855413598803522677) else (if b < 49 then 6099594438129649476752457 else 5465189102442665211963046))))))

theorem alpha_row_679 : alphaRow 679 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 679 380000000000000000000000000 alphaValues679
  · intro b
    fin_cases b
    · exact alpha_part_679_0
    · exact alpha_part_679_1
    · exact alpha_part_679_2
    · exact alpha_part_679_3
    · exact alpha_part_679_4
    · exact alpha_part_679_5
    · exact alpha_part_679_6
    · exact alpha_part_679_7
    · exact alpha_part_679_8
    · exact alpha_part_679_9
    · exact alpha_part_679_10
    · exact alpha_part_679_11
    · exact alpha_part_679_12
    · exact alpha_part_679_13
    · exact alpha_part_679_14
    · exact alpha_part_679_15
    · exact alpha_part_679_16
    · exact alpha_part_679_17
    · exact alpha_part_679_18
    · exact alpha_part_679_19
    · exact alpha_part_679_20
    · exact alpha_part_679_21
    · exact alpha_part_679_22
    · exact alpha_part_679_23
    · exact alpha_part_679_24
    · exact alpha_part_679_25
    · exact alpha_part_679_26
    · exact alpha_part_679_27
    · exact alpha_part_679_28
    · exact alpha_part_679_29
    · exact alpha_part_679_30
    · exact alpha_part_679_31
    · exact alpha_part_679_32
    · exact alpha_part_679_33
    · exact alpha_part_679_34
    · exact alpha_part_679_35
    · exact alpha_part_679_36
    · exact alpha_part_679_37
    · exact alpha_part_679_38
    · exact alpha_part_679_39
    · exact alpha_part_679_40
    · exact alpha_part_679_41
    · exact alpha_part_679_42
    · exact alpha_part_679_43
    · exact alpha_part_679_44
    · exact alpha_part_679_45
    · exact alpha_part_679_46
    · exact alpha_part_679_47
    · exact alpha_part_679_48
    · exact alpha_part_679_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
