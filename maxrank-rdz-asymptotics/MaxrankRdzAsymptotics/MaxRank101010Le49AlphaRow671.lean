module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized671 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1318397616000483124067068 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r497 col / rDen col % 65536) + 1131196921582271590012054 * (r981 col / rDen col % 65536))) + (1241000498206238310786436 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r507 col / rDen col % 65536) + 1288566087941143123600392 * (r991 col / rDen col % 65536))) + (1048031339118828237240787 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r517 col / rDen col % 65536) + 1315796249141615524176355 * (r1001 col / rDen col % 65536))) + (936322057886863486482327 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r527 col / rDen col % 65536) + 972956096395654145079930 * (r1011 col / rDen col % 65536))) + (1466124516897920249979724 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r537 col / rDen col % 65536) + 1505200361603064725563216 * (r1021 col / rDen col % 65536))) + (1223636323286830811175742 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r547 col / rDen col % 65536) + 1275446482865553633078254 * (r1031 col / rDen col % 65536))) + (1272840407041326761794886 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r557 col / rDen col % 65536) + 1223432036592778199495330 * (r1041 col / rDen col % 65536))) + (1214689037943250642297504 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r567 col / rDen col % 65536) + 1210289138866278209000128 * (r1051 col / rDen col % 65536))) + (1112109030839984521908582 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r577 col / rDen col % 65536) + 1271495992684670791117916 * (r1061 col / rDen col % 65536))) + (1198625190378117841203158 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r587 col / rDen col % 65536) + 1237361758673044755891654 * (r1071 col / rDen col % 65536))) + (1236952436559212686775711 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r597 col / rDen col % 65536) + 1194099955339026052252926 * (r1081 col / rDen col % 65536))) + (1188025503820517388899076 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r607 col / rDen col % 65536) + 1337326170728272691515376 * (r1091 col / rDen col % 65536))) + (781407954476778304230321 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r617 col / rDen col % 65536) + 1434276117476182585229466 * (r1101 col / rDen col % 65536))) + (1195766626576431393148137 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r627 col / rDen col % 65536) + 1130942441031038594990963 * (r1111 col / rDen col % 65536))) + (1213789275533596693121308 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r637 col / rDen col % 65536) + 1125498973094124286366323 * (r1121 col / rDen col % 65536))) + (1233449100695598436944420 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r647 col / rDen col % 65536) + 1169024530284906107389716 * (r1131 col / rDen col % 65536))) + (1043734448549073765530026 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r657 col / rDen col % 65536) + 1128827215292925737213374 * (r1141 col / rDen col % 65536))) + (788065052078467850167732 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r667 col / rDen col % 65536) + 945408514056290989128112 * (r1151 col / rDen col % 65536))) + (1265796252780460831909620 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r677 col / rDen col % 65536) + 1284431411565746096113501 * (r1161 col / rDen col % 65536))) + (1121963242229962508659376 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r687 col / rDen col % 65536) + 1216283209775526004767392 * (r1171 col / rDen col % 65536))) + (1238239514717218140476338 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r697 col / rDen col % 65536) + 1249114411263564185120155 * (r1181 col / rDen col % 65536))) + (1198781322441077617124448 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r707 col / rDen col % 65536) + 1201462634265607393812572 * (r1191 col / rDen col % 65536))) + (1119093923861657184967414 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r717 col / rDen col % 65536) + 1207240207119596439221164 * (r1201 col / rDen col % 65536))) + (1246229730209044287701116 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r727 col / rDen col % 65536) + 1268448088628502999818861 * (r1211 col / rDen col % 65536))) + (1052320899470405342512711 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r737 col / rDen col % 65536) + 1239664509749907931222894 * (r1221 col / rDen col % 65536))) + (1205702082318228086631271 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r747 col / rDen col % 65536) + 1205078698342794099609346 * (r1231 col / rDen col % 65536))) + (1215756999299816555002768 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r757 col / rDen col % 65536) + 1206361073539159671615673 * (r1241 col / rDen col % 65536))) + (1203639053904767595611178 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r767 col / rDen col % 65536) + 1216825389637276176942276 * (r1251 col / rDen col % 65536))) + (1208113924122506286840109 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r777 col / rDen col % 65536) + 1199573387625006445759555 * (r1261 col / rDen col % 65536))) + (1184646534475169625913036 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r787 col / rDen col % 65536) + 1089195929378707280394949 * (r1271 col / rDen col % 65536))) + (1158452382013201851152600 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r797 col / rDen col % 65536) + 1222896113513615680706736 * (r1281 col / rDen col % 65536))) + (1194858481718248598233568 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r807 col / rDen col % 65536) + 1287774262476190053119968 * (r1291 col / rDen col % 65536))) + (1253335609962494029817605 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r817 col / rDen col % 65536) + 1213816832587302428141844 * (r1301 col / rDen col % 65536))) + (954227365183966032531880 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r827 col / rDen col % 65536) + 851353954610656543675696 * (r1311 col / rDen col % 65536))) + (1093713868387815857085670 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r837 col / rDen col % 65536) + 1099034647163724372579265 * (r1321 col / rDen col % 65536))) + (1211506141311099032314168 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r847 col / rDen col % 65536) + 1222503279606594594661120 * (r1331 col / rDen col % 65536))) + (1259092138537359763197302 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r857 col / rDen col % 65536) + 1106260335340980566147065 * (r1341 col / rDen col % 65536))) + (1173174133645160330744614 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r867 col / rDen col % 65536) + 1113465887085307345426696 * (r1351 col / rDen col % 65536))) + (1210849995050310360804076 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r877 col / rDen col % 65536) + 1236729500284227014489386 * (r1361 col / rDen col % 65536))) + (1203883520958514752995992 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r887 col / rDen col % 65536) + 1227092559783560490934660 * (r1371 col / rDen col % 65536))) + (1301418276979889982373477 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r897 col / rDen col % 65536) + 1202683456927401351249379 * (r1381 col / rDen col % 65536))) + (1191258406381979035543564 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r907 col / rDen col % 65536) + 1217153748921026958537268 * (r1391 col / rDen col % 65536))) + (1187488859529770819093913 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r917 col / rDen col % 65536) + 1173980094891962359074940 * (r1401 col / rDen col % 65536))) + (1323410265254259629189986 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r927 col / rDen col % 65536) + 1342696050153055750284076 * (r1411 col / rDen col % 65536))) + (1378189378413190552023916 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r937 col / rDen col % 65536) + 1473097651055026886159056 * (r1421 col / rDen col % 65536))) + (1193295145993397149092919 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r947 col / rDen col % 65536) + 1221058612630504923373011 * (r1431 col / rDen col % 65536))) + (1208239123696839653192491 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r957 col / rDen col % 65536) + 1186519048585872411976276 * (r1441 col / rDen col % 65536))) + (1195035942951607351888800 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r967 col / rDen col % 65536) + 1275004056313879481279208 * (r1451 col / rDen col % 65536))) + (1144481563169500914673004 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r977 col / rDen col % 65536) + 1241015019685444981805790 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177220798589696051829050024 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_671 (col : Nat) : specialized671 col = jrNat 671 col := by
  rfl

