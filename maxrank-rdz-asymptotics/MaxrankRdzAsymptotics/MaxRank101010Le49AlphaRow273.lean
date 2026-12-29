module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized273 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1195673928096789195949174 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r983 col / rDen col % 65536))) + (1202243829807637476500059 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r993 col / rDen col % 65536))) + (971443754825132017750468 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1003 col / rDen col % 65536))) + (1307899283240639459275433 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1013 col / rDen col % 65536))) + (1185440881756262245964076 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1023 col / rDen col % 65536))) + (1305192116933805290367853 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1033 col / rDen col % 65536))) + (1236915400376118207137474 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1043 col / rDen col % 65536))) + (1232187128129281392099616 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1053 col / rDen col % 65536))) + (1215113200183305115586100 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1063 col / rDen col % 65536))) + (1253726655490050023256700 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1073 col / rDen col % 65536))) + (1236573033874649888257201 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1083 col / rDen col % 65536))) + (1274187129196095634496076 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1093 col / rDen col % 65536))) + (1443230734250791366396106 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1103 col / rDen col % 65536))) + (1323807637827067067198990 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1113 col / rDen col % 65536))) + (1143977534478899699055979 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1123 col / rDen col % 65536))) + (1059060871721501191535144 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1133 col / rDen col % 65536))) + (1232495310902803331904040 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1143 col / rDen col % 65536))) + (1415216667794007284864680 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1153 col / rDen col % 65536))) + (1225552140054566322677335 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1163 col / rDen col % 65536))) + (1193270985776909506125049 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1173 col / rDen col % 65536))) + (1265233042663780170952447 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1183 col / rDen col % 65536))) + (1219783183965580324898534 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1193 col / rDen col % 65536))) + (1227895051219385641449130 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1203 col / rDen col % 65536))) + (1152117683823058155736606 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1213 col / rDen col % 65536))) + (1283846433533041991895643 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1223 col / rDen col % 65536))) + (1199630167843059748366429 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1233 col / rDen col % 65536))) + (1179472913173041755587471 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1243 col / rDen col % 65536))) + (1268526875738484079693150 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1253 col / rDen col % 65536))) + (1231070191125638490577930 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1263 col / rDen col % 65536))) + (1081088261014368459083149 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1273 col / rDen col % 65536))) + (1178237312324537897857664 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1283 col / rDen col % 65536))) + (1344030003340670634849920 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1293 col / rDen col % 65536))) + (1201127476147426525521997 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1303 col / rDen col % 65536))) + (1282688955792459888114520 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1313 col / rDen col % 65536))) + (1239873098455971158386204 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1323 col / rDen col % 65536))) + (1169108875905071209437916 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1333 col / rDen col % 65536))) + (1221812956614271379324274 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1343 col / rDen col % 65536))) + (1182363823494122909757102 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1353 col / rDen col % 65536))) + (1232042917404907680469296 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1363 col / rDen col % 65536))) + (1191425991222792160548346 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1373 col / rDen col % 65536))) + (1275949465225156372678182 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1383 col / rDen col % 65536))) + (1225074062221219976761840 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1393 col / rDen col % 65536))) + (1219978995807748517496268 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1403 col / rDen col % 65536))) + (1382941912348015119454441 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1413 col / rDen col % 65536))) + (1184886230438528101754056 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1423 col / rDen col % 65536))) + (1263515696933363672206398 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1433 col / rDen col % 65536))) + (1246369914588204245629381 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1443 col / rDen col % 65536))) + (1129060276522793449523856 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1453 col / rDen col % 65536))) + (1403505771594575861910065 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178874844585450446851555148 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_273 (col : Nat) : specialized273 col = jrNat 273 col := by
  rfl

def alphaSpecial273 (b : Nat) : Nat :=
  sumNat (fun j => (specialized273 (20*b+j) - if 273 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_273 (b : Nat) : alphaPart 273 b = alphaSpecial273 b := by
  unfold alphaPart alphaSpecial273
  simp only [specialized_correct_273]

theorem alpha_part_273_0 : alphaPart 273 0 = 4571744840905766976677855 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_1 : alphaPart 273 1 = 4900434334854081907594244 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_2 : alphaPart 273 2 = 4281815790308929618337909 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_3 : alphaPart 273 3 = 4544765898776270416435715 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_4 : alphaPart 273 4 = 5108697420145763812416406 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_5 : alphaPart 273 5 = 4740564991458827945977969 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_6 : alphaPart 273 6 = 4117707979837356387395676 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_7 : alphaPart 273 7 = 5085307316727692195117323 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_8 : alphaPart 273 8 = 5459658190160403141620450 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_9 : alphaPart 273 9 = 4997475554660502819381043 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_10 : alphaPart 273 10 = 6056129207937908618524755 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_11 : alphaPart 273 11 = 5342274820074121549688948 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_12 : alphaPart 273 12 = 4853566946658101155468878 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_13 : alphaPart 273 13 = 5084343246933321795845516 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_14 : alphaPart 273 14 = 4828260758495303105494300 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_15 : alphaPart 273 15 = 5372291893326858742301360 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_16 : alphaPart 273 16 = 3707720075583549098586525 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_17 : alphaPart 273 17 = 4534389710443108847025011 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_18 : alphaPart 273 18 = 3845316817096057107425570 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_19 : alphaPart 273 19 = 4913049130881569147962899 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_20 : alphaPart 273 20 = 5441540752873996968189151 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_21 : alphaPart 273 21 = 4090938182054201606604754 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_22 : alphaPart 273 22 = 3624607963071510443176175 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_23 : alphaPart 273 23 = 5005313357540477896363553 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_24 : alphaPart 273 24 = 4436064536434562381024068 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_25 : alphaPart 273 25 = 4610480516909624333823329 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_26 : alphaPart 273 26 = 6058028342247651608933136 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_27 : alphaPart 273 27 = 4625843756739299304080612 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_28 : alphaPart 273 28 = 6223538092688545455107324 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_29 : alphaPart 273 29 = 4169536148314603853219678 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_30 : alphaPart 273 30 = 5701061776903682698732296 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_31 : alphaPart 273 31 = 5999524368146190535211218 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_32 : alphaPart 273 32 = 5130985239077023779801047 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_33 : alphaPart 273 33 = 3613399967783788575293928 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_34 : alphaPart 273 34 = 5092036562404005712871173 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_35 : alphaPart 273 35 = 5443947520254378246473719 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_36 : alphaPart 273 36 = 5362059593947217291947281 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_37 : alphaPart 273 37 = 4432497133210528403844400 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_38 : alphaPart 273 38 = 3895425388080171664503754 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_39 : alphaPart 273 39 = 4355641633493437810449483 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_40 : alphaPart 273 40 = 5265075720822705373627007 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_41 : alphaPart 273 41 = 4785510429827953381572780 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_42 : alphaPart 273 42 = 5776087659512311584462348 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_43 : alphaPart 273 43 = 4294737082521632717666932 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_44 : alphaPart 273 44 = 3240495838907443340141362 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_45 : alphaPart 273 45 = 4965744354017315476823847 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_46 : alphaPart 273 46 = 4837901432272879742911135 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_47 : alphaPart 273 47 = 5255396026809915425175995 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_48 : alphaPart 273 48 = 4210557076825240885335883 := by
  rw [alpha_special_eq_273]
  decide +kernel
theorem alpha_part_273_49 : alphaPart 273 49 = 4619712582765801934589462 := by
  rw [alpha_special_eq_273]
  decide +kernel

def alphaValues273 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4571744840905766976677855 else (if b < 2 then 4900434334854081907594244 else 4281815790308929618337909)) else (if b < 4 then 4544765898776270416435715 else (if b < 5 then 5108697420145763812416406 else 4740564991458827945977969))) else (if b < 9 then (if b < 7 then 4117707979837356387395676 else (if b < 8 then 5085307316727692195117323 else 5459658190160403141620450)) else (if b < 10 then 4997475554660502819381043 else (if b < 11 then 6056129207937908618524755 else 5342274820074121549688948)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4853566946658101155468878 else (if b < 14 then 5084343246933321795845516 else 4828260758495303105494300)) else (if b < 16 then 5372291893326858742301360 else (if b < 17 then 3707720075583549098586525 else 4534389710443108847025011))) else (if b < 21 then (if b < 19 then 3845316817096057107425570 else (if b < 20 then 4913049130881569147962899 else 5441540752873996968189151)) else (if b < 23 then (if b < 22 then 4090938182054201606604754 else 3624607963071510443176175) else (if b < 24 then 5005313357540477896363553 else 4436064536434562381024068))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4610480516909624333823329 else (if b < 27 then 6058028342247651608933136 else 4625843756739299304080612)) else (if b < 29 then 6223538092688545455107324 else (if b < 30 then 4169536148314603853219678 else 5701061776903682698732296))) else (if b < 34 then (if b < 32 then 5999524368146190535211218 else (if b < 33 then 5130985239077023779801047 else 3613399967783788575293928)) else (if b < 35 then 5092036562404005712871173 else (if b < 36 then 5443947520254378246473719 else 5362059593947217291947281)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4432497133210528403844400 else (if b < 39 then 3895425388080171664503754 else 4355641633493437810449483)) else (if b < 41 then 5265075720822705373627007 else (if b < 42 then 4785510429827953381572780 else 5776087659512311584462348))) else (if b < 46 then (if b < 44 then 4294737082521632717666932 else (if b < 45 then 3240495838907443340141362 else 4965744354017315476823847)) else (if b < 48 then (if b < 47 then 4837901432272879742911135 else 5255396026809915425175995) else (if b < 49 then 4210557076825240885335883 else 4619712582765801934589462))))))

