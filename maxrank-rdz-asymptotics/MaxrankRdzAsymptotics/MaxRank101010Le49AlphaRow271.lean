module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized271 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1318397616000483124067068 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r981 col / rDen col % 65536))) + (1241000498206238310786436 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r991 col / rDen col % 65536))) + (1048031339118828237240787 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1001 col / rDen col % 65536))) + (936322057886863486482327 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1011 col / rDen col % 65536))) + (1466124516897920249979724 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1021 col / rDen col % 65536))) + (1223636323286830811175742 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1031 col / rDen col % 65536))) + (1272840407041326761794886 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1041 col / rDen col % 65536))) + (1214689037943250642297504 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1051 col / rDen col % 65536))) + (1112109030839984521908582 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1061 col / rDen col % 65536))) + (1198625190378117841203158 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1071 col / rDen col % 65536))) + (1236952436559212686775711 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1081 col / rDen col % 65536))) + (1188025503820517388899076 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1091 col / rDen col % 65536))) + (781407954476778304230321 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1101 col / rDen col % 65536))) + (1195766626576431393148137 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1111 col / rDen col % 65536))) + (1213789275533596693121308 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1121 col / rDen col % 65536))) + (1233449100695598436944420 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1131 col / rDen col % 65536))) + (1043734448549073765530026 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1141 col / rDen col % 65536))) + (788065052078467850167732 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1151 col / rDen col % 65536))) + (1265796252780460831909620 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1161 col / rDen col % 65536))) + (1121963242229962508659376 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1171 col / rDen col % 65536))) + (1238239514717218140476338 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1181 col / rDen col % 65536))) + (1198781322441077617124448 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1191 col / rDen col % 65536))) + (1119093923861657184967414 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1201 col / rDen col % 65536))) + (1246229730209044287701116 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1211 col / rDen col % 65536))) + (1052320899470405342512711 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1221 col / rDen col % 65536))) + (1205702082318228086631271 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1231 col / rDen col % 65536))) + (1215756999299816555002768 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1241 col / rDen col % 65536))) + (1203639053904767595611178 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1251 col / rDen col % 65536))) + (1208113924122506286840109 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1261 col / rDen col % 65536))) + (1184646534475169625913036 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1271 col / rDen col % 65536))) + (1158452382013201851152600 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1281 col / rDen col % 65536))) + (1194858481718248598233568 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1291 col / rDen col % 65536))) + (1253335609962494029817605 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1301 col / rDen col % 65536))) + (954227365183966032531880 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1311 col / rDen col % 65536))) + (1093713868387815857085670 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1321 col / rDen col % 65536))) + (1211506141311099032314168 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1331 col / rDen col % 65536))) + (1259092138537359763197302 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1341 col / rDen col % 65536))) + (1173174133645160330744614 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1351 col / rDen col % 65536))) + (1210849995050310360804076 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1361 col / rDen col % 65536))) + (1203883520958514752995992 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1371 col / rDen col % 65536))) + (1301418276979889982373477 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1381 col / rDen col % 65536))) + (1191258406381979035543564 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1391 col / rDen col % 65536))) + (1187488859529770819093913 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1401 col / rDen col % 65536))) + (1323410265254259629189986 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1411 col / rDen col % 65536))) + (1378189378413190552023916 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1421 col / rDen col % 65536))) + (1193295145993397149092919 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1431 col / rDen col % 65536))) + (1208239123696839653192491 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1441 col / rDen col % 65536))) + (1195035942951607351888800 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1451 col / rDen col % 65536))) + (1144481563169500914673004 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176878661963997445339999962 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_271 (col : Nat) : specialized271 col = jrNat 271 col := by
  rfl

def alphaSpecial271 (b : Nat) : Nat :=
  sumNat (fun j => (specialized271 (20*b+j) - if 271 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_271 (b : Nat) : alphaPart 271 b = alphaSpecial271 b := by
  unfold alphaPart alphaSpecial271
  simp only [specialized_correct_271]

theorem alpha_part_271_0 : alphaPart 271 0 = 5258099887928863783346557 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_1 : alphaPart 271 1 = 7270732476646053635246334 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_2 : alphaPart 271 2 = 4293442266570141914521179 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_3 : alphaPart 271 3 = 6380623305792085904550408 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_4 : alphaPart 271 4 = 4804682600358597603906796 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_5 : alphaPart 271 5 = 5620792476187591185091716 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_6 : alphaPart 271 6 = 4673077971711792726697226 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_7 : alphaPart 271 7 = 5390071510827184998784089 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_8 : alphaPart 271 8 = 6650287652491826219140486 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_9 : alphaPart 271 9 = 4624372950581771372653576 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_10 : alphaPart 271 10 = 6996468409357360515305804 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_11 : alphaPart 271 11 = 6348933568322000316807073 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_12 : alphaPart 271 12 = 7051893235972101593971974 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_13 : alphaPart 271 13 = 4839488370403899680484044 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_14 : alphaPart 271 14 = 4541845915468330054371430 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_15 : alphaPart 271 15 = 4322892427506676534322418 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_16 : alphaPart 271 16 = 6246386676037981646083232 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_17 : alphaPart 271 17 = 5875099443898147248422346 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_18 : alphaPart 271 18 = 5983846401509895152377829 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_19 : alphaPart 271 19 = 5325203997664619041664845 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_20 : alphaPart 271 20 = 6529487750313535335990826 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_21 : alphaPart 271 21 = 5606663216763923600066245 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_22 : alphaPart 271 22 = 5145365209417142627123093 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_23 : alphaPart 271 23 = 7582924759582770148774376 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_24 : alphaPart 271 24 = 5348640471719680352082697 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_25 : alphaPart 271 25 = 6058609076397557457755256 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_26 : alphaPart 271 26 = 4566345344510891702280664 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_27 : alphaPart 271 27 = 5637474989832828779526033 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_28 : alphaPart 271 28 = 5503598218059765667072360 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_29 : alphaPart 271 29 = 4448664872294653152218001 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_30 : alphaPart 271 30 = 5221687590080854551817399 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_31 : alphaPart 271 31 = 5913774105759499283926212 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_32 : alphaPart 271 32 = 6684511196836488377457341 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_33 : alphaPart 271 33 = 5910573800937723433672047 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_34 : alphaPart 271 34 = 4553417750344955868973291 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_35 : alphaPart 271 35 = 5123807300206062802880339 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_36 : alphaPart 271 36 = 5800668077019953261121751 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_37 : alphaPart 271 37 = 6495512940642481757110307 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_38 : alphaPart 271 38 = 5017959765312098864910285 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_39 : alphaPart 271 39 = 5245980659909076954549492 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_40 : alphaPart 271 40 = 5157953809664929511793272 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_41 : alphaPart 271 41 = 6520317783749374767332214 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_42 : alphaPart 271 42 = 4453349365357965172947362 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_43 : alphaPart 271 43 = 4891902381582030835720462 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_44 : alphaPart 271 44 = 5182994511152853448644778 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_45 : alphaPart 271 45 = 5353163103420818825296828 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_46 : alphaPart 271 46 = 5045743035924493852854694 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_47 : alphaPart 271 47 = 4720812589305631502859768 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_48 : alphaPart 271 48 = 8288913016841960754870575 := by
  rw [alpha_special_eq_271]
  decide +kernel
theorem alpha_part_271_49 : alphaPart 271 49 = 5575272155298463580918441 := by
  rw [alpha_special_eq_271]
  decide +kernel

def alphaValues271 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5258099887928863783346557 else (if b < 2 then 7270732476646053635246334 else 4293442266570141914521179)) else (if b < 4 then 6380623305792085904550408 else (if b < 5 then 4804682600358597603906796 else 5620792476187591185091716))) else (if b < 9 then (if b < 7 then 4673077971711792726697226 else (if b < 8 then 5390071510827184998784089 else 6650287652491826219140486)) else (if b < 10 then 4624372950581771372653576 else (if b < 11 then 6996468409357360515305804 else 6348933568322000316807073)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7051893235972101593971974 else (if b < 14 then 4839488370403899680484044 else 4541845915468330054371430)) else (if b < 16 then 4322892427506676534322418 else (if b < 17 then 6246386676037981646083232 else 5875099443898147248422346))) else (if b < 21 then (if b < 19 then 5983846401509895152377829 else (if b < 20 then 5325203997664619041664845 else 6529487750313535335990826)) else (if b < 23 then (if b < 22 then 5606663216763923600066245 else 5145365209417142627123093) else (if b < 24 then 7582924759582770148774376 else 5348640471719680352082697))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6058609076397557457755256 else (if b < 27 then 4566345344510891702280664 else 5637474989832828779526033)) else (if b < 29 then 5503598218059765667072360 else (if b < 30 then 4448664872294653152218001 else 5221687590080854551817399))) else (if b < 34 then (if b < 32 then 5913774105759499283926212 else (if b < 33 then 6684511196836488377457341 else 5910573800937723433672047)) else (if b < 35 then 4553417750344955868973291 else (if b < 36 then 5123807300206062802880339 else 5800668077019953261121751)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6495512940642481757110307 else (if b < 39 then 5017959765312098864910285 else 5245980659909076954549492)) else (if b < 41 then 5157953809664929511793272 else (if b < 42 then 6520317783749374767332214 else 4453349365357965172947362))) else (if b < 46 then (if b < 44 then 4891902381582030835720462 else (if b < 45 then 5182994511152853448644778 else 5353163103420818825296828)) else (if b < 48 then (if b < 47 then 5045743035924493852854694 else 4720812589305631502859768) else (if b < 49 then 8288913016841960754870575 else 5575272155298463580918441))))))

