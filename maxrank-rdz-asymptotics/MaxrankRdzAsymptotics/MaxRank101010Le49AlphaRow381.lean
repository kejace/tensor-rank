module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized381 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r3 col / rDen col % 65536) + 1379056963808228477446368 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r13 col / rDen col % 65536) + 1227138793283543983785016 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r23 col / rDen col % 65536) + 1141176401829431622428314 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r33 col / rDen col % 65536) + 1281625854722828594056765 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r43 col / rDen col % 65536) + 1187979794815987702426087 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r53 col / rDen col % 65536) + 1183834615245016229158126 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r63 col / rDen col % 65536) + 977252898335850229983616 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r73 col / rDen col % 65536) + 1157445460644638451893883 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r83 col / rDen col % 65536) + 1375227529427116076539991 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r93 col / rDen col % 65536) + 1230825976337912309835982 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r103 col / rDen col % 65536) + 1114088695067385030309244 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r113 col / rDen col % 65536) + 1149491573861756218198229 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r123 col / rDen col % 65536) + 1130488916420882799162351 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r133 col / rDen col % 65536) + 1181616567918478963343979 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r143 col / rDen col % 65536) + 1210693865285888575162348 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r153 col / rDen col % 65536) + 1174781806053820699153909 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r163 col / rDen col % 65536) + 1115046102082882837985176 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r173 col / rDen col % 65536) + 1298211941496249003715311 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r183 col / rDen col % 65536) + 1185131363303202095785844 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r193 col / rDen col % 65536) + 1205293575980329865977376 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r203 col / rDen col % 65536) + 1320392099046795494652010 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r213 col / rDen col % 65536) + 1240374719563327350581344 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r223 col / rDen col % 65536) + 1201255969849628862634532 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r233 col / rDen col % 65536) + 1205960077638527332968628 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r243 col / rDen col % 65536) + 1269361879883250580363261 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r253 col / rDen col % 65536) + 1133665822671949207762456 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r263 col / rDen col % 65536) + 1227290355532663845288688 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r273 col / rDen col % 65536) + 1206719841037939487030685 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r283 col / rDen col % 65536) + 1211970729029357227412959 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r293 col / rDen col % 65536) + 1273699186961187356816016 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r303 col / rDen col % 65536) + 1201541977334189391448450 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r313 col / rDen col % 65536) + 1222511250123487509737228 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r323 col / rDen col % 65536) + 1190207361888254353036306 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r333 col / rDen col % 65536) + 1268041530245208091007835 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r343 col / rDen col % 65536) + 1085662393506364871777398 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r353 col / rDen col % 65536) + 1206714544471097003504350 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r363 col / rDen col % 65536) + 1172598835345821263165612 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r373 col / rDen col % 65536) + 1191170494758663450495661 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r383 col / rDen col % 65536) + 1206080732837410710729166 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r393 col / rDen col % 65536) + 1216115597205729144420904 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r403 col / rDen col % 65536) + 1375120680470479090248901 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r413 col / rDen col % 65536) + 1233068012650314401516105 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r423 col / rDen col % 65536) + 1218982233036449934460191 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r433 col / rDen col % 65536) + 1254719603213556732738872 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r443 col / rDen col % 65536) + 1169693975391016613455333 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r453 col / rDen col % 65536) + 1199408032600036252582117 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r463 col / rDen col % 65536) + 1206995028006961659205829 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r473 col / rDen col % 65536) + 1230024983053903694532832 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r483 col / rDen col % 65536) + 1307874458565623613496584 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178227097963549571496297445 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_381 (col : Nat) : specialized381 col = jrNat 381 col := by
  rfl

