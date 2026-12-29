module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized275 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1238386661940209534669686 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r985 col / rDen col % 65536))) + (1215057751387928907034872 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r995 col / rDen col % 65536))) + (1396229110800625552261174 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1005 col / rDen col % 65536))) + (1078458899033761284248038 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1015 col / rDen col % 65536))) + (1397503755003788717589260 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1025 col / rDen col % 65536))) + (1152865586703273056407980 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1035 col / rDen col % 65536))) + (1175302171310703591418284 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1045 col / rDen col % 65536))) + (1206823194160821702591808 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1055 col / rDen col % 65536))) + (1212185922112162692641202 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1065 col / rDen col % 65536))) + (1324488109170798512476990 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1075 col / rDen col % 65536))) + (1217177942084364021475921 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1085 col / rDen col % 65536))) + (1198227630150110589586176 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1095 col / rDen col % 65536))) + (895529716417869405070821 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1105 col / rDen col % 65536))) + (1281371011079853454967232 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1115 col / rDen col % 65536))) + (1175298237824903567337688 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1125 col / rDen col % 65536))) + (1122322937162474998747832 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1135 col / rDen col % 65536))) + (1455511459875153812248906 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1145 col / rDen col % 65536))) + (864509269691359941336688 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1155 col / rDen col % 65536))) + (1302638738247380538378802 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1165 col / rDen col % 65536))) + (1247184435138962433203121 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1175 col / rDen col % 65536))) + (1149777874233655502954482 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1185 col / rDen col % 65536))) + (1222115604721011435410520 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1195 col / rDen col % 65536))) + (1158920677664160509869822 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1205 col / rDen col % 65536))) + (1127889794961025116534856 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1215 col / rDen col % 65536))) + (1307963114132601217163611 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1225 col / rDen col % 65536))) + (1210803080760896549528317 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1235 col / rDen col % 65536))) + (1070346719068972809751465 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1245 col / rDen col % 65536))) + (1256593055652872816943276 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1255 col / rDen col % 65536))) + (1221049989984102997101241 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1265 col / rDen col % 65536))) + (1278509442371216029408534 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1275 col / rDen col % 65536))) + (1242352121994946566707056 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1285 col / rDen col % 65536))) + (1136879765600331890594848 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1295 col / rDen col % 65536))) + (1225482042846878433553760 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1305 col / rDen col % 65536))) + (1120161800960173392003568 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1315 col / rDen col % 65536))) + (1379532517261024535690726 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1325 col / rDen col % 65536))) + (1184954324026399828686032 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1335 col / rDen col % 65536))) + (1221504449423699758854172 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1345 col / rDen col % 65536))) + (1084237050126496798635018 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1355 col / rDen col % 65536))) + (1169535929785425716310206 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1365 col / rDen col % 65536))) + (1211236238260688075444704 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1375 col / rDen col % 65536))) + (1142368670888489407448608 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1385 col / rDen col % 65536))) + (1235309065330383608759248 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1395 col / rDen col % 65536))) + (1252773283560677230091645 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1405 col / rDen col % 65536))) + (1031495008825267083837931 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1415 col / rDen col % 65536))) + (1378678577316641473901836 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1425 col / rDen col % 65536))) + (1372863421572187111810513 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1435 col / rDen col % 65536))) + (1212169015238643782456791 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1445 col / rDen col % 65536))) + (1153682983475547200417968 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1455 col / rDen col % 65536))) + (1283298759341228650092986 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179216820939485964837441465 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_275 (col : Nat) : specialized275 col = jrNat 275 col := by
  rfl

def alphaSpecial275 (b : Nat) : Nat :=
  sumNat (fun j => (specialized275 (20*b+j) - if 275 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_275 (b : Nat) : alphaPart 275 b = alphaSpecial275 b := by
  unfold alphaPart alphaSpecial275
  simp only [specialized_correct_275]

theorem alpha_part_275_0 : alphaPart 275 0 = 5188646226612198380507519 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_1 : alphaPart 275 1 = 6205023824087993891451329 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_2 : alphaPart 275 2 = 6252220380734616422602394 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_3 : alphaPart 275 3 = 4480203004334729427311053 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_4 : alphaPart 275 4 = 5884710416773168917774937 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_5 : alphaPart 275 5 = 6993892957629866318152542 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_6 : alphaPart 275 6 = 6738748841244468759788016 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_7 : alphaPart 275 7 = 6272789479546230127970268 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_8 : alphaPart 275 8 = 7269074176316613742466166 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_9 : alphaPart 275 9 = 4262984924715446050113317 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_10 : alphaPart 275 10 = 6487969571300860643155231 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_11 : alphaPart 275 11 = 6182006360105626795063118 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_12 : alphaPart 275 12 = 6835300647358479601053544 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_13 : alphaPart 275 13 = 6314146965213588347656377 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_14 : alphaPart 275 14 = 6183092270504447686928467 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_15 : alphaPart 275 15 = 6208676315027291958884652 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_16 : alphaPart 275 16 = 6399069533035952793020317 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_17 : alphaPart 275 17 = 6583831803415858213078750 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_18 : alphaPart 275 18 = 5345012334946850602907107 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_19 : alphaPart 275 19 = 4459379036386637953668335 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_20 : alphaPart 275 20 = 5026972009945486793743520 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_21 : alphaPart 275 21 = 4389822103190129944476888 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_22 : alphaPart 275 22 = 5313425045221039140711514 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_23 : alphaPart 275 23 = 8302082990664826854771321 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_24 : alphaPart 275 24 = 6856034271940422545167491 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_25 : alphaPart 275 25 = 4992639872373853733171811 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_26 : alphaPart 275 26 = 8611078348707424059700945 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_27 : alphaPart 275 27 = 5559286854994722779586068 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_28 : alphaPart 275 28 = 5352548577440179142998514 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_29 : alphaPart 275 29 = 4685463834447809063613896 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_30 : alphaPart 275 30 = 5019680172660903756931914 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_31 : alphaPart 275 31 = 5839257333138964904171232 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_32 : alphaPart 275 32 = 9061505619598700062324117 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_33 : alphaPart 275 33 = 7808055320854636219410765 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_34 : alphaPart 275 34 = 7570076826323490271668481 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_35 : alphaPart 275 35 = 5665637343485190291579154 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_36 : alphaPart 275 36 = 5598045162161488445761548 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_37 : alphaPart 275 37 = 6638538638145990767001939 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_38 : alphaPart 275 38 = 6897355124605821104075399 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_39 : alphaPart 275 39 = 6548880954404217110559359 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_40 : alphaPart 275 40 = 4179122962233225416692859 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_41 : alphaPart 275 41 = 6589270880837704860385460 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_42 : alphaPart 275 42 = 4950172778197224470644575 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_43 : alphaPart 275 43 = 5434009288581773771230828 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_44 : alphaPart 275 44 = 4133298859005601262408335 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_45 : alphaPart 275 45 = 7833891549084475113030357 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_46 : alphaPart 275 46 = 5576979920053952913575010 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_47 : alphaPart 275 47 = 7493835150894567118761944 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_48 : alphaPart 275 48 = 6895349402749115993300301 := by
  rw [alpha_special_eq_275]
  decide +kernel
theorem alpha_part_275_49 : alphaPart 275 49 = 7121220101179287217789530 := by
  rw [alpha_special_eq_275]
  decide +kernel

def alphaValues275 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5188646226612198380507519 else (if b < 2 then 6205023824087993891451329 else 6252220380734616422602394)) else (if b < 4 then 4480203004334729427311053 else (if b < 5 then 5884710416773168917774937 else 6993892957629866318152542))) else (if b < 9 then (if b < 7 then 6738748841244468759788016 else (if b < 8 then 6272789479546230127970268 else 7269074176316613742466166)) else (if b < 10 then 4262984924715446050113317 else (if b < 11 then 6487969571300860643155231 else 6182006360105626795063118)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6835300647358479601053544 else (if b < 14 then 6314146965213588347656377 else 6183092270504447686928467)) else (if b < 16 then 6208676315027291958884652 else (if b < 17 then 6399069533035952793020317 else 6583831803415858213078750))) else (if b < 21 then (if b < 19 then 5345012334946850602907107 else (if b < 20 then 4459379036386637953668335 else 5026972009945486793743520)) else (if b < 23 then (if b < 22 then 4389822103190129944476888 else 5313425045221039140711514) else (if b < 24 then 8302082990664826854771321 else 6856034271940422545167491))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4992639872373853733171811 else (if b < 27 then 8611078348707424059700945 else 5559286854994722779586068)) else (if b < 29 then 5352548577440179142998514 else (if b < 30 then 4685463834447809063613896 else 5019680172660903756931914))) else (if b < 34 then (if b < 32 then 5839257333138964904171232 else (if b < 33 then 9061505619598700062324117 else 7808055320854636219410765)) else (if b < 35 then 7570076826323490271668481 else (if b < 36 then 5665637343485190291579154 else 5598045162161488445761548)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6638538638145990767001939 else (if b < 39 then 6897355124605821104075399 else 6548880954404217110559359)) else (if b < 41 then 4179122962233225416692859 else (if b < 42 then 6589270880837704860385460 else 4950172778197224470644575))) else (if b < 46 then (if b < 44 then 5434009288581773771230828 else (if b < 45 then 4133298859005601262408335 else 7833891549084475113030357)) else (if b < 48 then (if b < 47 then 5576979920053952913575010 else 7493835150894567118761944) else (if b < 49 then 6895349402749115993300301 else 7121220101179287217789530))))))