theorem alpha_row_271 : alphaRow 271 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 271 380000000000000000000000000 alphaValues271
  · intro b
    fin_cases b
    · exact alpha_part_271_0
    · exact alpha_part_271_1
    · exact alpha_part_271_2
    · exact alpha_part_271_3
    · exact alpha_part_271_4
    · exact alpha_part_271_5
    · exact alpha_part_271_6
    · exact alpha_part_271_7
    · exact alpha_part_271_8
    · exact alpha_part_271_9
    · exact alpha_part_271_10
    · exact alpha_part_271_11
    · exact alpha_part_271_12
    · exact alpha_part_271_13
    · exact alpha_part_271_14
    · exact alpha_part_271_15
    · exact alpha_part_271_16
    · exact alpha_part_271_17
    · exact alpha_part_271_18
    · exact alpha_part_271_19
    · exact alpha_part_271_20
    · exact alpha_part_271_21
    · exact alpha_part_271_22
    · exact alpha_part_271_23
    · exact alpha_part_271_24
    · exact alpha_part_271_25
    · exact alpha_part_271_26
    · exact alpha_part_271_27
    · exact alpha_part_271_28
    · exact alpha_part_271_29
    · exact alpha_part_271_30
    · exact alpha_part_271_31
    · exact alpha_part_271_32
    · exact alpha_part_271_33
    · exact alpha_part_271_34
    · exact alpha_part_271_35
    · exact alpha_part_271_36
    · exact alpha_part_271_37
    · exact alpha_part_271_38
    · exact alpha_part_271_39
    · exact alpha_part_271_40
    · exact alpha_part_271_41
    · exact alpha_part_271_42
    · exact alpha_part_271_43
    · exact alpha_part_271_44
    · exact alpha_part_271_45
    · exact alpha_part_271_46
    · exact alpha_part_271_47
    · exact alpha_part_271_48
    · exact alpha_part_271_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