def alphaSpecial381 (b : Nat) : Nat :=
  sumNat (fun j => (specialized381 (20*b+j) - if 381 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_381 (b : Nat) : alphaPart 381 b = alphaSpecial381 b := by
  unfold alphaPart alphaSpecial381
  simp only [specialized_correct_381]

theorem alpha_part_381_0 : alphaPart 381 0 = 4143341122278751107354204 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_1 : alphaPart 381 1 = 4888412911236085409395388 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_2 : alphaPart 381 2 = 6718684421132853723792239 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_3 : alphaPart 381 3 = 4847139710108825739423739 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_4 : alphaPart 381 4 = 5817761373360187353745106 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_5 : alphaPart 381 5 = 6162453080133810112039500 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_6 : alphaPart 381 6 = 4284675902721557703381002 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_7 : alphaPart 381 7 = 4649919281040892456299118 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_8 : alphaPart 381 8 = 4923564582125204447089197 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_9 : alphaPart 381 9 = 5301178552914628805349706 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_10 : alphaPart 381 10 = 5325914461489587824587340 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_11 : alphaPart 381 11 = 4007035500970440068711231 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_12 : alphaPart 381 12 = 5257308972413804507666077 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_13 : alphaPart 381 13 = 3724811221507759476665024 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_14 : alphaPart 381 14 = 5162331884923219789277783 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_15 : alphaPart 381 15 = 4975393613347762837809586 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_16 : alphaPart 381 16 = 6573195820099879950444765 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_17 : alphaPart 381 17 = 4554285510803345895063646 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_18 : alphaPart 381 18 = 5366116276084252646134015 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_19 : alphaPart 381 19 = 5459429177777553788865766 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_20 : alphaPart 381 20 = 5981690463905466631898527 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_21 : alphaPart 381 21 = 6448493878146018685178242 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_22 : alphaPart 381 22 = 4022012141057028244050189 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_23 : alphaPart 381 23 = 5772262352995408988037440 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_24 : alphaPart 381 24 = 4819394045312686867411559 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_25 : alphaPart 381 25 = 5694810163969151009656010 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_26 : alphaPart 381 26 = 4444570597881112920140874 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_27 : alphaPart 381 27 = 6230846922157603187248978 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_28 : alphaPart 381 28 = 4376780753824937571640980 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_29 : alphaPart 381 29 = 4132563871758987496266894 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_30 : alphaPart 381 30 = 6544394884245349871410240 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_31 : alphaPart 381 31 = 4910423973057916269710505 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_32 : alphaPart 381 32 = 5392553197466945233705276 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_33 : alphaPart 381 33 = 6143664763248484312728520 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_34 : alphaPart 381 34 = 3841272430663277222063597 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_35 : alphaPart 381 35 = 4883512279268459555788910 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_36 : alphaPart 381 36 = 4392100505543205166978333 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_37 : alphaPart 381 37 = 4696866002302607571912247 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_38 : alphaPart 381 38 = 5662080860698599773316355 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_39 : alphaPart 381 39 = 4419163223249265411454200 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_40 : alphaPart 381 40 = 4615772856088724831090747 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_41 : alphaPart 381 41 = 4653200828645837690468983 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_42 : alphaPart 381 42 = 5861071228240261117178347 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_43 : alphaPart 381 43 = 4549868689190960879609735 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_44 : alphaPart 381 44 = 3704086440077372563283663 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_45 : alphaPart 381 45 = 4421614438656079516281810 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_46 : alphaPart 381 46 = 4716205271114611928844857 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_47 : alphaPart 381 47 = 4507008465522841702151834 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_48 : alphaPart 381 48 = 5711563057101214923463480 := by
  rw [alpha_special_eq_381]
  decide +kernel
theorem alpha_part_381_49 : alphaPart 381 49 = 5846655554764055109358854 := by
  rw [alpha_special_eq_381]
  decide +kernel

def alphaValues381 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4143341122278751107354204 else (if b < 2 then 4888412911236085409395388 else 6718684421132853723792239)) else (if b < 4 then 4847139710108825739423739 else (if b < 5 then 5817761373360187353745106 else 6162453080133810112039500))) else (if b < 9 then (if b < 7 then 4284675902721557703381002 else (if b < 8 then 4649919281040892456299118 else 4923564582125204447089197)) else (if b < 10 then 5301178552914628805349706 else (if b < 11 then 5325914461489587824587340 else 4007035500970440068711231)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5257308972413804507666077 else (if b < 14 then 3724811221507759476665024 else 5162331884923219789277783)) else (if b < 16 then 4975393613347762837809586 else (if b < 17 then 6573195820099879950444765 else 4554285510803345895063646))) else (if b < 21 then (if b < 19 then 5366116276084252646134015 else (if b < 20 then 5459429177777553788865766 else 5981690463905466631898527)) else (if b < 23 then (if b < 22 then 6448493878146018685178242 else 4022012141057028244050189) else (if b < 24 then 5772262352995408988037440 else 4819394045312686867411559))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5694810163969151009656010 else (if b < 27 then 4444570597881112920140874 else 6230846922157603187248978)) else (if b < 29 then 4376780753824937571640980 else (if b < 30 then 4132563871758987496266894 else 6544394884245349871410240))) else (if b < 34 then (if b < 32 then 4910423973057916269710505 else (if b < 33 then 5392553197466945233705276 else 6143664763248484312728520)) else (if b < 35 then 3841272430663277222063597 else (if b < 36 then 4883512279268459555788910 else 4392100505543205166978333)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4696866002302607571912247 else (if b < 39 then 5662080860698599773316355 else 4419163223249265411454200)) else (if b < 41 then 4615772856088724831090747 else (if b < 42 then 4653200828645837690468983 else 5861071228240261117178347))) else (if b < 46 then (if b < 44 then 4549868689190960879609735 else (if b < 45 then 3704086440077372563283663 else 4421614438656079516281810)) else (if b < 48 then (if b < 47 then 4716205271114611928844857 else 4507008465522841702151834) else (if b < 49 then 5711563057101214923463480 else 5846655554764055109358854))))))