theorem alpha_row_275 : alphaRow 275 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 275 380000000000000000000000000 alphaValues275
  · intro b
    fin_cases b
    · exact alpha_part_275_0
    · exact alpha_part_275_1
    · exact alpha_part_275_2
    · exact alpha_part_275_3
    · exact alpha_part_275_4
    · exact alpha_part_275_5
    · exact alpha_part_275_6
    · exact alpha_part_275_7
    · exact alpha_part_275_8
    · exact alpha_part_275_9
    · exact alpha_part_275_10
    · exact alpha_part_275_11
    · exact alpha_part_275_12
    · exact alpha_part_275_13
    · exact alpha_part_275_14
    · exact alpha_part_275_15
    · exact alpha_part_275_16
    · exact alpha_part_275_17
    · exact alpha_part_275_18
    · exact alpha_part_275_19
    · exact alpha_part_275_20
    · exact alpha_part_275_21
    · exact alpha_part_275_22
    · exact alpha_part_275_23
    · exact alpha_part_275_24
    · exact alpha_part_275_25
    · exact alpha_part_275_26
    · exact alpha_part_275_27
    · exact alpha_part_275_28
    · exact alpha_part_275_29
    · exact alpha_part_275_30
    · exact alpha_part_275_31
    · exact alpha_part_275_32
    · exact alpha_part_275_33
    · exact alpha_part_275_34
    · exact alpha_part_275_35
    · exact alpha_part_275_36
    · exact alpha_part_275_37
    · exact alpha_part_275_38
    · exact alpha_part_275_39
    · exact alpha_part_275_40
    · exact alpha_part_275_41
    · exact alpha_part_275_42
    · exact alpha_part_275_43
    · exact alpha_part_275_44
    · exact alpha_part_275_45
    · exact alpha_part_275_46
    · exact alpha_part_275_47
    · exact alpha_part_275_48
    · exact alpha_part_275_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