def alphaSpecial671 (b : Nat) : Nat :=
  sumNat (fun j => (specialized671 (20*b+j) - if 671 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_671 (b : Nat) : alphaPart 671 b = alphaSpecial671 b := by
  unfold alphaPart alphaSpecial671
  simp only [specialized_correct_671]

theorem alpha_part_671_0 : alphaPart 671 0 = 9580044270668102396447534 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_1 : alphaPart 671 1 = 7073242067854230587764052 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_2 : alphaPart 671 2 = 7686465723917610339230230 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_3 : alphaPart 671 3 = 7928803863508099183297183 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_4 : alphaPart 671 4 = 6814412641762534857166348 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_5 : alphaPart 671 5 = 4155048384174611868187154 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_6 : alphaPart 671 6 = 8058508137884026010978195 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_7 : alphaPart 671 7 = 6043500770598167737437615 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_8 : alphaPart 671 8 = 5957615259805001298466728 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_9 : alphaPart 671 9 = 7068611171019110756271477 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_10 : alphaPart 671 10 = 7248245060712363711933815 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_11 : alphaPart 671 11 = 5949348882025425665548441 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_12 : alphaPart 671 12 = 5399304741480767747386622 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_13 : alphaPart 671 13 = 5600120558943648591935963 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_14 : alphaPart 671 14 = 6202362277039874949948692 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_15 : alphaPart 671 15 = 5479860141203634216975203 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_16 : alphaPart 671 16 = 6302482988218805839280221 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_17 : alphaPart 671 17 = 7079573437969790702337179 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_18 : alphaPart 671 18 = 5000492135211700718987076 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_19 : alphaPart 671 19 = 4983467047717686387770926 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_20 : alphaPart 671 20 = 5176992463622002189992763 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_21 : alphaPart 671 21 = 5006393536466010833586371 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_22 : alphaPart 671 22 = 6896023251688514724174226 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_23 : alphaPart 671 23 = 6623389915846057478487367 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_24 : alphaPart 671 24 = 5409790815446725447822092 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_25 : alphaPart 671 25 = 6125297830136893879510728 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_26 : alphaPart 671 26 = 7498173496736828762096209 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_27 : alphaPart 671 27 = 6531371788784747712741680 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_28 : alphaPart 671 28 = 5924431403672419695201462 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_29 : alphaPart 671 29 = 5223705213678094219637355 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_30 : alphaPart 671 30 = 6006892041877618167871887 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_31 : alphaPart 671 31 = 8289812142100955206738148 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_32 : alphaPart 671 32 = 6606029243620964792849702 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_33 : alphaPart 671 33 = 5477069615663622286202304 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_34 : alphaPart 671 34 = 6742597704583202495167400 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_35 : alphaPart 671 35 = 6074509116325414813380156 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_36 : alphaPart 671 36 = 5805670914866356022141642 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_37 : alphaPart 671 37 = 7398653065356795242033391 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_38 : alphaPart 671 38 = 7796759887858326833431631 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_39 : alphaPart 671 39 = 7222832934869207044187663 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_40 : alphaPart 671 40 = 8890594118461132536554325 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_41 : alphaPart 671 41 = 5169882219463997146895169 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_42 : alphaPart 671 42 = 7467130417145906938132950 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_43 : alphaPart 671 43 = 4954891258965634354665354 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_44 : alphaPart 671 44 = 6817543790639949634036654 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_45 : alphaPart 671 45 = 6792440849295116906347407 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_46 : alphaPart 671 46 = 7518549802034902811874007 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_47 : alphaPart 671 47 = 6705504590530883721055621 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_48 : alphaPart 671 48 = 6106257555562005652232112 := by
  rw [alpha_special_eq_671]
  decide +kernel
theorem alpha_part_671_49 : alphaPart 671 49 = 7895695441209466368856011 := by
  rw [alpha_special_eq_671]
  decide +kernel

def alphaValues671 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 9580044270668102396447534 else (if b < 2 then 7073242067854230587764052 else 7686465723917610339230230)) else (if b < 4 then 7928803863508099183297183 else (if b < 5 then 6814412641762534857166348 else 4155048384174611868187154))) else (if b < 9 then (if b < 7 then 8058508137884026010978195 else (if b < 8 then 6043500770598167737437615 else 5957615259805001298466728)) else (if b < 10 then 7068611171019110756271477 else (if b < 11 then 7248245060712363711933815 else 5949348882025425665548441)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5399304741480767747386622 else (if b < 14 then 5600120558943648591935963 else 6202362277039874949948692)) else (if b < 16 then 5479860141203634216975203 else (if b < 17 then 6302482988218805839280221 else 7079573437969790702337179))) else (if b < 21 then (if b < 19 then 5000492135211700718987076 else (if b < 20 then 4983467047717686387770926 else 5176992463622002189992763)) else (if b < 23 then (if b < 22 then 5006393536466010833586371 else 6896023251688514724174226) else (if b < 24 then 6623389915846057478487367 else 5409790815446725447822092))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6125297830136893879510728 else (if b < 27 then 7498173496736828762096209 else 6531371788784747712741680)) else (if b < 29 then 5924431403672419695201462 else (if b < 30 then 5223705213678094219637355 else 6006892041877618167871887))) else (if b < 34 then (if b < 32 then 8289812142100955206738148 else (if b < 33 then 6606029243620964792849702 else 5477069615663622286202304)) else (if b < 35 then 6742597704583202495167400 else (if b < 36 then 6074509116325414813380156 else 5805670914866356022141642)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7398653065356795242033391 else (if b < 39 then 7796759887858326833431631 else 7222832934869207044187663)) else (if b < 41 then 8890594118461132536554325 else (if b < 42 then 5169882219463997146895169 else 7467130417145906938132950))) else (if b < 46 then (if b < 44 then 4954891258965634354665354 else (if b < 45 then 6817543790639949634036654 else 6792440849295116906347407)) else (if b < 48 then (if b < 47 then 7518549802034902811874007 else 6705504590530883721055621) else (if b < 49 then 6106257555562005652232112 else 7895695441209466368856011))))))