theorem alpha_row_381 : alphaRow 381 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 381 380000000000000000000000000 alphaValues381
  · intro b
    fin_cases b
    · exact alpha_part_381_0
    · exact alpha_part_381_1
    · exact alpha_part_381_2
    · exact alpha_part_381_3
    · exact alpha_part_381_4
    · exact alpha_part_381_5
    · exact alpha_part_381_6
    · exact alpha_part_381_7
    · exact alpha_part_381_8
    · exact alpha_part_381_9
    · exact alpha_part_381_10
    · exact alpha_part_381_11
    · exact alpha_part_381_12
    · exact alpha_part_381_13
    · exact alpha_part_381_14
    · exact alpha_part_381_15
    · exact alpha_part_381_16
    · exact alpha_part_381_17
    · exact alpha_part_381_18
    · exact alpha_part_381_19
    · exact alpha_part_381_20
    · exact alpha_part_381_21
    · exact alpha_part_381_22
    · exact alpha_part_381_23
    · exact alpha_part_381_24
    · exact alpha_part_381_25
    · exact alpha_part_381_26
    · exact alpha_part_381_27
    · exact alpha_part_381_28
    · exact alpha_part_381_29
    · exact alpha_part_381_30
    · exact alpha_part_381_31
    · exact alpha_part_381_32
    · exact alpha_part_381_33
    · exact alpha_part_381_34
    · exact alpha_part_381_35
    · exact alpha_part_381_36
    · exact alpha_part_381_37
    · exact alpha_part_381_38
    · exact alpha_part_381_39
    · exact alpha_part_381_40
    · exact alpha_part_381_41
    · exact alpha_part_381_42
    · exact alpha_part_381_43
    · exact alpha_part_381_44
    · exact alpha_part_381_45
    · exact alpha_part_381_46
    · exact alpha_part_381_47
    · exact alpha_part_381_48
    · exact alpha_part_381_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