theorem alpha_row_273 : alphaRow 273 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 273 380000000000000000000000000 alphaValues273
  · intro b
    fin_cases b
    · exact alpha_part_273_0
    · exact alpha_part_273_1
    · exact alpha_part_273_2
    · exact alpha_part_273_3
    · exact alpha_part_273_4
    · exact alpha_part_273_5
    · exact alpha_part_273_6
    · exact alpha_part_273_7
    · exact alpha_part_273_8
    · exact alpha_part_273_9
    · exact alpha_part_273_10
    · exact alpha_part_273_11
    · exact alpha_part_273_12
    · exact alpha_part_273_13
    · exact alpha_part_273_14
    · exact alpha_part_273_15
    · exact alpha_part_273_16
    · exact alpha_part_273_17
    · exact alpha_part_273_18
    · exact alpha_part_273_19
    · exact alpha_part_273_20
    · exact alpha_part_273_21
    · exact alpha_part_273_22
    · exact alpha_part_273_23
    · exact alpha_part_273_24
    · exact alpha_part_273_25
    · exact alpha_part_273_26
    · exact alpha_part_273_27
    · exact alpha_part_273_28
    · exact alpha_part_273_29
    · exact alpha_part_273_30
    · exact alpha_part_273_31
    · exact alpha_part_273_32
    · exact alpha_part_273_33
    · exact alpha_part_273_34
    · exact alpha_part_273_35
    · exact alpha_part_273_36
    · exact alpha_part_273_37
    · exact alpha_part_273_38
    · exact alpha_part_273_39
    · exact alpha_part_273_40
    · exact alpha_part_273_41
    · exact alpha_part_273_42
    · exact alpha_part_273_43
    · exact alpha_part_273_44
    · exact alpha_part_273_45
    · exact alpha_part_273_46
    · exact alpha_part_273_47
    · exact alpha_part_273_48
    · exact alpha_part_273_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