theorem alpha_row_671 : alphaRow 671 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 671 380000000000000000000000000 alphaValues671
  · intro b
    fin_cases b
    · exact alpha_part_671_0
    · exact alpha_part_671_1
    · exact alpha_part_671_2
    · exact alpha_part_671_3
    · exact alpha_part_671_4
    · exact alpha_part_671_5
    · exact alpha_part_671_6
    · exact alpha_part_671_7
    · exact alpha_part_671_8
    · exact alpha_part_671_9
    · exact alpha_part_671_10
    · exact alpha_part_671_11
    · exact alpha_part_671_12
    · exact alpha_part_671_13
    · exact alpha_part_671_14
    · exact alpha_part_671_15
    · exact alpha_part_671_16
    · exact alpha_part_671_17
    · exact alpha_part_671_18
    · exact alpha_part_671_19
    · exact alpha_part_671_20
    · exact alpha_part_671_21
    · exact alpha_part_671_22
    · exact alpha_part_671_23
    · exact alpha_part_671_24
    · exact alpha_part_671_25
    · exact alpha_part_671_26
    · exact alpha_part_671_27
    · exact alpha_part_671_28
    · exact alpha_part_671_29
    · exact alpha_part_671_30
    · exact alpha_part_671_31
    · exact alpha_part_671_32
    · exact alpha_part_671_33
    · exact alpha_part_671_34
    · exact alpha_part_671_35
    · exact alpha_part_671_36
    · exact alpha_part_671_37
    · exact alpha_part_671_38
    · exact alpha_part_671_39
    · exact alpha_part_671_40
    · exact alpha_part_671_41
    · exact alpha_part_671_42
    · exact alpha_part_671_43
    · exact alpha_part_671_44
    · exact alpha_part_671_45
    · exact alpha_part_671_46
    · exact alpha_part_671_47
    · exact alpha_part_671_48
    · exact alpha_part_671_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
