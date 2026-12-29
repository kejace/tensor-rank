module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized269 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1081495067439044207509156 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r989 col / rDen col % 65536))) + (1223361517504908780486306 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r999 col / rDen col % 65536))) + (1226154815687527347485091 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1009 col / rDen col % 65536))) + (1020102432069874983511145 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1019 col / rDen col % 65536))) + (1276216764043579801667223 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1029 col / rDen col % 65536))) + (1046468601071162494599568 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1039 col / rDen col % 65536))) + (1225635166923998675820830 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1049 col / rDen col % 65536))) + (1195219889581349629479406 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1059 col / rDen col % 65536))) + (1428344870216603456267696 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1069 col / rDen col % 65536))) + (1218029137893651291996466 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1079 col / rDen col % 65536))) + (1226277135396258013110874 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1089 col / rDen col % 65536))) + (1188168636400367308575406 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1099 col / rDen col % 65536))) + (1156852508875519107421774 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1109 col / rDen col % 65536))) + (1233287683921742828317090 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1119 col / rDen col % 65536))) + (1231665100018888846349476 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1129 col / rDen col % 65536))) + (1178355858003571272585088 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1139 col / rDen col % 65536))) + (1359634435582254009999898 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1149 col / rDen col % 65536))) + (1166175736508945104736608 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1159 col / rDen col % 65536))) + (1204659570288780229439416 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1169 col / rDen col % 65536))) + (1470840168117963146373328 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1179 col / rDen col % 65536))) + (1209004941077954134137607 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1189 col / rDen col % 65536))) + (1290099724291178776316586 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1199 col / rDen col % 65536))) + (1141753953696760071494878 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1209 col / rDen col % 65536))) + (1323151460992751199472624 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1219 col / rDen col % 65536))) + (1243897601297502710728675 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1229 col / rDen col % 65536))) + (1212451520839076939145630 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1239 col / rDen col % 65536))) + (1207456555103708794911664 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1249 col / rDen col % 65536))) + (1192446612438387525026386 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1259 col / rDen col % 65536))) + (1261733296683833905016341 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1269 col / rDen col % 65536))) + (1213580530462111685141692 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1279 col / rDen col % 65536))) + (1508496362503647643936084 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1289 col / rDen col % 65536))) + (1029143520980649253896168 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1299 col / rDen col % 65536))) + (1238384565750934693266292 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1309 col / rDen col % 65536))) + (1082672759575074169939425 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1319 col / rDen col % 65536))) + (1370055031133980853734354 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1329 col / rDen col % 65536))) + (1224764172975234319491694 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1339 col / rDen col % 65536))) + (1230661376981472067870624 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1349 col / rDen col % 65536))) + (1210498286984797714333348 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1359 col / rDen col % 65536))) + (889536463648381063292218 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1369 col / rDen col % 65536))) + (1514629412587245111104376 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1379 col / rDen col % 65536))) + (1217909572014093811198834 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1389 col / rDen col % 65536))) + (1361397502227691149963993 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1399 col / rDen col % 65536))) + (1225127842794174105098176 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1409 col / rDen col % 65536))) + (1166901091068588508711279 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1419 col / rDen col % 65536))) + (1275716265134478788654432 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1429 col / rDen col % 65536))) + (1214581650257824301351024 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1439 col / rDen col % 65536))) + (1203096660758344803508512 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1449 col / rDen col % 65536))) + (1162325535266229988828601 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1459 col / rDen col % 65536))) + (1225251913925143193041657 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179444045566112062588531949 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_269 (col : Nat) : specialized269 col = jrNat 269 col := by
  rfl

def alphaSpecial269 (b : Nat) : Nat :=
  sumNat (fun j => (specialized269 (20*b+j) - if 269 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_269 (b : Nat) : alphaPart 269 b = alphaSpecial269 b := by
  unfold alphaPart alphaSpecial269
  simp only [specialized_correct_269]

theorem alpha_part_269_0 : alphaPart 269 0 = 4866963520389904333614948 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_1 : alphaPart 269 1 = 5302625276357308571723251 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_2 : alphaPart 269 2 = 6469396061638227005568070 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_3 : alphaPart 269 3 = 4251071425472797586730137 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_4 : alphaPart 269 4 = 5126844226947244321385294 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_5 : alphaPart 269 5 = 5749656432124385114954261 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_6 : alphaPart 269 6 = 7835926612976751263161236 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_7 : alphaPart 269 7 = 5799628837313604883740181 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_8 : alphaPart 269 8 = 7608652842322333210565610 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_9 : alphaPart 269 9 = 5224800773066955521265577 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_10 : alphaPart 269 10 = 6472449312599046194267483 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_11 : alphaPart 269 11 = 4461080778081718516149129 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_12 : alphaPart 269 12 = 6814942780847659303384804 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_13 : alphaPart 269 13 = 5132313341529655306673499 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_14 : alphaPart 269 14 = 6203133586118331615548795 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_15 : alphaPart 269 15 = 5576253108292029868336629 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_16 : alphaPart 269 16 = 5823194249006959611390003 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_17 : alphaPart 269 17 = 5374378152921814667735077 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_18 : alphaPart 269 18 = 4510854626524430959283154 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_19 : alphaPart 269 19 = 5034072755629056961447291 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_20 : alphaPart 269 20 = 7425371724764356962231605 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_21 : alphaPart 269 21 = 5341432932069003139172482 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_22 : alphaPart 269 22 = 7508009441980352218005005 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_23 : alphaPart 269 23 = 4366691622895188298760094 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_24 : alphaPart 269 24 = 4018060347444406239491812 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_25 : alphaPart 269 25 = 5568792892286890925038729 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_26 : alphaPart 269 26 = 5722326341063226331050362 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_27 : alphaPart 269 27 = 5938493657285183198869530 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_28 : alphaPart 269 28 = 4582586609162445929107729 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_29 : alphaPart 269 29 = 7515713786197600803113525 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_30 : alphaPart 269 30 = 6370553085131332646454199 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_31 : alphaPart 269 31 = 4806646926653596843252873 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_32 : alphaPart 269 32 = 6483966907001472126763880 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_33 : alphaPart 269 33 = 4523171467449561733839481 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_34 : alphaPart 269 34 = 6402432486414737264667242 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_35 : alphaPart 269 35 = 5478185930001213728779158 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_36 : alphaPart 269 36 = 4800112626466382549844317 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_37 : alphaPart 269 37 = 5522797284432518667930584 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_38 : alphaPart 269 38 = 5173748663952132115662096 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_39 : alphaPart 269 39 = 4024408480664094719215314 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_40 : alphaPart 269 40 = 5892173832141612409125988 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_41 : alphaPart 269 41 = 5544652229729038180581261 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_42 : alphaPart 269 42 = 5077480198022569505534584 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_43 : alphaPart 269 43 = 7553626204619913702390850 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_44 : alphaPart 269 44 = 4154097322870951611949537 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_45 : alphaPart 269 45 = 5668402403868168804917882 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_46 : alphaPart 269 46 = 7870555228401316112377945 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_47 : alphaPart 269 47 = 6099379496026250205176308 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_48 : alphaPart 269 48 = 3364137596478922432377626 := by
  rw [alpha_special_eq_269]
  decide +kernel
theorem alpha_part_269_49 : alphaPart 269 49 = 4636964519640396578896619 := by
  rw [alpha_special_eq_269]
  decide +kernel

def alphaValues269 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4866963520389904333614948 else (if b < 2 then 5302625276357308571723251 else 6469396061638227005568070)) else (if b < 4 then 4251071425472797586730137 else (if b < 5 then 5126844226947244321385294 else 5749656432124385114954261))) else (if b < 9 then (if b < 7 then 7835926612976751263161236 else (if b < 8 then 5799628837313604883740181 else 7608652842322333210565610)) else (if b < 10 then 5224800773066955521265577 else (if b < 11 then 6472449312599046194267483 else 4461080778081718516149129)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6814942780847659303384804 else (if b < 14 then 5132313341529655306673499 else 6203133586118331615548795)) else (if b < 16 then 5576253108292029868336629 else (if b < 17 then 5823194249006959611390003 else 5374378152921814667735077))) else (if b < 21 then (if b < 19 then 4510854626524430959283154 else (if b < 20 then 5034072755629056961447291 else 7425371724764356962231605)) else (if b < 23 then (if b < 22 then 5341432932069003139172482 else 7508009441980352218005005) else (if b < 24 then 4366691622895188298760094 else 4018060347444406239491812))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5568792892286890925038729 else (if b < 27 then 5722326341063226331050362 else 5938493657285183198869530)) else (if b < 29 then 4582586609162445929107729 else (if b < 30 then 7515713786197600803113525 else 6370553085131332646454199))) else (if b < 34 then (if b < 32 then 4806646926653596843252873 else (if b < 33 then 6483966907001472126763880 else 4523171467449561733839481)) else (if b < 35 then 6402432486414737264667242 else (if b < 36 then 5478185930001213728779158 else 4800112626466382549844317)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5522797284432518667930584 else (if b < 39 then 5173748663952132115662096 else 4024408480664094719215314)) else (if b < 41 then 5892173832141612409125988 else (if b < 42 then 5544652229729038180581261 else 5077480198022569505534584))) else (if b < 46 then (if b < 44 then 7553626204619913702390850 else (if b < 45 then 4154097322870951611949537 else 5668402403868168804917882)) else (if b < 48 then (if b < 47 then 7870555228401316112377945 else 6099379496026250205176308) else (if b < 49 then 3364137596478922432377626 else 4636964519640396578896619))))))

theorem alpha_row_269 : alphaRow 269 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 269 380000000000000000000000000 alphaValues269
  · intro b
    fin_cases b
    · exact alpha_part_269_0
    · exact alpha_part_269_1
    · exact alpha_part_269_2
    · exact alpha_part_269_3
    · exact alpha_part_269_4
    · exact alpha_part_269_5
    · exact alpha_part_269_6
    · exact alpha_part_269_7
    · exact alpha_part_269_8
    · exact alpha_part_269_9
    · exact alpha_part_269_10
    · exact alpha_part_269_11
    · exact alpha_part_269_12
    · exact alpha_part_269_13
    · exact alpha_part_269_14
    · exact alpha_part_269_15
    · exact alpha_part_269_16
    · exact alpha_part_269_17
    · exact alpha_part_269_18
    · exact alpha_part_269_19
    · exact alpha_part_269_20
    · exact alpha_part_269_21
    · exact alpha_part_269_22
    · exact alpha_part_269_23
    · exact alpha_part_269_24
    · exact alpha_part_269_25
    · exact alpha_part_269_26
    · exact alpha_part_269_27
    · exact alpha_part_269_28
    · exact alpha_part_269_29
    · exact alpha_part_269_30
    · exact alpha_part_269_31
    · exact alpha_part_269_32
    · exact alpha_part_269_33
    · exact alpha_part_269_34
    · exact alpha_part_269_35
    · exact alpha_part_269_36
    · exact alpha_part_269_37
    · exact alpha_part_269_38
    · exact alpha_part_269_39
    · exact alpha_part_269_40
    · exact alpha_part_269_41
    · exact alpha_part_269_42
    · exact alpha_part_269_43
    · exact alpha_part_269_44
    · exact alpha_part_269_45
    · exact alpha_part_269_46
    · exact alpha_part_269_47
    · exact alpha_part_269_48
    · exact alpha_part_269_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
